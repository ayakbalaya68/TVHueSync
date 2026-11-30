package com.tvhuesync.app;

import android.content.Context;
import android.media.AudioDeviceInfo;
import android.media.AudioFormat;
import android.media.AudioManager;
import android.media.AudioRecord;
import android.media.MediaRecorder;
import android.media.audiofx.Visualizer;
import android.util.Log;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/**
 * Audio-reactive fallback for when screen capture cannot see the picture
 * (secure/sideband video layers on live TV, YouTube, browser video).
 *
 * Hooked into the stream loop: every ~20 ms ScreenCaptureService asks
 * {@link #zones(Object)} for the colors to send. While capture delivers fresh
 * frames the video colors pass through unchanged. When frames stop arriving and
 * sound is playing, colors are derived from the audio instead.
 *
 * Audio sources, in order: Visualizer on the global output mix (Android apps),
 * then AudioRecord from the TV tuner input (live TV audio bypasses the mixer).
 */
public final class AudioReactive {
    private static final String TAG = "TvHueSync";

    private static final long VIDEO_STALE_MS = 1000;
    private static final long AUDIO_ACTIVE_HOLD_MS = 1500;
    private static final long VISUALIZER_SILENT_BEFORE_TUNER_MS = 2000;
    private static final long IDLE_SHUTDOWN_MS = 3000;
    private static final float SILENCE_LEVEL = 0.0001f;
    // "Both at once": when video IS captured and audio plays, keep the video color
    // but let sound drive brightness. Baseline (quiet) brightness and the beat punch.
    private static final float VIDEO_AUDIO_FLOOR = 0.72f;
    private static final float VIDEO_AUDIO_BEAT = 0.9f;

    private static AudioReactive instance;

    /** Set by PowerWatchService on TV power-off: the stream sends black so lights go dark at once. */
    public static volatile boolean blackout;
    /** True while PowerWatchService is alive; the stream loop starts it if not. */
    static volatile boolean powerWatchRunning;

    /** Last time the stream loop asked for colors (ms); the bridge watchdog heartbeats while recent. */
    static volatile long lastStreamMs;

    public static synchronized int[][] zones(Object service) {
        lastStreamMs = System.currentTimeMillis();
        if (!powerWatchRunning) {
            powerWatchRunning = true;
            try {
                android.content.Context c = ((android.app.Service) service).getApplicationContext();
                android.content.Intent pw = new android.content.Intent();
                pw.setClassName(c, "com.tvhuesync.app.PowerWatchService");
                c.startService(pw);
            } catch (Throwable t) {
                powerWatchRunning = false;
                Log.w(TAG, "POWER: izleyici baslatilamadi: " + t);
            }
        }
        int[][] video = null;
        int count = 0;
        try {
            video = (int[][]) field(service, "latestZones").get(service);
            Object area = field(service, "entertainment").get(service);
            if (area != null) {
                Method m = area.getClass().getMethod("getChannelIds");
                int[] ids = (int[]) m.invoke(area);
                if (ids != null) count = ids.length;
            }
        } catch (Throwable t) {
            Log.w(TAG, "AUDIO: reflection failed", t);
            return video;
        }
        if (blackout) {
            int n = count > 0 ? count : (video != null ? video.length : 0);
            return new int[Math.max(n, 1)][3];
        }
        if (instance == null || !instance.running) {
            instance = new AudioReactive(((android.app.Service) service).getApplicationContext());
            instance.start();
        }
        return instance.decide(video, count > 0 ? count : (video != null ? video.length : 0));
    }

    private static Field field(Object o, String name) throws NoSuchFieldException {
        Field f = o.getClass().getDeclaredField(name);
        f.setAccessible(true);
        return f;
    }

    // ---------------------------------------------------------------- state

    private final Context context;
    private volatile boolean running;
    private volatile long lastCallMs;
    private Thread worker;

    private int[][] lastVideoRef;
    private long lastVideoChangeMs;
    private boolean audioModeLogged;

    private final BandAnalyzer analyzer = new BandAnalyzer();
    private volatile long lastAudibleMs;

    private float[] out = new float[0];

    private AudioReactive(Context context) {
        this.context = context;
    }

    private void start() {
        running = true;
        lastCallMs = System.currentTimeMillis();
        lastVideoChangeMs = lastCallMs;
        worker = new Thread(new Runnable() { public void run() { runAudio(); } }, "TvHueSync-audio");
        worker.setDaemon(true);
        worker.start();
        Log.d(TAG, "AUDIO: ses modu servisi basladi");
    }

