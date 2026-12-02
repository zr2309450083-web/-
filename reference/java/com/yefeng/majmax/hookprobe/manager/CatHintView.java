package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.os.SystemClock;
import android.view.View;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.math.MathKt;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: CatHintView.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0001\u0018\u0000 \u00192\u00020\u0001:\u0001\u0019B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J&\u0010\u000e\u001a\u00020\u00002\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\r2\u0006\u0010\u0010\u001a\u00020\u0011J\u0018\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\r2\u0006\u0010\u0015\u001a\u00020\rH\u0014J\u0010\u0010\u0016\u001a\u00020\u00132\u0006\u0010\u0017\u001a\u00020\u0018H\u0014R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\rX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u001a"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/CatHintView;", "Landroid/view/View;", "context", "Landroid/content/Context;", "<init>", "(Landroid/content/Context;)V", "paint", "Landroid/graphics/Paint;", "textPaint", "action", "", "percent", "palette", "", "bind", "rank", "hasWeight", "", "onMeasure", "", "widthMeasureSpec", "heightMeasureSpec", "onDraw", "canvas", "Landroid/graphics/Canvas;", "Companion", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class CatHintView extends View {
    private static final Path face;
    private String action;
    private final Paint paint;
    private int palette;
    private String percent;
    private final Paint textPaint;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;

    /* JADX INFO: compiled from: CatHintView.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u001d\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\u00072\u0006\u0010\t\u001a\u00020\nH\u0000¢\u0006\u0002\b\u000bR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\f"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/CatHintView$Companion;", "", "<init>", "()V", "face", "Landroid/graphics/Path;", "paletteIndex", "", "rank", "hasWeight", "", "paletteIndex$MajsoulHookProbe_arm64Release", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final int paletteIndex$MajsoulHookProbe_arm64Release(int rank, boolean hasWeight) {
            if (hasWeight) {
                return RangesKt.coerceIn(rank, 0, 2);
            }
            return 2;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public CatHintView(Context context) {
        super(context);
        Intrinsics.checkNotNullParameter(context, "context");
        this.paint = new Paint(1);
        Paint paint = new Paint(1);
        paint.setTypeface(Typeface.create(Typeface.DEFAULT, 0));
        paint.setTextAlign(Paint.Align.CENTER);
        this.textPaint = paint;
        this.action = "";
        this.percent = "";
        this.palette = 2;
        setClickable(false);
        setFocusable(false);
    }

    static {
        Path path = new Path();
        path.moveTo(7.0f, 43.0f);
        path.cubicTo(3.0f, 39.0f, 3.0f, 32.0f, 6.0f, 25.0f);
        path.lineTo(9.0f, 18.0f);
        path.lineTo(12.0f, 8.0f);
        path.quadTo(14.0f, 3.0f, 18.0f, 7.0f);
        path.lineTo(24.0f, 14.0f);
        path.cubicTo(31.0f, 11.0f, 40.0f, 11.0f, 47.0f, 14.0f);
        path.lineTo(54.0f, 7.0f);
        path.quadTo(58.0f, 3.0f, 61.0f, 8.0f);
        path.lineTo(65.0f, 18.0f);
        path.cubicTo(69.0f, 24.0f, 71.0f, 32.0f, 68.0f, 39.0f);
        path.cubicTo(65.0f, 46.0f, 58.0f, 49.0f, 49.0f, 50.0f);
        path.lineTo(22.0f, 50.0f);
        path.cubicTo(15.0f, 50.0f, 10.0f, 48.0f, 7.0f, 43.0f);
        path.close();
        face = path;
    }

    public final CatHintView bind(String action, String percent, int rank, boolean hasWeight) {
        Intrinsics.checkNotNullParameter(action, "action");
        Intrinsics.checkNotNullParameter(percent, "percent");
        this.action = action;
        this.percent = percent;
        this.palette = INSTANCE.paletteIndex$MajsoulHookProbe_arm64Release(rank, hasWeight);
        setContentDescription(action + " " + percent);
        invalidate();
        return this;
    }

    @Override // android.view.View
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        float f = getResources().getDisplayMetrics().density;
        this.textPaint.setTextSize(getResources().getDisplayMetrics().scaledDensity * 10.0f);
        setMeasuredDimension(View.resolveSize(MathKt.roundToInt(42.0f * f), widthMeasureSpec), View.resolveSize(MathKt.roundToInt(f * 35.0f), heightMeasureSpec));
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        float f;
        int i;
        int i2;
        int i3;
        int i4;
        int i5;
        Intrinsics.checkNotNullParameter(canvas, "canvas");
        super.onDraw(canvas);
        float width = getWidth();
        float width2 = getWidth() * 0.2f;
        float height = getHeight() - width2;
        if (width <= 0.0f || height <= 0.0f) {
            return;
        }
        canvas.save();
        canvas.translate(0.0f, width2);
        boolean z = this.palette == 0;
        int i6 = z ? -7046 : -10965266;
        int i7 = z ? -11688 : -13665859;
        int i8 = z ? -1052 : -6629121;
        float f2 = width * 0.66f;
        float f3 = f2 / 76.0f;
        float f4 = f3 * 56.0f;
        float f5 = height * 0.38f;
        float f6 = (f5 - f4) + 2.0f;
        RectF rectF = new RectF(1.0f, f5, width - 1.0f, height - 1.0f);
        this.paint.setStyle(Paint.Style.FILL);
        this.paint.setShader(null);
        this.paint.setColor(1342904102);
        float f7 = 0.045f * height;
        float f8 = 0.1f * height;
        canvas.drawRoundRect(new RectF(2.0f, f5 + f7, width - 2.0f, height - 0.5f), f8, f8, this.paint);
        this.paint.setColor(z ? -5606363 : -14659203);
        canvas.drawRoundRect(rectF, f8, f8, this.paint);
        RectF rectF2 = new RectF(rectF.left, rectF.top, rectF.right, rectF.bottom - f7);
        this.paint.setShader(new LinearGradient(0.0f, f5, 0.0f, height, new int[]{i6, z ? -9879 : -12216106, i7}, new float[]{0.0f, 0.45f, 1.0f}, Shader.TileMode.CLAMP));
        canvas.drawRoundRect(rectF2, f8, f8, this.paint);
        this.paint.setShader(null);
        this.paint.setStyle(Paint.Style.STROKE);
        this.paint.setStrokeWidth(1.0f);
        this.paint.setColor(i8);
        canvas.drawRoundRect(rectF, f8, f8, this.paint);
        this.paint.setStyle(Paint.Style.STROKE);
        this.paint.setStrokeWidth(RangesKt.coerceAtLeast(0.018f * height, 1.0f));
        this.paint.setColor(z ? -1073741840 : -1713835265);
        float f9 = f5 + 2.0f;
        canvas.drawLine(0.11f * width, f9, width * 0.65f, f9, this.paint);
        this.paint.setStyle(Paint.Style.FILL);
        canvas.save();
        float f10 = (width - f2) - (0.025f * width);
        if (z) {
            float fSin = (float) ((Math.sin(((SystemClock.uptimeMillis() * 3.141592653589793d) * 2.0d) / 2100.0d) * 0.5d) + 0.5d);
            float f11 = (f2 / 2.0f) + f10;
            f = f6;
            float f12 = f + (f4 * 0.6f);
            float f13 = f2 * 0.8f;
            this.paint.setStyle(Paint.Style.FILL);
            this.paint.setShader(new RadialGradient(f11, f12, f13, new int[]{Color.argb((int) (150 + (70 * fSin)), 255, 255, 224), Color.argb((int) (80 + (65 * fSin)), 255, 192, 54), 0}, new float[]{0.0f, 0.45f, 1.0f}, Shader.TileMode.CLAMP));
            canvas.drawCircle(f11, f12, f13, this.paint);
            this.paint.setShader(null);
        } else {
            f = f6;
        }
        canvas.translate(f10, f);
        canvas.scale(f3, f3);
        canvas.translate(3.0f, 3.0f);
        this.paint.setStyle(Paint.Style.FILL);
        Paint paint = this.paint;
        int i9 = this.palette;
        if (i9 != 0) {
            i = i9 != 1 ? -11290910 : -12691829;
        } else {
            i = -875219;
        }
        paint.setColor(i);
        int color = this.paint.getColor();
        canvas.save();
        canvas.translate(0.0f, 2.8f);
        this.paint.setColor(z ? -6593249 : -14664864);
        Path path = face;
        canvas.drawPath(path, this.paint);
        canvas.restore();
        Paint paint2 = this.paint;
        if (z) {
            i3 = -9866;
            i2 = 1;
        } else {
            i2 = 1;
            i3 = this.palette == 1 ? -9333309 : -7085318;
        }
        if (z) {
            i4 = -3177177;
        } else {
            i4 = this.palette == i2 ? -13811345 : -13068860;
        }
        paint2.setShader(new LinearGradient(0.0f, 6.0f, 0.0f, 50.0f, new int[]{i3, color, i4}, new float[]{0.0f, 0.52f, 1.0f}, Shader.TileMode.CLAMP));
        canvas.drawPath(path, this.paint);
        this.paint.setShader(null);
        this.paint.setStyle(Paint.Style.STROKE);
        this.paint.setStrokeJoin(Paint.Join.ROUND);
        this.paint.setStrokeCap(Paint.Cap.ROUND);
        this.paint.setStrokeWidth(z ? 5.0f : 2.5f);
        Paint paint3 = this.paint;
        int i10 = this.palette;
        if (i10 != 0) {
            i5 = i10 != 1 ? -7414534 : -9065259;
        } else {
            i5 = -525;
        }
        paint3.setColor(i5);
        canvas.drawPath(path, this.paint);
        this.paint.setStyle(Paint.Style.FILL);
        this.paint.setColor(-1);
        canvas.drawCircle(26.0f, 30.0f, 5.5f, this.paint);
        canvas.drawCircle(49.0f, 30.0f, 5.5f, this.paint);
        canvas.restore();
        this.textPaint.setColor(z ? -13947858 : -721921);
        String str = this.action + " " + this.percent;
        float fCoerceAtLeast = RangesKt.coerceAtLeast((height - f5) - 2.0f, 1.0f);
        this.textPaint.setTextSize(0.8f * fCoerceAtLeast);
        float fMeasureText = this.textPaint.measureText(str);
        float fCoerceAtLeast2 = RangesKt.coerceAtLeast(width - 8.0f, 1.0f);
        if (fMeasureText > fCoerceAtLeast2) {
            Paint paint4 = this.textPaint;
            paint4.setTextSize(paint4.getTextSize() * (fCoerceAtLeast2 / fMeasureText));
        }
        canvas.drawText(str, width / 2.0f, f5 + (fCoerceAtLeast * 0.5f) + ((-(this.textPaint.ascent() + this.textPaint.descent())) / 2.0f), this.textPaint);
        canvas.restore();
        if (z && isAttachedToWindow() && getWindowVisibility() == 0) {
            postInvalidateDelayed(40L);
        }
    }
}
