package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewParent;
import androidx.core.app.NotificationCompat;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.math.MathKt;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: RangeTrackView.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000V\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\u0007\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0007\u0018\u00002\u00020\u0001:\u00013BC\b\u0007\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0005\u0012\u0006\u0010\b\u001a\u00020\u0005\u0012\u0006\u0010\t\u001a\u00020\u0005\u0012\b\b\u0002\u0010\n\u001a\u00020\u0005¢\u0006\u0004\b\u000b\u0010\fJ\u0010\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u000eJ\u0016\u0010\u001e\u001a\u00020\u00102\u0006\u0010\u001f\u001a\u00020\u00052\u0006\u0010 \u001a\u00020\u0005J\u0010\u0010!\u001a\u00020\u00102\u0006\u0010\"\u001a\u00020#H\u0014J\u0010\u0010$\u001a\u00020%2\u0006\u0010&\u001a\u00020'H\u0016J\b\u0010(\u001a\u00020%H\u0016J(\u0010)\u001a\u00020\u00102\u0006\u0010*\u001a\u00020\u00132\u0006\u0010+\u001a\u00020\u00132\u0006\u0010,\u001a\u00020\u00132\u0006\u0010-\u001a\u00020%H\u0002J \u0010.\u001a\u00020\u00132\u0006\u0010/\u001a\u00020\u00052\u0006\u0010+\u001a\u00020\u00132\u0006\u0010,\u001a\u00020\u0013H\u0002J\u0019\u00100\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000501H\u0000¢\u0006\u0002\b2R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u001b\u001a\u00020\u00138BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u001c\u0010\u001d¨\u00064"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/RangeTrackView;", "Landroid/view/View;", "context", "Landroid/content/Context;", "minValue", "", "maxValue", "initialLow", "initialHigh", "tint", "trackTint", "<init>", "(Landroid/content/Context;IIIIII)V", "onChanged", "Lcom/yefeng/majmax/hookprobe/manager/RangeTrackView$OnRangeChanged;", "setOnRangeChangedListener", "", "listener", "density", "", "paint", "Landroid/graphics/Paint;", "track", "Landroid/graphics/RectF;", "low", "high", "activeThumb", "inset", "getInset", "()F", "setValues", "first", "second", "onDraw", "canvas", "Landroid/graphics/Canvas;", "onTouchEvent", "", NotificationCompat.CATEGORY_EVENT, "Landroid/view/MotionEvent;", "performClick", "updateFromTouch", "x", "start", "end", "finished", "valueX", "value", "valuesForTest", "Lkotlin/Pair;", "valuesForTest$MajsoulHookProbe_arm64Release", "OnRangeChanged", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class RangeTrackView extends View {
    public static final int $stable = 8;
    private int activeThumb;
    private final float density;
    private int high;
    private int low;
    private final int maxValue;
    private final int minValue;
    private OnRangeChanged onChanged;
    private final Paint paint;
    private final int tint;
    private final RectF track;
    private final int trackTint;

    /* JADX INFO: compiled from: RangeTrackView.kt */
    @Metadata(d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\bæ\u0080\u0001\u0018\u00002\u00020\u0001J \u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\bH&¨\u0006\t"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/RangeTrackView$OnRangeChanged;", "", "onChanged", "", "low", "", "high", "finished", "", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public interface OnRangeChanged {
        void onChanged(int low, int high, boolean finished);
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public RangeTrackView(Context context, int i, int i2, int i3, int i4, int i5) {
        this(context, i, i2, i3, i4, i5, 0, 64, null);
        Intrinsics.checkNotNullParameter(context, "context");
    }

    public /* synthetic */ RangeTrackView(Context context, int i, int i2, int i3, int i4, int i5, int i6, int i7, DefaultConstructorMarker defaultConstructorMarker) {
        this(context, i, i2, i3, i4, i5, (i7 & 64) != 0 ? -11910316 : i6);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RangeTrackView(Context context, int i, int i2, int i3, int i4, int i5, int i6) {
        super(context);
        Intrinsics.checkNotNullParameter(context, "context");
        this.minValue = i;
        this.maxValue = i2;
        this.tint = i5;
        this.trackTint = i6;
        float f = getResources().getDisplayMetrics().density;
        this.density = f;
        this.paint = new Paint(1);
        this.track = new RectF();
        int iCoerceIn = RangesKt.coerceIn(i3, i, i2);
        this.low = iCoerceIn;
        this.high = RangesKt.coerceIn(i4, iCoerceIn, i2);
        setMinimumHeight(MathKt.roundToInt(f * 56.0f));
        setFocusable(true);
        setContentDescription("Range selection");
    }

    public final void setOnRangeChangedListener(OnRangeChanged listener) {
        this.onChanged = listener;
    }

    private final float getInset() {
        return this.density * 16.0f;
    }

    public final void setValues(int first, int second) {
        int iCoerceIn = RangesKt.coerceIn(first, this.minValue, this.maxValue);
        this.low = iCoerceIn;
        this.high = RangesKt.coerceIn(second, iCoerceIn, this.maxValue);
        invalidate();
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        Intrinsics.checkNotNullParameter(canvas, "canvas");
        super.onDraw(canvas);
        float height = getHeight() / 2.0f;
        float inset = getInset();
        float fCoerceAtLeast = RangesKt.coerceAtLeast(getWidth() - getInset(), 1.0f + inset);
        float fValueX = valueX(this.low, inset, fCoerceAtLeast);
        float fValueX2 = valueX(this.high, inset, fCoerceAtLeast);
        float f = this.density * 4.0f;
        float f2 = f / 2;
        float f3 = height - f2;
        float f4 = f2 + height;
        this.track.set(inset, f3, fCoerceAtLeast, f4);
        this.paint.setColor(this.trackTint);
        canvas.drawRoundRect(this.track, f, f, this.paint);
        this.track.set(fValueX, f3, fValueX2, f4);
        this.paint.setColor(this.tint);
        canvas.drawRoundRect(this.track, f, f, this.paint);
        float f5 = this.density * 7.0f;
        canvas.drawCircle(fValueX, height, f5, this.paint);
        canvas.drawCircle(fValueX2, height, f5, this.paint);
        this.paint.setColor(-3890);
        canvas.drawCircle(fValueX, height, this.density * 3.0f, this.paint);
        canvas.drawCircle(fValueX2, height, this.density * 3.0f, this.paint);
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent event) {
        Intrinsics.checkNotNullParameter(event, NotificationCompat.CATEGORY_EVENT);
        float inset = getInset();
        float fCoerceAtLeast = RangesKt.coerceAtLeast(getWidth() - getInset(), 1.0f + inset);
        float fValueX = valueX(this.low, inset, fCoerceAtLeast);
        float fValueX2 = valueX(this.high, inset, fCoerceAtLeast);
        int actionMasked = event.getActionMasked();
        if (actionMasked == 0) {
            this.activeThumb = Math.abs(event.getX() - fValueX) <= Math.abs(event.getX() - fValueX2) ? 0 : 1;
            ViewParent parent = getParent();
            if (parent != null) {
                parent.requestDisallowInterceptTouchEvent(true);
            }
            updateFromTouch(event.getX(), inset, fCoerceAtLeast, false);
            return true;
        }
        if (actionMasked != 1) {
            if (actionMasked == 2) {
                updateFromTouch(event.getX(), inset, fCoerceAtLeast, false);
                return true;
            }
            if (actionMasked != 3) {
                return true;
            }
        }
        updateFromTouch(event.getX(), inset, fCoerceAtLeast, true);
        ViewParent parent2 = getParent();
        if (parent2 != null) {
            parent2.requestDisallowInterceptTouchEvent(false);
        }
        performClick();
        return true;
    }

    @Override // android.view.View
    public boolean performClick() {
        super.performClick();
        return true;
    }

    private final void updateFromTouch(float x, float start, float end, boolean finished) {
        float fCoerceIn = RangesKt.coerceIn((x - start) / (end - start), 0.0f, 1.0f);
        int i = this.minValue;
        int iRoundToInt = MathKt.roundToInt(i + (fCoerceIn * (this.maxValue - i)));
        if (this.activeThumb == 0) {
            this.low = RangesKt.coerceAtMost(iRoundToInt, this.high);
        } else {
            this.high = RangesKt.coerceAtLeast(iRoundToInt, this.low);
        }
        invalidate();
        OnRangeChanged onRangeChanged = this.onChanged;
        if (onRangeChanged != null) {
            onRangeChanged.onChanged(this.low, this.high, finished);
        }
    }

    private final float valueX(int value, float start, float end) {
        int i = this.minValue;
        return start + (((value - i) / RangesKt.coerceAtLeast(this.maxValue - i, 1)) * (end - start));
    }

    public final Pair<Integer, Integer> valuesForTest$MajsoulHookProbe_arm64Release() {
        return TuplesKt.to(Integer.valueOf(this.low), Integer.valueOf(this.high));
    }
}
