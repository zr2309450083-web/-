package com.yefeng.majmax.hookprobe;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import com.yefeng.majmax.hookprobe.manager.BrandPalette;
import java.util.Collections;

/* JADX INFO: loaded from: classes2.dex (local path removed) */
final class GameTopUi {
    static final int BORDER = -4814264;
    static final int DANGER = -2078648;
    static final int GOLD = -611019;
    static final int ICON_BOLT = 6;
    static final int ICON_CHEVRON_DOWN = 1;
    static final int ICON_CHEVRON_RIGHT = 4;
    static final int ICON_CHEVRON_UP = 2;
    static final int ICON_GOLD = -611019;
    static final int ICON_GRID = 0;
    static final int ICON_INFO = 3;
    static final int ICON_SPARK = 5;
    static final int STATE_AMBER = -1922757;
    static final int STATE_GREEN = -12332932;
    private static final int STROKE = 1;

    private GameTopUi() {
    }

    static float density(Context context) {
        float f = context.getResources().getDisplayMetrics().density;
        if (f <= 0.0f) {
            return 1.0f;
        }
        return f;
    }

    static int dp(Context context, float f) {
        return (int) ((f * density(context)) + 0.5f);
    }

    static Typeface medium() {
        return Typeface.create("sans-serif-medium", 0);
    }