    private int[][] decide(int[][] video, int count) {
        long now = System.currentTimeMillis();
        lastCallMs = now;
        if (video != lastVideoRef) {
            lastVideoRef = video;
            lastVideoChangeMs = now;
        }
        boolean videoFresh = now - lastVideoChangeMs < VIDEO_STALE_MS;
        boolean audible = now - lastAudibleMs < AUDIO_ACTIVE_HOLD_MS;
        if (count <= 0) return video;
        video = softenBlack(video, count, now);
        // A black picture (TizenTube/protected video shows up black to capture) is
        // not real video: with sound, let the audio drive the lights instead.
        if (frameBlack && audible) {
            if (!audioModeLogged) {
                Log.d(TAG, "AUDIO: goruntu siyah + ses var, SES MODU aktif (" + count + " bolge)");
                audioModeLogged = true;
            }
            return audioColors(lastBright != null ? lastBright : video, count);
        }
        if (videoFresh) {
            if (audioModeLogged) {
                Log.d(TAG, "AUDIO: tam goruntu moduna donuldu");
                audioModeLogged = false;
            }
            if (audible) {
                // BOTH at once: video color + sound-driven brightness.
                return blendVideoAndAudio(video, count);
            }
            seedFrom(video, count);
            return video;
        }
        if (!audible) {
            // Picture frozen (screensaver photo, paused menu) and no sound: there is
            // nothing to react to, so just hold the last captured colors at full
            // strength instead of dimming. Ease back smoothly if we were in audio mode.
            return holdVideo(video, count);
        }
        if (!audioModeLogged) {
            Log.d(TAG, "AUDIO: goruntu yakalanamiyor, SES MODU aktif (" + count + " bolge)");
            audioModeLogged = true;
        }
        return audioColors(video, count);
    }

    /**
     * Video drives the color; sound drives the brightness. Each zone shows the
     * captured video color, scaled by a loudness/beat factor so the lights breathe
     * and flash with the sound while staying on the picture's colors.
     */
    private int[][] blendVideoAndAudio(int[][] video, int count) {
        if (out.length != count * 3) out = new float[count * 3];
        float level, beat;
        synchronized (analyzer) {
            level = analyzer.levelN;
            beat = analyzer.beat;
        }
        float m = clamp(VIDEO_AUDIO_FLOOR
                + (1f - VIDEO_AUDIO_FLOOR) * (0.7f * level + VIDEO_AUDIO_BEAT * beat),
                VIDEO_AUDIO_FLOOR, 1f);
        int[][] result = new int[count][3];
        for (int i = 0; i < count; i++) {
            int[] base = (video != null && i < video.length && video[i] != null) ? video[i] : FALLBACK;
            for (int c = 0; c < 3; c++) {
                float target = base[c] * m;
                int k = i * 3 + c;
                float a = target > out[k] ? 0.5f : 0.25f; // fast up, smooth down
                out[k] += a * (target - out[k]);
                result[i][c] = Math.round(clamp(out[k], 0f, 255f));
            }
        }
        return result;
    }

    // Black picture (scene cut, fade, loading between videos): don't switch the
    // lights off at once. Hold the last non-black colors, then after BLACK_HOLD_MS
    // ease down to BLACK_FLOOR of them over BLACK_FADE_MS, never fully off.
    private static final int BLACK_LEVEL = 12;
    private static final long BLACK_HOLD_MS = 2000;
    private static final long BLACK_FADE_MS = 4000;
    private static final float BLACK_FLOOR = 0.3f;
    private int[][] lastBright;
    private long blackSinceMs;
    private boolean frameBlack;

    private int[][] softenBlack(int[][] video, int count, long now) {
        if (video == null) return null;
        int max = 0;
        for (int i = 0; i < video.length; i++) {
            if (video[i] == null) continue;
            for (int c = 0; c < 3 && c < video[i].length; c++) max = Math.max(max, video[i][c]);
        }
        frameBlack = max < BLACK_LEVEL;
        if (max >= BLACK_LEVEL) {
            blackSinceMs = 0;
            int[][] copy = new int[video.length][];
            for (int i = 0; i < video.length; i++) copy[i] = video[i] != null ? video[i].clone() : null;
            lastBright = copy;
            return video;
        }
        if (lastBright == null) return video;
        if (blackSinceMs == 0) blackSinceMs = now;
        long t = now - blackSinceMs;
        float f = t <= BLACK_HOLD_MS ? 1f
                : Math.max(BLACK_FLOOR, 1f - (1f - BLACK_FLOOR) * (t - BLACK_HOLD_MS) / (float) BLACK_FADE_MS);
        int[][] r = new int[lastBright.length][];
        for (int i = 0; i < lastBright.length; i++) {
            if (lastBright[i] == null) continue;
            r[i] = new int[lastBright[i].length];
            for (int c = 0; c < r[i].length; c++) r[i][c] = Math.round(lastBright[i][c] * f);
        }
        return r;
    }

