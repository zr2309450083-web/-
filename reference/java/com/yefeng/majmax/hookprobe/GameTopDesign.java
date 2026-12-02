package com.yefeng.majmax.hookprobe;

import android.content.Context;
import android.os.SystemClock;
import android.provider.Settings;
import android.util.DisplayMetrics;
import android.view.View;

/* JADX INFO: loaded from: classes2.dex (local path removed) */
final class GameTopDesign {
    static final int AMBER_DARK = -1653099;
    static final int AMBER_LIGHT = -1256793;
    static final int AMBER_PILL_BG = -12503229;
    static final int AMBER_TEXT = -1521767;
    static final int ANCHOR_TOP = 8;
    static final int CELL_H = 48;
    static final int CHEVRON = 24;
    static final int CHEVRON_GAP = 4;
    static final int CHIP_BG = -13028538;
    static final int CHIP_PAD_H = 8;
    static final int CHIP_PAD_V = 4;
    static final int CHIP_RADIUS = 12;
    static final int COLLAPSED_H = 72;
    static final int DANGER = -2078648;
    static final int DOT = 8;
    static final int DOT_HALO = 18;
    static final int EDGE_MARGIN = 8;
    static final int FIELD_H = 56;
    static final int GRIP_CORNER_FALLBACK = 32;
    static final int GRIP_CORNER_GAP = 8;
    static final int HEADER_GAP = 8;
    static final int HEADER_H = 56;
    static final int HEADER_INSET = 0;
    static final float HOST_SCALE = 1.0f;
    static final int INFO = 20;
    static final int INK = -790792;
    static final int INK_KEY = -3291686;
    static final int INK_OFF = -6384725;
    static final int INK_SECONDARY = -5266244;
    static final int INK_TAB_OFF = -4805955;
    static final float LETTER_SPACING = 0.02f;
    static final int MINT = -8857422;
    static final long MS_COLLAPSE = 220;
    static final long MS_CONTENT_IN = 200;
    static final long MS_CONTENT_IN_DELAY = 80;
    static final long MS_CONTENT_OUT = 120;
    static final long MS_EXPAND = 280;
    static final long MS_ROW_STAGGER = 30;
    static final long MS_TAB = 220;
    static final long MS_TAB_CONTENT = 160;
    static final long MS_TOGGLE = 180;
    static final int ON_AMBER = -13358032;
    static final int PANEL_BG_BOTTOM = -14935251;
    static final int PANEL_BG_TOP = -13620672;
    static final int PANEL_PAD_BOTTOM = 12;
    static final int PANEL_PAD_COLLAPSED_H = 12;
    static final int PANEL_PAD_COLLAPSED_V = 8;
    static final int PANEL_PAD_H = 12;
    static final int PANEL_PAD_TOP = 8;
    static final int PANEL_RADIUS = 20;
    static final float PANEL_STROKE = 1.0f;
    static final int PANEL_STROKE_COLOR = -9018033;
    static final int PANEL_W = 360;
    static final int PILL_PAD_H = 8;
    static final int PILL_PAD_V = 4;
    static final int RIPPLE = 602326677;
    static final int ROW_BG = -13094587;
    static final int ROW_GAP = 8;
    static final int ROW_H = 64;
    static final int ROW_H_STATUS = 56;
    static final int ROW_INNER_GAP = 8;
    static final int ROW_PAD_END = 12;
    static final int ROW_PAD_START = 12;
    static final int ROW_RADIUS = 16;
    static final int ROW_STROKE = -11911339;
    static final int ROW_TRANSLATE = 6;
    static final int TABS_H = 56;
    static final int TABS_MARGIN_BOTTOM = 8;
    static final int TABS_MARGIN_TOP = 4;
    static final int TABS_PAD = 4;
    static final int TABS_RADIUS = 16;
    static final int TAB_CONTAINER_BG = -14672592;
    static final int TAB_GAP = 4;
    static final int TAB_RADIUS = 12;
    static final float TEXT_CHIP = 14.0f;
    static final float TEXT_INFO = 12.0f;
    static final float TEXT_PILL = 12.0f;
    static final float TEXT_ROW_DESC = 13.0f;
    static final float TEXT_ROW_TITLE = 16.0f;
    static final float TEXT_STATUS_KEY = 14.0f;
    static final float TEXT_STATUS_VALUE = 14.0f;
    static final float TEXT_TAB = 14.0f;
    static final float TEXT_TITLE = 18.0f;
    static final int THUMB = -1812;
    static final int TOGGLE_H = 32;
    static final int TOGGLE_MARGIN = 4;
    static final int TOGGLE_THUMB = 24;
    static final int TOGGLE_TOUCH_PAD = 8;
    static final int TOGGLE_W = 52;
    static final int TOUCH_MIN = 48;
    static final int TRACK_OFF = -11910316;
    static final float[] EASE_EXPAND = {0.2f, 0.8f, 0.2f, 1.0f};
    static final float[] EASE_COLLAPSE = {0.3f, 0.0f, 0.8f, 0.15f};
    static final float[] EASE_STANDARD = {0.2f, 0.0f, 0.0f, 1.0f};

