package com.tvhuesync.app;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.util.Log;

/**
 * Starts Hue sync automatically when the TV powers on.
 *
 * On BOOT_COMPLETED it waits a few seconds (so Wi-Fi and the Hue bridge are up),
 * then launches MainActivity with the "autosync" extra. MainActivity starts the
 * sync and immediately moves itself to the back (see v1.20), so the user just sees
 * the launcher while sync runs in the background. Background launch is allowed
 * because the app holds SYSTEM_ALERT_WINDOW.
 */
public final class BootReceiver extends BroadcastReceiver {
    private static final String TAG = "TvHueSync";

    @Override
    public void onReceive(Context context, Intent intent) {
        String action = intent != null ? intent.getAction() : null;
        if (action == null) {
            return;
        }
        if (!Intent.ACTION_BOOT_COMPLETED.equals(action)
                && !"android.intent.action.QUICKBOOT_POWERON".equals(action)
                && !"com.htc.intent.action.QUICKBOOT_POWERON".equals(action)) {
            return;
        }
        Log.d(TAG, "BOOT: acilis algilandi, senkron birkac saniye sonra baslatilacak");
        final Context app = context.getApplicationContext();
        final PendingResult pending = goAsync();
        Thread t = new Thread(new Runnable() {
            public void run() {
                try {
                    Thread.sleep(9000);
                } catch (InterruptedException ignored) {
                }
                try {
                    Intent i = new Intent();
                    i.setClassName(app, "com.tvhuesync.app.MainActivity");
                    i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                    i.putExtra("autosync", true);
                    app.startActivity(i);
                    Log.d(TAG, "BOOT: MainActivity autosync baslatildi");
                } catch (Throwable e) {
                    Log.w(TAG, "BOOT: baslatma hatasi: " + e, e);
                } finally {
                    try {
                        pending.finish();
                    } catch (Throwable ignored) {
                    }
                }
            }
        }, "TvHueSync-boot");
        t.setDaemon(true);
        t.start();
    }
}
