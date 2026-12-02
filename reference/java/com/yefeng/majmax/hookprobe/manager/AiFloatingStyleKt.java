package com.yefeng.majmax.hookprobe.manager;

import android.graphics.Color;
import kotlin.Metadata;
import kotlin.math.MathKt;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: AiFloatingStyle.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\b\n\u0002\b\f\u001a(\u0010\u0002\u001a\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u00012\u0006\u0010\u0006\u001a\u00020\u0001H\u0000\u001a\u0010\u0010\u0007\u001a\u00020\u00012\u0006\u0010\b\u001a\u00020\u0001H\u0000\u001a\u0018\u0010\t\u001a\u00020\u00012\u0006\u0010\n\u001a\u00020\u00012\u0006\u0010\u000b\u001a\u00020\u0001H\u0000\u001a\u0018\u0010\f\u001a\u00020\u00012\u0006\u0010\n\u001a\u00020\u00012\u0006\u0010\u000b\u001a\u00020\u0001H\u0000\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0080T¢\u0006\u0002\n\u0000¨\u0006\r"}, d2 = {"PARKED_ALPHA_PERCENT", "", "floatingTextInk", "opacity", "color", "muted", "faint", "floatingAlphaOfPercent", "percent", "compositeFloatingAlpha", "level", "base", "compositeFloatingAlphaUnchecked", "MajsoulHookProbe_arm64Release"}, k = 2, mv = {2, 0, 0}, xi = 48)
public final class AiFloatingStyleKt {
    public static final int PARKED_ALPHA_PERCENT = 65;

    public static final int floatingTextInk(int i, int i2, int i3, int i4) {
        if (i < 60) {
            return (i2 == i3 || i2 == i4) ? BrandPalette.FLOATING_INK_SOFT : i2;
        }
        return i2;
    }

    /* JADX WARN: Code duplicated, block: B:4:0x0004 A[PHI: r0
  0x0004: PHI (r0v5 int) = (r0v0 int), (r0v1 int) binds: [B:3:0x0002, B:6:0x0008] A[DONT_GENERATE, DONT_INLINE]] */
    public static final int floatingAlphaOfPercent(int i) {
        int i2 = 25;
        if (i < 25) {
            i = i2;
        } else {
            i2 = 100;
            if (i > 100) {
                i = i2;
            }
        }
        int iRoundToInt = MathKt.roundToInt((i * 255.0f) / 100.0f);
        if (iRoundToInt < 0) {
            return 0;
        }
        if (iRoundToInt > 255) {
            return 255;
        }
        return iRoundToInt;
    }

    public static final int compositeFloatingAlpha(int i, int i2) {
        return compositeFloatingAlphaUnchecked(RangesKt.coerceIn(i, 0, 255), i2);
    }

    public static final int compositeFloatingAlphaUnchecked(int i, int i2) {
        return Color.argb(i, Color.red(i2), Color.green(i2), Color.blue(i2));
    }
}
