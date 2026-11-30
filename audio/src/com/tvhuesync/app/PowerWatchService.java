package com.tvhuesync.app;

import android.app.Service;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.os.IBinder;
import android.os.PowerManager;
import android.util.Log;

import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.io.InputStream;
import java.io.ByteArrayOutputStream;
import java.security.cert.X509Certificate;
import javax.net.ssl.HostnameVerifier;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLSession;
import javax.net.ssl.TrustManager;
import javax.net.ssl.X509TrustManager;
import org.json.JSONArray;
import org.json.JSONObject;

/**
 * While sync runs, watches for the screen turning off / the TV shutting down and
 * then stops the sync and turns the Hue lights off.
 *
 * SCREEN_OFF can't be declared in the manifest, so this lightweight service (kept
 * alive by ScreenCaptureService's foreground service) registers it at runtime.
 * Started by AutoStartActivity right after sync begins.
 */
public final class PowerWatchService extends Service {
    private static final String TAG = "TvHueSync";
    private BroadcastReceiver receiver;
    private volatile boolean shuttingDown;
    private HueWatchdog watchdog;

    @Override
    public IBinder onBind(Intent i) {
        return null;
    }

    @Override
    public void onCreate() {
        super.onCreate();
        AudioReactive.powerWatchRunning = true;
        AudioReactive.blackout = false;
        receiver = new BroadcastReceiver() {
            @Override
            public void onReceive(Context c, Intent intent) {
                String a = intent != null ? intent.getAction() : null;
                if (Intent.ACTION_SCREEN_OFF.equals(a)
                        || Intent.ACTION_SHUTDOWN.equals(a)
                        || "android.intent.action.QUICKBOOT_POWEROFF".equals(a)) {
                    Log.d(TAG, "POWER: kapanma algilandi (" + a + ") -> senkron dur + isiklar kapat");
                    shutdownSync();
                }
            }
        };
        IntentFilter f = new IntentFilter();
        f.addAction(Intent.ACTION_SCREEN_OFF);
        f.addAction(Intent.ACTION_SHUTDOWN);
        f.addAction("android.intent.action.QUICKBOOT_POWEROFF");
        registerReceiver(receiver, f);
        Log.d(TAG, "POWER: izleyici kuruldu");
        watchdog = new HueWatchdog(this);
        Thread w = new Thread(watchdog, "TvHueSync-watchdog");
        w.setDaemon(true);
        w.start();
    }

    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {
        return START_STICKY;
    }

