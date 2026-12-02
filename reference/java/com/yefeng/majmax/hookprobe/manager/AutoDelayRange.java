package com.yefeng.majmax.hookprobe.manager;

import java.util.Arrays;
import java.util.Locale;
import java.util.concurrent.ThreadLocalRandom;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: AutoDelaySettings.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\n\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\b\b\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0081\b\u0018\u00002\u00020\u0001B\u001b\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0003¢\u0006\u0004\b\u0005\u0010\u0006J\u000e\u0010\n\u001a\u00020\u00002\u0006\u0010\u000b\u001a\u00020\u0003J\u000e\u0010\f\u001a\u00020\u00002\u0006\u0010\u000b\u001a\u00020\u0003J\u0006\u0010\r\u001a\u00020\u000eJ\u000e\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0003J\t\u0010\u0015\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0016\u001a\u00020\u0003HÆ\u0003J\u001d\u0010\u0017\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0018\u001a\u00020\u00192\b\u0010\u001a\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001b\u001a\u00020\u0003HÖ\u0001J\t\u0010\u001c\u001a\u00020\u0010HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\bR\u0011\u0010\u0012\u001a\u00020\u00108F¢\u0006\u0006\u001a\u0004\b\u0013\u0010\u0014¨\u0006\u001d"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;", "", "minTenths", "", "maxTenths", "<init>", "(II)V", "getMinTenths", "()I", "getMaxTenths", "withMinimum", "value", "withMaximum", "randomDelayMs", "", "seconds", "", "tenths", "label", "getLabel", "()Ljava/lang/String;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final /* data */ class AutoDelayRange {
    public static final int $stable = 0;
    private final int maxTenths;
    private final int minTenths;

    /* JADX WARN: Illegal instructions before constructor call */
    public AutoDelayRange() {
        int i = 0;
        this(i, i, 3, null);
    }

    public static /* synthetic */ AutoDelayRange copy$default(AutoDelayRange autoDelayRange, int i, int i2, int i3, Object obj) {
        if ((i3 & 1) != 0) {
            i = autoDelayRange.minTenths;
        }
        if ((i3 & 2) != 0) {
            i2 = autoDelayRange.maxTenths;
        }
        return autoDelayRange.copy(i, i2);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final int getMinTenths() {
        return this.minTenths;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final int getMaxTenths() {
        return this.maxTenths;
    }

    public final AutoDelayRange copy(int minTenths, int maxTenths) {
        return new AutoDelayRange(minTenths, maxTenths);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof AutoDelayRange)) {
            return false;
        }
        AutoDelayRange autoDelayRange = (AutoDelayRange) other;
        return this.minTenths == autoDelayRange.minTenths && this.maxTenths == autoDelayRange.maxTenths;
    }

    public int hashCode() {
        return (Integer.hashCode(this.minTenths) * 31) + Integer.hashCode(this.maxTenths);
    }

    public String toString() {
        return "AutoDelayRange(minTenths=" + this.minTenths + ", maxTenths=" + this.maxTenths + ")";
    }

    public AutoDelayRange(int i, int i2) {
        this.minTenths = i;
        this.maxTenths = i2;
        if (i < 0 || i >= 51 || i > i2 || i2 >= 51) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
    }

    public /* synthetic */ AutoDelayRange(int i, int i2, int i3, DefaultConstructorMarker defaultConstructorMarker) {
        this((i3 & 1) != 0 ? 20 : i, (i3 & 2) != 0 ? 50 : i2);
    }

    public final int getMaxTenths() {
        return this.maxTenths;
    }

    public final int getMinTenths() {
        return this.minTenths;
    }

    public final AutoDelayRange withMinimum(int value) {
        int iCoerceIn = RangesKt.coerceIn(value, 0, 50);
        return copy(iCoerceIn, Math.max(iCoerceIn, this.maxTenths));
    }

    public final AutoDelayRange withMaximum(int value) {
        int iCoerceIn = RangesKt.coerceIn(value, 0, 50);
        return copy(Math.min(iCoerceIn, this.minTenths), iCoerceIn);
    }

    public final long randomDelayMs() {
        int i = this.minTenths;
        return i == this.maxTenths ? ((long) i) * 100 : ThreadLocalRandom.current().nextLong(((long) this.minTenths) * 100, (((long) this.maxTenths) * 100) + 1);
    }

    public final String seconds(int tenths) {
        StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
        String str = String.format(Locale.ROOT, "%.1f", Arrays.copyOf(new Object[]{Double.valueOf(((double) tenths) / 10.0d)}, 1));
        Intrinsics.checkNotNullExpressionValue(str, "format(...)");
        return str;
    }

    public final String getLabel() {
        int i = this.minTenths;
        if (i == this.maxTenths) {
            return seconds(i) + " 秒（固定）";
        }
        return seconds(i) + "–" + seconds(this.maxTenths) + " 秒（随机）";
    }
}
