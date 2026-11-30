package com.tvhuesync.app;

import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.PowerManager;
import android.util.Log;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.Iterator;

import org.json.JSONArray;
import org.json.JSONObject;

/**
 * Bridge-side safety net for TV power-off.
 *
 * The TV may cut the network or freeze the app before it can send "lights off".
 * So while sync streams, this sends a heartbeat to a CLIP sensor on the Hue bridge
 * (status alternates 1/2). A rule on the bridge turns all lights off when the
 * heartbeat stops changing for TIMEOUT while still armed (status > 0). A normal,
 * user-initiated stop with the screen on disarms it (status 0), so lights stay.
 */
final class HueWatchdog implements Runnable {
    private static final String TAG = "TvHueSync";
    private static final String SENSOR_UID = "tvhuesync-heartbeat-1";
    private static final String SENSOR_NAME = "TvHueSync kalp atisi";
    private static final String RULE_NAME = "TvHueSync TV kapandi";
    private static final String TIMEOUT = "PT00:00:20";
    private static final long BEAT_MS = 5000;
    private static final long STREAM_FRESH_MS = 3000;

    private final Context app;
    private volatile boolean stop;
    private String sensorId;
    private boolean armed;
    private int beat = 1;
    private int tick;
    private long streamingSinceMs;
    private int inactiveChecks;
    private long lastRestartMs;
    private long noStreamSinceMs;

    HueWatchdog(Context app) {
        this.app = app.getApplicationContext();
    }

    void cancel() {
        stop = true;
    }

    public void run() {
        Log.d(TAG, "WATCHDOG: basladi");
        while (!stop) {
            try {
                boolean streaming = System.currentTimeMillis() - AudioReactive.lastStreamMs < STREAM_FRESH_MS;
                if (streaming) {
                    long now = System.currentTimeMillis();
                    if (streamingSinceMs == 0) streamingSinceMs = now;
                    if (++tick % 2 == 0 && now - streamingSinceMs > 25000 && !AudioReactive.blackout) {
                        checkStreamAlive(now);
                    }
                    if (sensorId == null) {
                        provision();
                    }
                    if (sensorId != null) {
                        beat = beat == 1 ? 2 : 1;
                        if (put("/sensors/" + sensorId + "/state", "{\"status\":" + beat + "}") && !armed) {
                            armed = true;
                            Log.d(TAG, "WATCHDOG: kopru bekcisi kuruldu (sensor " + sensorId + ")");
                        }
                    }
                } else {
                    streamingSinceMs = 0;
                    inactiveChecks = 0;
                    // Capture running but the Hue stream never started (the app's
                    // connect step sometimes silently gives up): restart after 30 s.
                    long now = System.currentTimeMillis();
                    if (projectionActive() && isInteractive() && !AudioReactive.blackout) {
                        if (noStreamSinceMs == 0) noStreamSinceMs = now;
                        if (now - noStreamSinceMs > 30000 && now - lastRestartMs > 60000) {
                            Log.w(TAG, "WATCHDOG: yakalama var ama Hue akisi yok, senkron yeniden baslatiliyor");
                            noStreamSinceMs = 0;
                            restartSync(now);
                        }
                    } else {
                        noStreamSinceMs = 0;
                    }
                }
                if (!streaming && armed && isInteractive() && !AudioReactive.blackout) {
                    // Sync stopped by the user while the TV is on: keep the lights as they are.
                    if (put("/sensors/" + sensorId + "/state", "{\"status\":0}")) {
                        armed = false;
                        Log.d(TAG, "WATCHDOG: senkron elle durdu, bekci devre disi");
                    }
                }
            } catch (Throwable e) {
                Log.w(TAG, "WATCHDOG: hata " + e);
            }
            try {
                Thread.sleep(BEAT_MS);
            } catch (InterruptedException e) {
                break;
            }
        }
    }

    /**
     * The bridge can drop the entertainment session (seen: ECONNREFUSED, then the
     * app keeps sending into a closed socket and the lights freeze). The app has
     * no reconnect, so if our area is no longer active on the bridge while we're
     * streaming, restart the sync.
     */
    private void checkStreamAlive(long now) {
        SharedPreferences p = app.getSharedPreferences("tvhuesync", Context.MODE_PRIVATE);
        String bridge = p.getString("bridge_ip", "");
        String user = p.getString("username", "");
        if (bridge.isEmpty() || user.isEmpty()) return;
        String body = PowerWatchService.https(
                "https://" + bridge + "/clip/v2/resource/entertainment_configuration", "GET", user, null);
        if (body == null) return; // bridge unreachable: don't guess
        boolean active = body.contains("\"status\":\"active\"") || body.contains("\"status\": \"active\"");
        if (active) {
            inactiveChecks = 0;
            return;
        }
        inactiveChecks++;
        Log.w(TAG, "WATCHDOG: kopruda senkron alani aktif degil (" + inactiveChecks + ")");
        if (inactiveChecks < 2 || now - lastRestartMs < 60000) return;
        lastRestartMs = now;
        inactiveChecks = 0;
        streamingSinceMs = 0;
        Log.w(TAG, "WATCHDOG: Hue baglantisi kopmus, senkron yeniden baslatiliyor");
        restartSync(now);
    }