    private void shutdownSync() {
        if (shuttingDown) {
            return;
        }
        shuttingDown = true;
        final Context app = getApplicationContext();
        // 1) Akis hemen siyah gondersin: ag gecikse bile isiklar aninda karanlik.
        AudioReactive.blackout = true;
        PowerManager.WakeLock wl = null;
        try {
            PowerManager pm = (PowerManager) app.getSystemService(Context.POWER_SERVICE);
            wl = pm.newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "TvHueSync:poweroff");
            wl.acquire(20000);
        } catch (Throwable e) {
            Log.w(TAG, "POWER: wakelock alinamadi: " + e);
        }
        final PowerManager.WakeLock lock = wl;
        Thread t = new Thread(new Runnable() {
            public void run() {
                try {
                    sleep(700); // birkac siyah kare koprude islensin
                    // 2) Entertainment alanini kendimiz durdur (akis aktifken REST komutlari yok sayilir).
                    stopEntertainmentAreas(app);
                    // 3) Senkron servisini durdur.
                    try {
                        Intent s = new Intent();
                        s.setClassName(app, "com.tvhuesync.app.ScreenCaptureService");
                        app.stopService(s);
                    } catch (Throwable e) {
                        Log.w(TAG, "POWER: servis durdurma hatasi: " + e);
                    }
                    // 4) Isiklari kapat. Alan durunca kopru isiklari akis oncesi duruma (acik)
                    // geri getiriyor; bu birkac saniye surebildigi icin sik sik tekrarla.
                    lightsOff(app);
                    long[] again = {500, 1000, 1500, 2500};
                    for (long d : again) {
                        sleep(d);
                        lightsOff(app);
                    }
                } finally {
                    AudioReactive.blackout = false;
                    shuttingDown = false;
                    try {
                        if (lock != null && lock.isHeld()) {
                            lock.release();
                        }
                    } catch (Throwable ignored) {
                    }
                    try {
                        stopSelf();
                    } catch (Throwable ignored) {
                    }
                }
            }
        }, "TvHueSync-poweroff");
        t.start();
    }

    private static void sleep(long ms) {
        try {
            Thread.sleep(ms);
        } catch (InterruptedException ignored) {
        }
    }

    /** CLIP v2: aktif entertainment_configuration'lari "stop" ile kapatir. */
    private void stopEntertainmentAreas(Context app) {
        try {
            SharedPreferences p = app.getSharedPreferences("tvhuesync", MODE_PRIVATE);
            String bridge = p.getString("bridge_ip", "");
            String user = p.getString("username", "");
            if (bridge.isEmpty() || user.isEmpty()) {
                return;
            }
            String base = "https://" + bridge + "/clip/v2/resource/entertainment_configuration";
            String body = https(base, "GET", user, null);
            if (body == null) {
                return;
            }
            JSONArray data = new JSONObject(body).optJSONArray("data");
            if (data == null) {
                return;
            }
            for (int i = 0; i < data.length(); i++) {
                JSONObject o = data.getJSONObject(i);
                if ("active".equals(o.optString("status"))) {
                    String id = o.optString("id");
                    https(base + "/" + id, "PUT", user, "{\"action\":\"stop\"}");
                    Log.d(TAG, "POWER: entertainment alani durduruldu " + id);
                }
            }
        } catch (Throwable e) {
            Log.w(TAG, "POWER: alan durdurma hatasi: " + e);
        }
    }

    private static String https(String u, String method, String key, String body) {
        for (int attempt = 0; attempt < 4; attempt++) {
            HttpsURLConnection c = null;
            try {
                SSLContext ctx = SSLContext.getInstance("TLS");
                ctx.init(null, new TrustManager[] {new X509TrustManager() {
                    public void checkClientTrusted(X509Certificate[] a, String b) {}
                    public void checkServerTrusted(X509Certificate[] a, String b) {}
                    public X509Certificate[] getAcceptedIssuers() {
                        return new X509Certificate[0];
                    }
                }}, null);
                c = (HttpsURLConnection) new URL(u).openConnection();
                c.setSSLSocketFactory(ctx.getSocketFactory());
                c.setHostnameVerifier(new HostnameVerifier() {
                    public boolean verify(String h, SSLSession s) {
                        return true;
                    }
                });
                c.setRequestMethod(method);
                c.setRequestProperty("hue-application-key", key);
                c.setConnectTimeout(3000);
                c.setReadTimeout(3000);
                if (body != null) {
                    c.setDoOutput(true);
                    c.setRequestProperty("Content-Type", "application/json");
                    OutputStream os = c.getOutputStream();
                    os.write(body.getBytes("UTF-8"));
                    os.close();
                }
                int code = c.getResponseCode();
                InputStream in = code < 400 ? c.getInputStream() : c.getErrorStream();
                ByteArrayOutputStream bo = new ByteArrayOutputStream();
                if (in != null) {
                    byte[] b = new byte[4096];
                    int n;
                    while ((n = in.read(b)) > 0) bo.write(b, 0, n);
                    in.close();
                }
                if (code >= 200 && code < 300) {
                    return bo.toString("UTF-8");
                }
                Log.w(TAG, "POWER: " + method + " HTTP " + code);
                return null;
            } catch (Throwable e) {
                Log.w(TAG, "POWER: https deneme " + attempt + " hata: " + e);
                sleep(700);
            } finally {
                if (c != null) {
                    try {
                        c.disconnect();
                    } catch (Throwable ignored) {
                    }
                }
            }
        }
        return null;
    }

    private void lightsOff(Context app) {
        try {
            SharedPreferences p = app.getSharedPreferences("tvhuesync", MODE_PRIVATE);
            String bridge = p.getString("bridge_ip", "");
            String user = p.getString("username", "");
            if (bridge.isEmpty() || user.isEmpty()) {
                return;
            }
            for (int attempt = 0; attempt < 6; attempt++) {
                HttpURLConnection c = null;
                try {
                    URL url = new URL("http://" + bridge + "/api/" + user + "/groups/0/action");
                    c = (HttpURLConnection) url.openConnection();
                    c.setRequestMethod("PUT");
                    c.setDoOutput(true);
                    c.setConnectTimeout(3000);
                    c.setReadTimeout(3000);
                    OutputStream os = c.getOutputStream();
                    os.write("{\"on\":false}".getBytes("UTF-8"));
                    os.flush();
                    os.close();
                    int code = c.getResponseCode();
                    Log.d(TAG, "POWER: isiklar kapatildi, HTTP " + code);
                    if (code >= 200 && code < 300) {
                        return;
                    }
                } catch (Throwable e) {
                    Log.w(TAG, "POWER: isik kapatma denemesi " + attempt + " hata: " + e);
                } finally {
                    if (c != null) {
                        try {
                            c.disconnect();
                        } catch (Throwable ignored) {
                        }
                    }
                }
                try {
                    Thread.sleep(500);
                } catch (InterruptedException ignored) {
                }
            }
        } catch (Throwable e) {
            Log.w(TAG, "POWER: lightsOff hata: " + e);
        }
    }

    @Override
    public void onDestroy() {
        AudioReactive.powerWatchRunning = false;
        if (watchdog != null) {
            watchdog.cancel();
        }
        try {
            if (receiver != null) {
                unregisterReceiver(receiver);
            }
        } catch (Throwable ignored) {
        }
        super.onDestroy();
    }
}