    private static float bezierAxis(float f, float f2, float f3) {
        float f4 = 1.0f - f;
        float f5 = 3.0f * f4;
        return (f4 * f5 * f * f2) + (f5 * f * f * f3) + (f * f * f);
    }

    static float clamp(float f) {
        float f2 = 0.0f;
        if (f >= 0.0f) {
            f2 = 1.0f;
            if (f <= 1.0f) {
                return f;
            }
        }
        return f2;
    }

    static float sp(Context context, float f) {
        return f;
    }

    private GameTopDesign() {
    }

    static float scale(Context context) {
        DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
        if (displayMetrics == null || displayMetrics.density <= 0.0f) {
            return 1.0f;
        }
        return displayMetrics.density;
    }

    static int visiblePx(Context context, float f) {
        return px(context, f);
    }

    static int px(Context context, float f) {
        return Math.round(f * scale(context));
    }

    static float pxFloat(Context context, float f) {
        return f * scale(context);
    }

    static int strokePx(Context context, float f) {
        return Math.max(1, px(context, f));
    }

    static int panelWidth(Context context, int i) {
        int iPx = px(context, 360.0f);
        return i > 0 ? Math.min(iPx, i) : iPx;
    }

    static float ease(float[] fArr, float f) {
        float f2 = 0.0f;
        if (f <= 0.0f) {
            return 0.0f;
        }
        float f3 = 1.0f;
        if (f >= 1.0f) {
            return 1.0f;
        }
        float f4 = fArr[0];
        float f5 = fArr[1];
        float f6 = fArr[2];
        float f7 = fArr[3];
        float f8 = f;
        for (int i = 0; i < 24; i++) {
            f8 = (f2 + f3) / 2.0f;
            if (bezierAxis(f8, f4, f6) < f) {
                f2 = f8;
            } else {
                f3 = f8;
            }
        }
        return bezierAxis(f8, f5, f7);
    }

    static float animatorScale(Context context) {
        try {
            return Settings.Global.getFloat(context.getContentResolver(), "animator_duration_scale", 1.0f);
        } catch (LinkageError | RuntimeException unused) {
            return 1.0f;
        }
    }

    static boolean canAnimate(View view) {
        return view != null && view.isAttachedToWindow() && view.getHandler() != null && animatorScale(view.getContext()) > 0.0f;
    }

    static int windowReserve(Context context, int i) {
        return Math.max(0, i - (px(context, 8.0f) * 2));
    }

    static final class Motion {
        private long duration;
        private float[] easing;
        private Runnable end;
        private Frame frame;
        private final View host;
        private boolean running;
        private long startAt;
        private final Runnable tick = new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopDesign.Motion.1
            @Override // java.lang.Runnable
            public void run() {
                Motion.this.step();
            }
        };

        interface Frame {
            void frame(float f);
        }

        Motion(View view) {
            this.host = view;
        }

        boolean running() {
            return this.running;
        }

        void start(long j, float[] fArr, Frame frame, Runnable runnable) {
            cancel();
            if (this.host == null || frame == null) {
                if (runnable != null) {
                    runnable.run();
                    return;
                }
                return;
            }
            this.duration = Math.max(1L, j);
            if (fArr == null) {
                fArr = GameTopDesign.EASE_STANDARD;
            }
            this.easing = fArr;
            this.frame = frame;
            this.end = runnable;
            this.startAt = SystemClock.uptimeMillis();
            this.running = true;
            this.host.postOnAnimation(this.tick);
        }

        void cancel() {
            if (this.running) {
                this.running = false;
                this.host.removeCallbacks(this.tick);
                Frame frame = this.frame;
                Runnable runnable = this.end;
                this.frame = null;
                this.end = null;
                if (frame != null) {
                    frame.frame(1.0f);
                }
                if (runnable != null) {
                    runnable.run();
                }
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void step() {
            if (this.running) {
                Frame frame = this.frame;
                Runnable runnable = this.end;
                float fUptimeMillis = (SystemClock.uptimeMillis() - this.startAt) / this.duration;
                if (fUptimeMillis >= 1.0f || !this.host.isAttachedToWindow()) {
                    this.running = false;
                    this.frame = null;
                    this.end = null;
                    if (frame != null) {
                        frame.frame(1.0f);
                    }
                    if (runnable != null) {
                        runnable.run();
                        return;
                    }
                    return;
                }
                if (frame != null) {
                    frame.frame(GameTopDesign.ease(this.easing, fUptimeMillis));
                }
                this.host.postOnAnimation(this.tick);
            }
        }
    }
}
