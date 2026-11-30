package com.tvhuesync.app;

import android.app.Activity;
import android.content.Intent;
import android.content.SharedPreferences;
import android.media.projection.MediaProjectionManager;
import android.os.Build;
import android.os.Bundle;
import android.util.Log;

import java.util.ArrayList;

/**
 * Invisible (translucent) trampoline that starts Hue sync with NO visible flash.
 *
 * AYA Launcher opens this on boot instead of MainActivity. It reads the saved
 * bridge pairing, requests MediaProjection (auto-approved because the PROJECT_MEDIA
 * app-op is "allow", so no dialog shows), starts ScreenCaptureService, and finishes.
 * Because its theme is translucent the user only ever sees the launcher behind it.
 */
public final class AutoStartActivity extends Activity {
    private static final String TAG = "TvHueSync";
    private static final int REQ = 7011;

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        ProjectionHelper.appContext = getApplicationContext();
        // Erken (başlatıcı) ve yedek (BOOT_COMPLETED) tetikler çakışmasın: zaten çalışıyorsa atla.
        try {
            java.lang.reflect.Field f = Class.forName("com.tvhuesync.app.ScreenCaptureService")
                    .getDeclaredField("hasActiveProjection");
            f.setAccessible(true);
            if (f.getBoolean(null)) {
                Log.d(TAG, "AUTOSTART: senkron zaten calisiyor, atlaniyor");
                finish();
                return;
            }
        } catch (Throwable ignored) {
        }
        try {
            SharedPreferences p = getSharedPreferences("tvhuesync", MODE_PRIVATE);
            String bridge = p.getString("bridge_ip", "");
            String user = p.getString("username", "");
            String key = p.getString("client_key", "");
            if (bridge.isEmpty() || user.isEmpty() || key.isEmpty()) {
                Log.w(TAG, "AUTOSTART: kopru eslesmesi yok, baslatilmiyor");
                finish();
                return;
            }
            MediaProjectionManager m =
                    (MediaProjectionManager) getSystemService(MEDIA_PROJECTION_SERVICE);
            Intent ci = Build.VERSION.SDK_INT >= 34
                    ? m.createScreenCaptureIntent(
                            android.media.projection.MediaProjectionConfig.createConfigForDefaultDisplay())
                    : m.createScreenCaptureIntent();
            startActivityForResult(ci, REQ);
        } catch (Throwable e) {
            Log.w(TAG, "AUTOSTART: onCreate hata: " + e, e);
            finish();
        }
    }

    @Override
    protected void onActivityResult(int req, int res, Intent data) {
        super.onActivityResult(req, res, data);
        try {
            if (req == REQ && res == Activity.RESULT_OK && data != null) {
                SharedPreferences p = getSharedPreferences("tvhuesync", MODE_PRIVATE);
                Intent s = new Intent();
                s.setClassName(this, "com.tvhuesync.app.ScreenCaptureService");
                s.putExtra("extra_result_code", res);
                s.putExtra("extra_result_data", data);
                s.putExtra("extra_bridge_ip", p.getString("bridge_ip", ""));
                s.putExtra("extra_username", p.getString("username", ""));
                s.putExtra("extra_client_key", p.getString("client_key", ""));
                s.putStringArrayListExtra("extra_light_ids", new ArrayList<String>());
                if (Build.VERSION.SDK_INT >= 26) {
                    startForegroundService(s);
                } else {
                    startService(s);
                }
                p.edit().putBoolean("sync_running", true).apply();
                // Ekran kapanınca senkronu durdurup ışıkları kapatan izleyiciyi başlat.
                try {
                    Intent pw = new Intent();
                    pw.setClassName(this, "com.tvhuesync.app.PowerWatchService");
                    startService(pw);
                } catch (Throwable ignored) {
                }
                Log.d(TAG, "AUTOSTART: senkron baslatildi (gorunur pencere yok)");
            } else {
                Log.w(TAG, "AUTOSTART: media projection alinamadi res=" + res);
            }
        } catch (Throwable e) {
            Log.w(TAG, "AUTOSTART: servis baslatma hatasi: " + e, e);
        } finally {
            finish();
        }
    }
}
