package com.tvhuesync.app;

import android.content.Context;
import android.content.Intent;
import android.media.projection.MediaProjection;
import android.media.projection.MediaProjectionManager;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;

/**
 * Wraps getMediaProjection for ScreenCaptureService.
 *
 * At TV boot the TCL system can register the foreground service late, so
 * getMediaProjection throws "Media projections require a foreground service of
 * type MEDIA_PROJECTION" and the whole app crashed. Retry for a few seconds; if
 * it still fails, return null (no crash) and relaunch AutoStartActivity shortly
 * after so sync still starts.
 */
public final class ProjectionHelper {
    private static final String TAG = "TvHueSync";
    private static int relaunches;
    static Context appContext;

    public static MediaProjection get(MediaProjectionManager m, int code, Intent data) {
        long start = SystemClock.uptimeMillis();
        for (int attempt = 0; attempt < 12; attempt++) {
            try {
                MediaProjection p = m.getMediaProjection(code, data);
                if (attempt > 0) {
                    Log.d(TAG, "PROJECTION: " + attempt + ". denemede alindi ("
                            + (SystemClock.uptimeMillis() - start) + " ms)");
                }
                relaunches = 0;
                return p;
            } catch (SecurityException e) {
                Log.w(TAG, "PROJECTION: henuz hazir degil, tekrar (" + attempt + "): " + e.getMessage());
                SystemClock.sleep(500);
            } catch (Throwable e) {
                Log.w(TAG, "PROJECTION: hata: " + e);
                break;
            }
        }
        scheduleRelaunch();
        return null;
    }

    private static void scheduleRelaunch() {
        final Context c = appContext;
        if (c == null || relaunches >= 3) {
            Log.w(TAG, "PROJECTION: alinamadi, yeniden deneme yok");
            return;
        }
        relaunches++;
        Log.w(TAG, "PROJECTION: alinamadi, 5 sn sonra AutoStart yeniden (" + relaunches + ")");
        new Handler(Looper.getMainLooper()).postDelayed(new Runnable() {
            public void run() {
                try {
                    Intent i = new Intent();
                    i.setClassName(c, "com.tvhuesync.app.AutoStartActivity");
                    i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                    c.startActivity(i);
                } catch (Throwable e) {
                    Log.w(TAG, "PROJECTION: yeniden baslatma hatasi: " + e);
                }
            }
        }, 5000);
    }
}