    private int[][] holdVideo(int[][] video, int count) {
        if (video == null) return null;
        if (out.length != count * 3) {
            seedFrom(video, count);
            return video;
        }
        int[][] result = new int[count][3];
        boolean settled = true;
        for (int i = 0; i < count; i++) {
            int[] base = i < video.length && video[i] != null ? video[i] : FALLBACK;
            for (int c = 0; c < 3; c++) {
                int k = i * 3 + c;
                out[k] += 0.2f * (base[c] - out[k]);
                if (Math.abs(base[c] - out[k]) > 1f) settled = false;
                result[i][c] = Math.round(clamp(out[k], 0f, 255f));
            }
        }
        if (settled) {
            if (audioModeLogged) {
                Log.d(TAG, "AUDIO: sessiz + sabit goruntu, son renk korunuyor");
                audioModeLogged = false;
            }
            return video;
        }
        return result;
    }

    /** Start audio colors from the last video colors so the switch is smooth. */
    private void seedFrom(int[][] video, int count) {
        if (count <= 0) return;
        if (out.length != count * 3) out = new float[count * 3];
        if (video == null) return;
        for (int i = 0; i < count && i < video.length; i++) {
            for (int c = 0; c < 3; c++) out[i * 3 + c] = video[i][c];
        }
    }

    /** Used only if no picture was ever captured (sync started during protected video). */
    private static final int[] FALLBACK = {255, 190, 120};

    /**
     * Keeps the last captured color of each zone; the audio only drives brightness
     * (loudness, plus a short flash on bass hits).
     */
    private int[][] audioColors(int[][] lastVideo, int count) {
        if (out.length != count * 3) out = new float[count * 3];
        float level, beat;
        synchronized (analyzer) {
            level = analyzer.levelN;
            beat = analyzer.beat;
        }
        float brightness = clamp(0.25f + 0.55f * level + 0.30f * beat, 0f, 1f);
        int[][] result = new int[count][3];
        for (int i = 0; i < count; i++) {
            int[] base = (lastVideo != null && i < lastVideo.length && lastVideo[i] != null)
                    ? lastVideo[i] : FALLBACK;
            float maxC = Math.max(base[0], Math.max(base[1], base[2]));
            float scale = maxC > 0 ? 255f / maxC : 0f;
            for (int c = 0; c < 3; c++) {
                float target = maxC > 0 ? base[c] * scale * brightness : FALLBACK[c] * brightness;
                int k = i * 3 + c;
                // fast attack, slower release
                float a = target > out[k] ? 0.45f : 0.18f;
                out[k] += a * (target - out[k]);
                result[i][c] = Math.round(clamp(out[k], 0f, 255f));
            }
        }
        return result;
    }

    // ---------------------------------------------------------------- capture

    private void runAudio() {
        Visualizer vis = null;
        int visRate = 48000;
        byte[] wave = null;
        long lastStatsLogMs = 0;
        try {
            try {
                vis = new Visualizer(0);
                vis.setEnabled(false);
                int[] range = Visualizer.getCaptureSizeRange();
                vis.setCaptureSize(Math.min(1024, range[1]));
                vis.setScalingMode(Visualizer.SCALING_MODE_AS_PLAYED);
                vis.setEnabled(true);
                visRate = vis.getSamplingRate() / 1000;
                wave = new byte[vis.getCaptureSize()];
                Log.d(TAG, "AUDIO: Visualizer(0) acildi, captureSize=" + wave.length + " rate=" + visRate);
            } catch (Throwable t) {
                Log.w(TAG, "AUDIO: Visualizer(0) acilamadi: " + t);
                vis = null;
            }

            while (running) {
                long now = System.currentTimeMillis();
                if (now - lastCallMs > IDLE_SHUTDOWN_MS) {
                    Log.d(TAG, "AUDIO: stream durdu, ses yakalama kapatiliyor");
                    break;
                }
                boolean videoStale = now - lastVideoChangeMs >= VIDEO_STALE_MS;
                float visLevel = 0f;
                if (vis != null) {
                    try {
                        if (vis.getWaveForm(wave) == Visualizer.SUCCESS) {
                            visLevel = analyze8bit(wave, visRate);
                        }
                    } catch (Throwable t) {
                        Log.w(TAG, "AUDIO: getWaveForm hatasi: " + t);
                    }
                }
                if (visLevel > SILENCE_LEVEL) {
                    lastAudibleMs = now;
                }
                sleep(20);

                if (now - lastStatsLogMs > 3000) {
                    lastStatsLogMs = now;
                    synchronized (analyzer) {
                        Log.d(TAG, "AUDIO: vis=" + String.format("%.5f", visLevel)
                                + " level=" + String.format("%.2f", analyzer.levelN)
                                + " b/m/t=" + String.format("%.2f/%.2f/%.2f", analyzer.bassN, analyzer.midN, analyzer.trebleN)
                                + " videoStale=" + videoStale);
                    }
                }
            }
        } finally {
            if (vis != null) {
                try { vis.setEnabled(false); } catch (Throwable ignored) { }
                try { vis.release(); } catch (Throwable ignored) { }
            }
            running = false;
        }
    }

