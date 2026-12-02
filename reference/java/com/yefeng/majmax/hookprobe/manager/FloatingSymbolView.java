package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.view.View;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: FloatingSymbolView.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0001\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005¢\u0006\u0004\b\u0007\u0010\bJ\u0010\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010H\u0014R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\fX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0011"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/FloatingSymbolView;", "Landroid/view/View;", "context", "Landroid/content/Context;", "kind", "", "color", "<init>", "(Landroid/content/Context;II)V", "paint", "Landroid/graphics/Paint;", "path", "Landroid/graphics/Path;", "onDraw", "", "canvas", "Landroid/graphics/Canvas;", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class FloatingSymbolView extends View {
    public static final int $stable = 8;
    private final int color;
    private final int kind;
    private final Paint paint;
    private final Path path;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FloatingSymbolView(Context context, int i, int i2) {
        super(context);
        Intrinsics.checkNotNullParameter(context, "context");
        this.kind = i;
        this.color = i2;
        Paint paint = new Paint(1);
        paint.setColor(i2);
        this.paint = paint;
        this.path = new Path();
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        Intrinsics.checkNotNullParameter(canvas, "canvas");
        super.onDraw(canvas);
        float width = getWidth() / 2.0f;
        float height = getHeight() / 2.0f;
        float fMin = Math.min(getWidth(), getHeight()) * 0.23f;
        this.path.reset();
        int i = this.kind;
        if (i == 1) {
            float f = 0.2f * fMin;
            this.path.moveTo(width + f, height - fMin);
            float f2 = 0.7f * fMin;
            float f3 = 0.15f * fMin;
            float f4 = height + f3;
            this.path.lineTo(width - f2, f4);
            this.path.lineTo(width, f4);
            this.path.lineTo(width - f, fMin + height);
            float f5 = height - f3;
            this.path.lineTo(f2 + width, f5);
            this.path.lineTo(width, f5);
        } else if (i == 2) {
            float f6 = width - (0.5f * fMin);
            this.path.moveTo(f6, height - fMin);
            this.path.lineTo(width + (0.8f * fMin), height);
            this.path.lineTo(f6, height + fMin);
        } else {
            this.path.moveTo(width, height - fMin);
            float f7 = 0.28f * fMin;
            float f8 = width + f7;
            float f9 = height - f7;
            this.path.lineTo(f8, f9);
            this.path.lineTo(width + fMin, height);
            float f10 = height + f7;
            this.path.lineTo(f8, f10);
            this.path.lineTo(width, height + fMin);
            float f11 = width - f7;
            this.path.lineTo(f11, f10);
            this.path.lineTo(width - fMin, height);
            this.path.lineTo(f11, f9);
        }
        this.path.close();
        canvas.drawPath(this.path, this.paint);
    }
}