    static GradientDrawable round(Context context, float f, int i, int i2, int i3) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(0);
        gradientDrawable.setCornerRadius(dp(context, f));
        gradientDrawable.setColor(i);
        if (i3 > 0) {
            gradientDrawable.setStroke(dp(context, i3), i2);
        }
        return gradientDrawable;
    }

    static GradientDrawable solid(Context context, float f, int i) {
        return shape(context, f, i, 0, 0.0f);
    }

    static GradientDrawable shape(Context context, float f, int i, int i2, float f2) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(0);
        gradientDrawable.setCornerRadius(GameTopDesign.pxFloat(context, f));
        gradientDrawable.setColor(i);
        if (f2 > 0.0f) {
            gradientDrawable.setStroke(GameTopDesign.strokePx(context, f2), i2);
        }
        return gradientDrawable;
    }

    static GradientDrawable gradient(Context context, float f, int i, int i2) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(0);
        gradientDrawable.setCornerRadius(GameTopDesign.pxFloat(context, f));
        gradientDrawable.setOrientation(GradientDrawable.Orientation.TOP_BOTTOM);
        gradientDrawable.setColors(new int[]{i, i2});
        return gradientDrawable;
    }

    static void pressable(View view, GradientDrawable gradientDrawable) {
        if (view == null || gradientDrawable == null) {
            return;
        }
        view.setBackground(new RippleDrawable(ColorStateList.valueOf(BrandPalette.GAME_RIPPLE), gradientDrawable, null));
    }

    static TextView text(Context context, float f, int i, boolean z) {
        TextView textView = new TextView(context);
        textView.setTextSize(f);
        textView.setTextColor(i);
        if (z) {
            textView.setTypeface(z ? medium() : Typeface.SANS_SERIF);
        } else {
            textView.setTypeface(Typeface.create("sans-serif", 0));
        }
        textView.setIncludeFontPadding(false);
        return textView;
    }

    static TextView label(Context context, float f, int i, boolean z) {
        return text(context, GameTopDesign.sp(context, f), i, z);
    }

    static int withAlpha(int i, float f) {
        return (i & 16777215) | (Math.round(Color.alpha(i) * Math.max(0.0f, Math.min(1.0f, f))) << 24);
    }

    static GradientDrawable panel(Context context) {
        GradientDrawable gradientDrawableGradient = gradient(context, 20.0f, BrandPalette.VIOLET_TOP, BrandPalette.VIOLET_BOTTOM);
        gradientDrawableGradient.setStroke(GameTopDesign.strokePx(context, 1.0f), BrandPalette.GAME_PANEL_STROKE_COLOR);
        return gradientDrawableGradient;
    }

    static GradientDrawable row(Context context) {
        return shape(context, 16.0f, BrandPalette.VIOLET_CARD, BrandPalette.VIOLET_STROKE, 0.75f);
    }

    static GradientDrawable tabBand(Context context) {
        return solid(context, 16.0f, BrandPalette.VIOLET_TAB);
    }

    static GradientDrawable tabActive(Context context) {
        return gradient(context, 12.0f, BrandPalette.GAME_AMBER_LIGHT, BrandPalette.VIOLET_ACCENT);
    }

    static GradientDrawable tabIdle(Context context) {
        return solid(context, 12.0f, 0);
    }

    static GradientDrawable chip(Context context) {
        return solid(context, 12.0f, BrandPalette.GAME_CHIP_BG);
    }

    static GradientDrawable statePill(Context context) {
        return solid(context, 496.0f, BrandPalette.GAME_AMBER_PILL_BG);
    }

    static GradientDrawable cell(Context context, boolean z) {
        if (z) {
            return gradient(context, 12.0f, BrandPalette.GAME_AMBER_LIGHT, BrandPalette.VIOLET_ACCENT);
        }
        return solid(context, 12.0f, BrandPalette.GAME_CHIP_BG);
    }

    static GradientDrawable primary(Context context) {
        return gradient(context, 16.0f, BrandPalette.GAME_AMBER_LIGHT, BrandPalette.VIOLET_ACCENT);
    }

    static GradientDrawable field(Context context) {
        return solid(context, 8.0f, BrandPalette.GAME_CHIP_BG);
    }

    static final class Glyph extends View {
        private final RectF box;
        private final int kind;
        private final Paint paint;
        private final Path path;
        private final int sizePx;
        private final float stroke;

        Glyph(Context context, int i, int i2, int i3, float f) {
            super(context);
            Paint paint = new Paint(1);
            this.paint = paint;
            this.path = new Path();
            this.box = new RectF();
            this.kind = i;
            this.sizePx = i3;
            this.stroke = f;
            paint.setColor(i2);
            paint.setStrokeCap(Paint.Cap.ROUND);
            paint.setStrokeJoin(Paint.Join.ROUND);
            setLayoutParams(new ViewGroup.LayoutParams(i3, i3));
        }

        void setColor(int i) {
            if (this.paint.getColor() == i) {
                return;
            }
            this.paint.setColor(i);
            invalidate();
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            ViewGroup.LayoutParams layoutParams = getLayoutParams();
            setMeasuredDimension(resolveSize((layoutParams == null || layoutParams.width <= 0) ? Math.max(this.sizePx, getSuggestedMinimumWidth()) : layoutParams.width, i), resolveSize((layoutParams == null || layoutParams.height <= 0) ? Math.max(this.sizePx, getSuggestedMinimumHeight()) : layoutParams.height, i2));
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float fMin = Math.min(getWidth(), this.sizePx);
            float fMin2 = Math.min(getHeight(), this.sizePx);
            if (fMin <= 0.0f || fMin2 <= 0.0f) {
                return;
            }
            canvas.save();
            canvas.translate((getWidth() - fMin) / 2.0f, (getHeight() - fMin2) / 2.0f);
            int i = this.kind;
            if (i == 0) {
                float fMin3 = Math.min(fMin, fMin2);
                float f = 0.18f * fMin3;
                float f2 = (fMin3 - f) / 2.0f;
                float f3 = (fMin - fMin3) / 2.0f;
                float f4 = (fMin2 - fMin3) / 2.0f;
                float f5 = 0.26f * f2;
                this.paint.setStyle(Paint.Style.STROKE);
                this.paint.setStrokeWidth(this.stroke);
                this.box.set(f3, f4, f3 + f2, f4 + f2);
                canvas.drawRoundRect(this.box, f5, f5, this.paint);
                float f6 = f2 + f;
                this.box.offset(f6, 0.0f);
                canvas.drawRoundRect(this.box, f5, f5, this.paint);
                this.box.offset(0.0f, f6);
                canvas.drawRoundRect(this.box, f5, f5, this.paint);
                this.box.offset(-f6, 0.0f);
                canvas.drawRoundRect(this.box, f5, f5, this.paint);
            } else if (i == 1 || i == 2) {
                float fMin4 = Math.min(fMin, fMin2) * 0.2f;
                float f7 = fMin2 / 2.0f;
                float f8 = 0.62f * fMin4;
                this.path.reset();
                if (this.kind == 1) {
                    float f9 = fMin / 2.0f;
                    float f10 = f8 / 2.0f;
                    float f11 = f7 - f10;
                    this.path.moveTo(f9 - fMin4, f11);
                    this.path.lineTo(f9, f7 + f10);
                    this.path.lineTo(f9 + fMin4, f11);
                } else {
                    float f12 = fMin / 2.0f;
                    float f13 = f8 / 2.0f;
                    float f14 = f7 + f13;
                    this.path.moveTo(f12 - fMin4, f14);
                    this.path.lineTo(f12, f7 - f13);
                    this.path.lineTo(f12 + fMin4, f14);
                }
                this.paint.setStyle(Paint.Style.STROKE);
                this.paint.setStrokeWidth(this.stroke);
                canvas.drawPath(this.path, this.paint);
            } else if (i == 4) {
                float fMin5 = Math.min(fMin, fMin2) * 0.2f;
                float f15 = fMin / 2.0f;
                this.path.reset();
                float f16 = (0.62f * fMin5) / 2.0f;
                float f17 = f15 - f16;
                float f18 = fMin2 / 2.0f;
                this.path.moveTo(f17, f18 - fMin5);
                this.path.lineTo(f15 + f16, f18);
                this.path.lineTo(f17, f18 + fMin5);
                this.paint.setStyle(Paint.Style.STROKE);
                this.paint.setStrokeWidth(this.stroke);
                canvas.drawPath(this.path, this.paint);
            } else if (i == 5 || i == 6) {
                float f19 = fMin / 2.0f;
                float f20 = fMin2 / 2.0f;
                float fMin6 = Math.min(fMin, fMin2) * 0.25f;
                this.path.reset();
                if (this.kind == 6) {
                    float f21 = 0.2f * fMin6;
                    this.path.moveTo(f19 + f21, f20 - fMin6);
                    float f22 = 0.7f * fMin6;
                    float f23 = 0.15f * fMin6;
                    float f24 = f20 + f23;
                    this.path.lineTo(f19 - f22, f24);
                    this.path.lineTo(f19, f24);
                    this.path.lineTo(f19 - f21, fMin6 + f20);
                    float f25 = f20 - f23;
                    this.path.lineTo(f22 + f19, f25);
                    this.path.lineTo(f19, f25);
                } else {
                    this.path.moveTo(f19, f20 - fMin6);
                    float f26 = 0.28f * fMin6;
                    float f27 = f19 + f26;
                    float f28 = f20 - f26;
                    this.path.lineTo(f27, f28);
                    this.path.lineTo(f19 + fMin6, f20);
                    float f29 = f20 + f26;
                    this.path.lineTo(f27, f29);
                    this.path.lineTo(f19, f20 + fMin6);
                    float f30 = f19 - f26;
                    this.path.lineTo(f30, f29);
                    this.path.lineTo(f19 - fMin6, f20);
                    this.path.lineTo(f30, f28);
                }
                this.path.close();
                this.paint.setStyle(Paint.Style.FILL);
                canvas.drawPath(this.path, this.paint);
            } else {
                float fMin7 = (Math.min(fMin, fMin2) / 2.0f) - this.stroke;
                float f31 = fMin / 2.0f;
                float f32 = fMin2 / 2.0f;
                this.paint.setStyle(Paint.Style.STROKE);
                this.paint.setStrokeWidth(this.stroke);
                canvas.drawCircle(f31, f32, fMin7, this.paint);
                this.paint.setStyle(Paint.Style.FILL);
                float fMax = Math.max(this.stroke * 0.9f, 0.13f * fMin7);
                canvas.drawCircle(f31, f32 - (0.42f * fMin7), fMax, this.paint);
                this.paint.setStrokeWidth(Math.max(this.stroke, fMax * 1.7f));
                this.paint.setStyle(Paint.Style.STROKE);
                canvas.drawLine(f31, f32 - (0.12f * fMin7), f31, f32 + (fMin7 * 0.48f), this.paint);
            }
            canvas.restore();
        }
    }

    static final class HandleView extends View {
        static final int TOUCH_DP = 80;
        static final int TOUCH_WIDTH_DP = 48;
        static final int VISIBLE_DP = 64;
        static final int WIDTH_DP = 16;
        private final GradientDrawable body;
        private final Path chevron;
        private boolean concealed;
        private boolean left;
        private final Paint paint;
        private int stateColor;

        HandleView(Context context) {
            this(context, false);
        }

        HandleView(Context context, boolean z) {
            super(context);
            this.paint = new Paint(1);
            this.chevron = new Path();
            this.stateColor = GameTopUi.STATE_AMBER;
            this.left = z;
            this.body = GameTopUi.round(context, 10.0f, BrandPalette.VIOLET_TOP, BrandPalette.GAME_PANEL_STROKE_COLOR, 1);
            setClickable(true);
            setFocusable(true);
            setSystemGestureExclusionRects(Collections.singletonList(new Rect(0, 0, GameTopUi.dp(context, 48.0f), GameTopUi.dp(context, 80.0f))));
        }

        void setStateColor(int i) {
            if (this.stateColor == i) {
                return;
            }
            this.stateColor = i;
            invalidate();
        }

        int stateColor() {
            return this.stateColor;
        }

        boolean isLeft() {
            return this.left;
        }

        void setLeftEdge(boolean z) {
            if (this.left == z) {
                return;
            }
            this.left = z;
            invalidate();
        }

        void setConcealed(boolean z) {
            if (this.concealed == z) {
                return;
            }
            this.concealed = z;
            invalidate();
        }

        boolean isConcealed() {
            return this.concealed;
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            setMeasuredDimension(resolveSize(GameTopUi.dp(getContext(), 48.0f), i), resolveSize(GameTopUi.dp(getContext(), 80.0f), i2));
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            if (this.concealed) {
                return;
            }
            int width = getWidth();
            int height = getHeight();
            if (width <= 0 || height <= 0) {
                return;
            }
            int iMin = Math.min(width, GameTopUi.dp(getContext(), 16.0f));
            int iMin2 = Math.min(height, GameTopUi.dp(getContext(), 64.0f));
            int i = (height - iMin2) / 2;
            int i2 = this.left ? 0 : width - iMin;
            int iDp = GameTopUi.dp(getContext(), 12.0f);
            GradientDrawable gradientDrawable = this.body;
            boolean z = this.left;
            gradientDrawable.setBounds(z ? -iDp : i2, i, z ? iMin : width + iDp, i + iMin2);
            this.body.draw(canvas);
            float f = i2 + (iMin / 2.0f);
            float f2 = i + (iMin2 / 2.0f);
            this.paint.setStyle(Paint.Style.FILL);
            this.paint.setColor(this.stateColor);
            canvas.drawCircle(f, f2 - GameTopUi.dp(getContext(), 12.0f), GameTopUi.dp(getContext(), 3.0f), this.paint);
            float fDp = GameTopUi.dp(getContext(), 4.0f);
            float f3 = this.left ? 1.0f : -1.0f;
            float fDp2 = f2 + GameTopUi.dp(getContext(), 9.0f);
            this.chevron.reset();
            float f4 = (f3 * fDp) / 2.0f;
            float f5 = f - f4;
            this.chevron.moveTo(f5, fDp2 - fDp);
            this.chevron.lineTo(f + f4, fDp2);
            this.chevron.lineTo(f5, fDp2 + fDp);
            this.paint.setStyle(Paint.Style.STROKE);
            this.paint.setStrokeWidth(GameTopUi.dp(getContext(), 1.8f));
            this.paint.setStrokeCap(Paint.Cap.ROUND);
            this.paint.setStrokeJoin(Paint.Join.ROUND);
            this.paint.setColor(-611019);
            canvas.drawPath(this.chevron, this.paint);
        }

        @Override // android.view.View
        public void setPressed(boolean z) {
            super.setPressed(z);
            setAlpha(z ? 0.7f : 1.0f);
        }
    }

    static final class StatusDot extends View {
        private final int box;
        private final Paint core;
        private final Paint halo;

        StatusDot(Context context) {
            super(context);
            this.halo = new Paint(1);
            this.core = new Paint(1);
            int iPx = GameTopDesign.px(context, 18.0f);
            this.box = iPx;
            setColor(GameTopUi.STATE_AMBER);
            setLayoutParams(new ViewGroup.LayoutParams(iPx, iPx));
        }

        void setColor(int i) {
            if (this.core.getColor() == i) {
                return;
            }
            this.core.setColor(i);
            this.halo.setColor(GameTopUi.withAlpha(i, 0.18f));
            invalidate();
        }

        int color() {
            return this.core.getColor();
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            setMeasuredDimension(resolveSize(this.box, i), resolveSize(this.box, i2));
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            if (width <= 0.0f || height <= 0.0f) {
                return;
            }
            float f = width / 2.0f;
            float f2 = height / 2.0f;
            float fMin = Math.min(width, height) / 2.0f;
            canvas.drawCircle(f, f2, fMin, this.halo);
            canvas.drawCircle(f, f2, 0.44444445f * fMin, this.core);
        }
    }

    static final class Switch extends View {
        private boolean busy;
        private int frame;
        private final int margin;
        private boolean on;
        private final int padH;
        private final Paint paint;
        private float position;
        private boolean sliding;
        private final int thumbSize;
        private final RectF track;
        private final int trackHeight;
        private final GradientDrawable trackOff;
        private final GradientDrawable trackOn;
        private final int trackWidth;

        Switch(Context context) {
            super(context);
            this.paint = new Paint(1);
            this.track = new RectF();
            int iPx = GameTopDesign.px(context, 52.0f);
            this.trackWidth = iPx;
            this.trackHeight = GameTopDesign.px(context, 32.0f);
            this.thumbSize = GameTopDesign.px(context, 24.0f);
            this.margin = GameTopDesign.px(context, 4.0f);
            int iPx2 = GameTopDesign.px(context, 8.0f);
            this.padH = iPx2;
            this.trackOn = GameTopUi.gradient(context, 16.0f, BrandPalette.GAME_AMBER_LIGHT, BrandPalette.VIOLET_ACCENT);
            this.trackOff = GameTopUi.solid(context, 16.0f, BrandPalette.VIOLET_TRACK);
            setLayoutParams(new ViewGroup.LayoutParams(iPx + (iPx2 * 2), GameTopDesign.px(context, 48.0f)));
            setContentDescription("开关");
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            ViewGroup.LayoutParams layoutParams = getLayoutParams();
            int i3 = 0;
            int iMax = Math.max(this.trackWidth + (this.padH * 2), (layoutParams == null || layoutParams.width <= 0) ? 0 : layoutParams.width);
            int iPx = GameTopDesign.px(getContext(), 48.0f);
            int i4 = this.trackHeight;
            if (layoutParams != null && layoutParams.height > 0) {
                i3 = layoutParams.height;
            }
            setMeasuredDimension(resolveSize(iMax, i), resolveSize(Math.max(iPx, Math.max(i4, i3)), i2));
        }

        void setOn(boolean z, boolean z2) {
            boolean z3 = this.on == z;
            this.on = z;
            float f = z ? 1.0f : 0.0f;
            if (z3) {
                boolean z4 = this.sliding;
                if (!z4 && this.position == f) {
                    return;
                }
                if (z2 && z4 && isAttachedToWindow()) {
                    return;
                }
            }
            if (!z2 || !GameTopDesign.canAnimate(this)) {
                this.frame++;
                this.sliding = false;
                this.position = f;
                invalidate();
                return;
            }
            slideTo(f);
        }

        void setBusy(boolean z) {
            if (this.busy == z) {
                return;
            }
            this.busy = z;
            setAlpha(z ? 0.55f : 1.0f);
        }

        boolean isOn() {
            return this.on;
        }

        float position() {
            return this.position;
        }

        private void slideTo(final float f) {
            final int i = this.frame + 1;
            this.frame = i;
            this.sliding = true;
            final float f2 = this.position;
            final float f3 = f - f2;
            final long jUptimeMillis = SystemClock.uptimeMillis();
            final long jMax = Math.max(1L, 180L);
            postOnAnimation(new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameTopUi.Switch.1
                @Override // java.lang.Runnable
                public void run() {
                    if (i != Switch.this.frame) {
                        return;
                    }
                    float fUptimeMillis = (SystemClock.uptimeMillis() - jUptimeMillis) / jMax;
                    if (fUptimeMillis >= 1.0f || !Switch.this.isAttachedToWindow()) {
                        Switch.this.sliding = false;
                        Switch.this.position = f;
                        Switch.this.invalidate();
                        return;
                    }
                    Switch.this.position = f2 + (f3 * GameTopDesign.ease(GameTopDesign.EASE_STANDARD, fUptimeMillis));
                    Switch.this.invalidate();
                    Switch.this.postOnAnimation(this);
                }
            });
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            float width = getWidth();
            float height = getHeight();
            if (width <= 0.0f || height <= 0.0f) {
                return;
            }
            int i = this.trackWidth;
            float f = (width - i) / 2.0f;
            int i2 = this.trackHeight;
            float f2 = (height - i2) / 2.0f;
            this.track.set(f, f2, i + f, i2 + f2);
            GradientDrawable gradientDrawable = this.on ? this.trackOn : this.trackOff;
            gradientDrawable.setBounds((int) this.track.left, (int) this.track.top, (int) this.track.right, (int) this.track.bottom);
            gradientDrawable.draw(canvas);
            int i3 = this.thumbSize;
            float f3 = i3 / 2.0f;
            float f4 = this.track.left + this.margin + f3 + (((this.trackWidth - (this.margin * 2)) - i3) * this.position);
            float fCenterY = this.track.centerY();
            this.paint.setStyle(Paint.Style.FILL);
            this.paint.setColor(BrandPalette.GAME_THUMB);
            this.paint.setShadowLayer(GameTopDesign.px(getContext(), 2.0f), 0.0f, GameTopDesign.px(getContext(), 1.0f), 1493172224);
            canvas.drawCircle(f4, fCenterY, f3, this.paint);
            this.paint.clearShadowLayer();
            if (this.busy) {
                this.paint.setStyle(Paint.Style.STROKE);
                this.paint.setStrokeWidth(Math.max(1.0f, GameTopDesign.pxFloat(getContext(), 1.5f)));
                this.paint.setColor(GameTopUi.withAlpha(BrandPalette.GAME_AMBER_TEXT, 0.55f));
                RectF rectF = this.track;
                canvas.drawRoundRect(rectF, rectF.height() / 2.0f, this.track.height() / 2.0f, this.paint);
                this.paint.setStyle(Paint.Style.FILL);
            }
        }
    }
}
