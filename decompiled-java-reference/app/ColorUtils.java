package com.tvhuesync.app;

import android.graphics.Bitmap;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: ColorUtils.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u0015\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u0013\n\u0002\b\u0004\n\u0002\u0010\u0011\n\u0002\b\u0003\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006J\u0018\u0010\u0007\u001a\u00020\u00042\u0006\u0010\b\u001a\u00020\u00042\b\b\u0002\u0010\t\u001a\u00020\nJ\u000e\u0010\u000b\u001a\u00020\u00042\u0006\u0010\b\u001a\u00020\u0004J\u001e\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\n2\u0006\u0010\u0010\u001a\u00020\nJ!\u0010\u0011\u001a\b\u0012\u0004\u0012\u00020\u00040\u00122\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0013\u001a\u00020\n¢\u0006\u0002\u0010\u0014¨\u0006\u0015"}, d2 = {"Lcom/tvhuesync/app/ColorUtils;", "", "()V", "averageColor", "", "bitmap", "Landroid/graphics/Bitmap;", "boostDarkColor", "rgb", "minChannel", "", "normalizeToFullBrightness", "rgbToXy", "", "r255", "g255", "b255", "sampleHorizontalZones", "", "zoneCount", "(Landroid/graphics/Bitmap;I)[[I", "app_debug"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class ColorUtils {
    public static final ColorUtils INSTANCE = new ColorUtils();

    private ColorUtils() {
    }

    public final double[] rgbToXy(int r255, int g255, int b255) {
        double r = ((double) r255) / 255.0d;
        double g = ((double) g255) / 255.0d;
        double b = ((double) b255) / 255.0d;
        double r2 = r > 0.04045d ? Math.pow((r + 0.055d) / 1.055d, 2.4d) : r / 12.92d;
        double g2 = g > 0.04045d ? Math.pow((g + 0.055d) / 1.055d, 2.4d) : g / 12.92d;
        double b2 = b > 0.04045d ? Math.pow((b + 0.055d) / 1.055d, 2.4d) : b / 12.92d;
        double X = (0.649926d * r2) + (0.103455d * g2) + (0.197109d * b2);
        double Y = (0.234327d * r2) + (0.743075d * g2) + (0.022598d * b2);
        double Z = (r2 * 0.0d) + (0.053077d * g2) + (1.035763d * b2);
        double sum = X + Y + Z;
        if (sum == 0.0d) {
            return new double[]{0.3127d, 0.329d};
        }
        double x = X / sum;
        double y = Y / sum;
        return new double[]{x, y};
    }

    public final int[] averageColor(Bitmap bitmap) {
        Bitmap bitmap2 = bitmap;
        Intrinsics.checkNotNullParameter(bitmap2, "bitmap");
        int w = bitmap.getWidth();
        int h = bitmap.getHeight();
        long rSum = 0;
        long gSum = 0;
        long bSum = 0;
        long count = 0;
        int stepX = Math.max(1, w / 32);
        int stepY = Math.max(1, h / 32);
        int y = 0;
        while (y < h) {
            int x = 0;
            while (x < w) {
                int pixel = bitmap2.getPixel(x, y);
                rSum += (long) ((pixel >> 16) & 255);
                gSum += (long) ((pixel >> 8) & 255);
                bSum += (long) (pixel & 255);
                count++;
                x += stepX;
                bitmap2 = bitmap;
                w = w;
                h = h;
            }
            y += stepY;
            bitmap2 = bitmap;
        }
        if (count == 0) {
            return new int[]{255, 255, 255};
        }
        long rSum2 = bSum / count;
        return new int[]{RangesKt.coerceIn((int) (rSum / count), 0, 255), RangesKt.coerceIn((int) (gSum / count), 0, 255), RangesKt.coerceIn((int) rSum2, 0, 255)};
    }

    public final int[][] sampleHorizontalZones(Bitmap bitmap, int zoneCount) {
        Bitmap bitmap2 = bitmap;
        Intrinsics.checkNotNullParameter(bitmap2, "bitmap");
        int n = RangesKt.coerceIn(zoneCount, 1, 10);
        int[][] out = new int[n][];
        for (int r7 = 0; r7 < n; r7++) {
            out[r7] = new int[]{0, 0, 0};
        }
        int px = bitmap.getWidth();
        int h = bitmap.getHeight();
        int i = 0;
        while (i < n) {
            int left = (i * px) / n;
            int right = RangesKt.coerceAtMost(((i + 1) * px) / n, px);
            long rs = 0;
            long gs = 0;
            long bs = 0;
            long count = 0;
            int y0 = h / 10;
            int x = h - (h / 10);
            int stepX = Math.max(1, (right - left) / 10);
            int n2 = n;
            int stepY = Math.max(1, (x - y0) / 10);
            int y = y0;
            while (y < x) {
                int y1 = x;
                int y2 = left;
                while (y2 < right) {
                    int w = px;
                    int px2 = bitmap2.getPixel(y2, y);
                    rs += (long) ((px2 >> 16) & 255);
                    gs += (long) ((px2 >> 8) & 255);
                    bs += (long) (px2 & 255);
                    count++;
                    y2 += stepX;
                    bitmap2 = bitmap;
                    px = w;
                    left = left;
                    right = right;
                }
                y += stepY;
                bitmap2 = bitmap;
                x = y1;
            }
            int w2 = px;
            if (count > 0) {
                out[i] = normalizeToFullBrightness(new int[]{(int) (rs / count), (int) (gs / count), (int) (bs / count)});
            }
            i++;
            bitmap2 = bitmap;
            n = n2;
            px = w2;
        }
        return out;
    }

    public static /* synthetic */ int[] boostDarkColor$default(ColorUtils colorUtils, int[] r1, int r2, int r3, Object obj) {
        if ((r3 & 2) != 0) {
            r2 = 12;
        }
        return colorUtils.boostDarkColor(r1, r2);
    }

    public final int[] boostDarkColor(int[] rgb, int minChannel) {
        Intrinsics.checkNotNullParameter(rgb, "rgb");
        int maxC = Math.max(rgb[0], Math.max(rgb[1], rgb[2]));
        return maxC >= minChannel ? rgb : new int[]{Math.min(255, minChannel), Math.min(255, minChannel), Math.min(255, minChannel)};
    }

    public final int[] normalizeToFullBrightness(int[] rgb) {
        Intrinsics.checkNotNullParameter(rgb, "rgb");
        int maxC = Math.max(rgb[0], Math.max(rgb[1], rgb[2]));
        if (maxC <= 0) {
            return new int[]{255, 255, 255};
        }
        if (maxC >= 255) {
            return rgb;
        }
        double scale = 255.0d / ((double) maxC);
        return new int[]{RangesKt.coerceIn((int) (((double) rgb[0]) * scale), 0, 255), RangesKt.coerceIn((int) (((double) rgb[1]) * scale), 0, 255), RangesKt.coerceIn((int) (((double) rgb[2]) * scale), 0, 255)};
    }
}