    private float analyze8bit(byte[] wave, int rate) {
        float[] s = new float[wave.length];
        for (int i = 0; i < wave.length; i++) s[i] = ((wave[i] & 0xff) - 128) / 128f;
        return feed(s, s.length, rate);
    }

    private float analyze16bit(short[] pcm, int n, int rate) {
        float[] s = new float[n];
        for (int i = 0; i < n; i++) s[i] = pcm[i] / 32768f;
        return feed(s, n, rate);
    }

    private float feed(float[] s, int n, int rate) {
        synchronized (analyzer) {
            return analyzer.process(s, n, rate);
        }
    }

    private static void closeQuietly(AudioRecord r) {
        if (r == null) return;
        try { r.stop(); } catch (Throwable ignored) { }
        try { r.release(); } catch (Throwable ignored) { }
    }

    private static void sleep(long ms) {
        try { Thread.sleep(ms); } catch (InterruptedException ignored) { }
    }

    private static float clamp(float v, float lo, float hi) {
        return v < lo ? lo : (v > hi ? hi : v);
    }

    /** Splits audio into bass / mid / treble with one-pole filters and auto-gains each band. */
    static final class BandAnalyzer {
        float lp1, lp2;
        float bassEnv, midEnv, trebleEnv, levelEnv;
        float bassMax = 1e-4f, midMax = 1e-4f, trebleMax = 1e-4f, levelMax = 1e-4f;
        float bassN, midN, trebleN, levelN, beat;
        float bassSlow;

        /** Returns the raw mean-square level of this block. */
        float process(float[] s, int n, int rate) {
            if (n <= 0) return 0f;
            float a1 = alpha(160f, rate);
            float a2 = alpha(2500f, rate);
            double eb = 0, em = 0, et = 0, ea = 0;
            for (int i = 0; i < n; i++) {
                float x = s[i];
                lp1 += a1 * (x - lp1);
                lp2 += a2 * (x - lp2);
                float b = lp1, m = lp2 - lp1, t = x - lp2;
                eb += b * b;
                em += m * m;
                et += t * t;
                ea += x * x;
            }
            float fb = (float) (eb / n), fm = (float) (em / n), ft = (float) (et / n), fa = (float) (ea / n);
            bassEnv = env(bassEnv, fb);
            midEnv = env(midEnv, fm);
            trebleEnv = env(trebleEnv, ft);
            levelEnv = env(levelEnv, fa);
            // auto gain: running maxima decay slowly (~10 s)
            bassMax = Math.max(bassMax * 0.997f, bassEnv);
            midMax = Math.max(midMax * 0.997f, midEnv);
            trebleMax = Math.max(trebleMax * 0.997f, trebleEnv);
            levelMax = Math.max(levelMax * 0.997f, levelEnv);
            bassN = (float) Math.sqrt(bassEnv / bassMax);
            midN = (float) Math.sqrt(midEnv / midMax);
            trebleN = (float) Math.sqrt(trebleEnv / trebleMax);
            levelN = (float) Math.sqrt(levelEnv / levelMax);
            // beat: bass jumping above its slow average
            bassSlow += 0.05f * (fb - bassSlow);
            float jump = bassSlow > 1e-7f ? fb / bassSlow : 0f;
            float hit = jump > 1.6f ? Math.min(1f, (jump - 1.6f) / 1.5f) : 0f;
            beat = Math.max(hit, beat * 0.80f);
            return fa;
        }

        private static float env(float e, float v) {
            return e + (v > e ? 0.5f : 0.12f) * (v - e);
        }

        private static float alpha(float cutoff, int rate) {
            if (rate <= 0) rate = 48000;
            float dt = 1f / rate;
            float rc = 1f / (2f * (float) Math.PI * cutoff);
            return dt / (rc + dt);
        }
    }
}