    private static boolean projectionActive() {
        try {
            java.lang.reflect.Field f = Class.forName("com.tvhuesync.app.ScreenCaptureService")
                    .getDeclaredField("hasActiveProjection");
            f.setAccessible(true);
            return f.getBoolean(null);
        } catch (Throwable e) {
            return false;
        }
    }

    private void restartSync(long now) {
        lastRestartMs = now;
        try {
            Intent s = new Intent();
            s.setClassName(app, "com.tvhuesync.app.ScreenCaptureService");
            app.stopService(s);
            Thread.sleep(1500);
            Intent a = new Intent();
            a.setClassName(app, "com.tvhuesync.app.AutoStartActivity");
            a.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            app.startActivity(a);
        } catch (Throwable e) {
            Log.w(TAG, "WATCHDOG: yeniden baslatma hatasi: " + e);
        }
    }

    private boolean isInteractive() {
        try {
            PowerManager pm = (PowerManager) app.getSystemService(Context.POWER_SERVICE);
            return pm.isInteractive();
        } catch (Throwable e) {
            return true;
        }
    }

    /** Finds or creates the heartbeat sensor and the bridge rule. */
    private void provision() throws Exception {
        String id = null;
        String sensors = request("GET", "/sensors", null);
        if (sensors == null) return;
        JSONObject all = new JSONObject(sensors);
        for (Iterator<String> it = all.keys(); it.hasNext(); ) {
            String k = it.next();
            if (SENSOR_UID.equals(all.getJSONObject(k).optString("uniqueid"))) {
                id = k;
                break;
            }
        }
        if (id == null) {
            String r = request("POST", "/sensors", "{\"name\":\"" + SENSOR_NAME
                    + "\",\"type\":\"CLIPGenericStatus\",\"modelid\":\"TvHueSync\","
                    + "\"manufacturername\":\"TvHueSync\",\"swversion\":\"1\",\"uniqueid\":\"" + SENSOR_UID + "\"}");
            id = successId(r);
            if (id == null) {
                Log.w(TAG, "WATCHDOG: sensor olusturulamadi: " + r);
                return;
            }
        }
        String rules = request("GET", "/rules", null);
        if (rules == null) return;
        JSONObject ra = new JSONObject(rules);
        boolean ok = false;
        String addr = "/sensors/" + id + "/state/status";
        for (Iterator<String> it = ra.keys(); it.hasNext(); ) {
            String k = it.next();
            JSONObject rule = ra.getJSONObject(k);
            if (RULE_NAME.equals(rule.optString("name"))) {
                if (rule.toString().contains(addr.replace("/", "\\/")) || rule.toString().contains(addr)) {
                    ok = true;
                } else {
                    request("DELETE", "/rules/" + k, null); // stale rule pointing at an old sensor
                }
            }
        }
        if (!ok) {
            JSONObject body = new JSONObject();
            body.put("name", RULE_NAME);
            JSONArray cond = new JSONArray();
            cond.put(new JSONObject().put("address", addr).put("operator", "gt").put("value", "0"));
            cond.put(new JSONObject().put("address", addr).put("operator", "ddx").put("value", TIMEOUT));
            body.put("conditions", cond);
            JSONArray act = new JSONArray();
            act.put(new JSONObject().put("address", "/groups/0/action").put("method", "PUT")
                    .put("body", new JSONObject().put("on", false)));
            act.put(new JSONObject().put("address", "/sensors/" + id + "/state").put("method", "PUT")
                    .put("body", new JSONObject().put("status", 0)));
            body.put("actions", act);
            String r = request("POST", "/rules", body.toString());
            if (successId(r) == null) {
                Log.w(TAG, "WATCHDOG: kural olusturulamadi: " + r);
                return;
            }
            Log.d(TAG, "WATCHDOG: kopru kurali olusturuldu");
        }
        sensorId = id;
    }

    private static String successId(String r) {
        try {
            return new JSONArray(r).getJSONObject(0).getJSONObject("success").getString("id");
        } catch (Throwable e) {
            return null;
        }
    }

    private boolean put(String path, String body) {
        String r = request("PUT", path, body);
        return r != null && r.contains("success");
    }

    private String request(String method, String path, String body) {
        SharedPreferences p = app.getSharedPreferences("tvhuesync", Context.MODE_PRIVATE);
        String bridge = p.getString("bridge_ip", "");
        String user = p.getString("username", "");
        if (bridge.isEmpty() || user.isEmpty()) return null;
        HttpURLConnection c = null;
        try {
            c = (HttpURLConnection) new URL("http://" + bridge + "/api/" + user + path).openConnection();
            c.setRequestMethod(method);
            c.setConnectTimeout(3000);
            c.setReadTimeout(3000);
            if (body != null) {
                c.setDoOutput(true);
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
            return bo.toString("UTF-8");
        } catch (Throwable e) {
            Log.w(TAG, "WATCHDOG: " + method + " " + path.replaceAll("/\\d+", "/#") + " hata: " + e);
            return null;
        } finally {
            if (c != null) c.disconnect();
        }
    }
}
