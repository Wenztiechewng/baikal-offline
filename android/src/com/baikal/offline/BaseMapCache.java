package com.baikal.offline;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.view.View;

/** UI-thread only. One bitmap per map view, never includes dynamic overlays. */
public final class BaseMapCache {
    private static final long MAX_PIXELS = 4L * 1024 * 1024;
    private final Paint filter = new Paint(Paint.FILTER_BITMAP_FLAG);
    private Bitmap bitmap;
    private Canvas raster;
    private Object key;
    private int width, height, padX, padY;
    private float x, y, scale;
    private boolean disabled;

    // Null means the cached image was already painted. Otherwise the caller
    // must render the vector layer on the returned canvas and call finish.
    public Canvas begin(Canvas screen, View view, Object layer, float cx, float cy,
                        float mpp, boolean scaling) {
        int w = view.getWidth(), h = view.getHeight();
        if (w != width || h != height) {
            width = w;
            height = h;
            bitmap = null;
            raster = null;
            key = null;
            disabled = false;
            padX = Math.min(192, w / 6);
            padY = Math.min(192, h / 6);
        }
        int bw = w + 2 * padX, bh = h + 2 * padY;
        if (scaling || disabled || w < 1 || h < 1 || (long) bw * bh > MAX_PIXELS
                || screen.isHardwareAccelerated()) {
            return prepare(screen, w, h, cx, cy, mpp);
        }
        if (bitmap == null) {
            try {
                bitmap = Bitmap.createBitmap(bw, bh, Bitmap.Config.ARGB_8888);
                bitmap.setDensity(Bitmap.DENSITY_NONE);
                raster = new Canvas(bitmap);
            } catch (OutOfMemoryError exhausted) {
                bitmap = null;
                disabled = true;
                return prepare(screen, w, h, cx, cy, mpp);
            }
        }
        float dx = (x - cx) / mpp, dy = (cy - y) / mpp;
        if (layer == key && scale == mpp && Math.abs(dx) <= padX && Math.abs(dy) <= padY) {
            screen.drawBitmap(bitmap, dx - padX, dy - padY, filter);
            return null;
        }
        key = layer;
        scale = mpp;
        x = cx;
        y = cy;
        bitmap.eraseColor(0xfff1f0e5);
        return prepare(raster, bw, bh, cx, cy, mpp);
    }

    private static Canvas prepare(Canvas c, int w, int h, float cx, float cy, float mpp) {
        c.save();
        c.translate(w / 2f, h / 2f);
        c.scale(1f / mpp, -1f / mpp);
        c.translate(-cx, -cy);
        return c;
    }

    public void finish(Canvas target, Canvas screen) {
        target.restore();
        if (target != screen) screen.drawBitmap(bitmap, -padX, -padY, filter);
    }
}
