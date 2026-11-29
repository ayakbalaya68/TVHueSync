package com.tvhuesync.app;

import android.app.Service;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.os.IBinder;
import android.util.Log;

import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;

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

    @Override
    public IBinder onBind(Intent i) {
        return null;
    }

    @Override
    public void onCreate() {
        super.onCreate();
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
    }

    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {
        return START_STICKY;
    }

    private void shutdownSync() {
        final Context app = getApplicationContext();
        try {
            Intent s = new Intent();
            s.setClassName(app, "com.tvhuesync.app.ScreenCaptureService");
            app.stopService(s);
        } catch (Throwable e) {
            Log.w(TAG, "POWER: servis durdurma hatasi: " + e);
        }
        Thread t = new Thread(new Runnable() {
            public void run() {
                try {
                    Thread.sleep(600);
                } catch (InterruptedException ignored) {
                }
                lightsOff(app);
            }
        }, "TvHueSync-poweroff");
        t.setDaemon(true);
        t.start();
    }

    private void lightsOff(Context app) {
        try {
            SharedPreferences p = app.getSharedPreferences("tvhuesync", MODE_PRIVATE);
            String bridge = p.getString("bridge_ip", "");
            String user = p.getString("username", "");
            if (bridge.isEmpty() || user.isEmpty()) {
                return;
            }
            for (int attempt = 0; attempt < 3; attempt++) {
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
        } finally {
            try {
                stopSelf();
            } catch (Throwable ignored) {
            }
        }
    }

    @Override
    public void onDestroy() {
        try {
            if (receiver != null) {
                unregisterReceiver(receiver);
            }
        } catch (Throwable ignored) {
        }
        super.onDestroy();
    }
}
