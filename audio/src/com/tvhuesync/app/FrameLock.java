package com.tvhuesync.app;

import android.media.ImageReader;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;

/**
 * Fixes a native crash (SIGSEGV in processLatestFrame).
 *
 * When the display mode changes (SmartTube switching resolution/refresh rate at
 * video start), ScreenCaptureService recreates its capture on the main thread
 * and closes the ImageReader while the capture coroutine is still reading pixels
 * from an Image of that reader. Both now go through one lock.
 */
public final class FrameLock {
    private static final Object LOCK = new Object();
    private static Method process;

    public static Object process(Object service, Object continuation) throws Throwable {
        if (process == null) {
            Class<?> c = Class.forName("com.tvhuesync.app.ScreenCaptureService");
            for (Method m : c.getDeclaredMethods()) {
                if (m.getName().equals("access$processLatestFrame")) {
                    m.setAccessible(true);
                    process = m;
                    break;
                }
            }
        }
        synchronized (LOCK) {
            try {
                return process.invoke(null, service, continuation);
            } catch (InvocationTargetException e) {
                throw e.getCause();
            }
        }
    }

    public static void close(ImageReader reader) {
        synchronized (LOCK) {
            reader.close();
        }
    }
}
