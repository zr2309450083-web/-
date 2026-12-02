package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: TimedLockClock.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\b\u001f\b\u0081\b\u0018\u00002\u00020\u0001BW\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0006\u0012\b\b\u0002\u0010\u0007\u001a\u00020\b\u0012\b\b\u0002\u0010\t\u001a\u00020\n\u0012\b\b\u0002\u0010\u000b\u001a\u00020\b\u0012\b\b\u0002\u0010\f\u001a\u00020\u0006\u0012\b\b\u0002\u0010\r\u001a\u00020\b¢\u0006\u0004\b\u000e\u0010\u000fJ\t\u0010\u001c\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001d\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001e\u001a\u00020\u0006HÆ\u0003J\t\u0010\u001f\u001a\u00020\bHÆ\u0003J\t\u0010 \u001a\u00020\nHÆ\u0003J\t\u0010!\u001a\u00020\bHÆ\u0003J\t\u0010\"\u001a\u00020\u0006HÆ\u0003J\t\u0010#\u001a\u00020\bHÆ\u0003JY\u0010$\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\b\b\u0002\u0010\u0007\u001a\u00020\b2\b\b\u0002\u0010\t\u001a\u00020\n2\b\b\u0002\u0010\u000b\u001a\u00020\b2\b\b\u0002\u0010\f\u001a\u00020\u00062\b\b\u0002\u0010\r\u001a\u00020\bHÆ\u0001J\u0013\u0010%\u001a\u00020\u00062\b\u0010&\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010'\u001a\u00020\u0003HÖ\u0001J\t\u0010(\u001a\u00020\bHÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0011R\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0016R\u0011\u0010\t\u001a\u00020\n¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0018R\u0011\u0010\u000b\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0016R\u0011\u0010\f\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0014R\u0011\u0010\r\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u0016¨\u0006)"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;", "", "hours", "", "minutes", "enabled", "", "phase", "", "remainingMs", "", "message", "available", "access", "<init>", "(IIZLjava/lang/String;JLjava/lang/String;ZLjava/lang/String;)V", "getHours", "()I", "getMinutes", "getEnabled", "()Z", "getPhase", "()Ljava/lang/String;", "getRemainingMs", "()J", "getMessage", "getAvailable", "getAccess", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "copy", "equals", "other", "hashCode", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final /* data */ class TimedLockSnapshot {
    public static final int $stable = 0;
    private final String access;
    private final boolean available;
    private final boolean enabled;
    private final int hours;
    private final String message;
    private final int minutes;
    private final String phase;
    private final long remainingMs;

    public TimedLockSnapshot() {
        this(0, 0, false, null, 0L, null, false, null, 255, null);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final int getHours() {
        return this.hours;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final int getMinutes() {
        return this.minutes;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final boolean getEnabled() {
        return this.enabled;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getPhase() {
        return this.phase;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final long getRemainingMs() {
        return this.remainingMs;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getMessage() {
        return this.message;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final boolean getAvailable() {
        return this.available;
    }

    /* JADX INFO: renamed from: component8, reason: from getter */
    public final String getAccess() {
        return this.access;
    }

    public final TimedLockSnapshot copy(int hours, int minutes, boolean enabled, String phase, long remainingMs, String message, boolean available, String access) {
        Intrinsics.checkNotNullParameter(phase, "phase");
        Intrinsics.checkNotNullParameter(message, "message");
        Intrinsics.checkNotNullParameter(access, "access");
        return new TimedLockSnapshot(hours, minutes, enabled, phase, remainingMs, message, available, access);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof TimedLockSnapshot)) {
            return false;
        }
        TimedLockSnapshot timedLockSnapshot = (TimedLockSnapshot) other;
        return this.hours == timedLockSnapshot.hours && this.minutes == timedLockSnapshot.minutes && this.enabled == timedLockSnapshot.enabled && Intrinsics.areEqual(this.phase, timedLockSnapshot.phase) && this.remainingMs == timedLockSnapshot.remainingMs && Intrinsics.areEqual(this.message, timedLockSnapshot.message) && this.available == timedLockSnapshot.available && Intrinsics.areEqual(this.access, timedLockSnapshot.access);
    }

    public int hashCode() {
        return (((((((((((((Integer.hashCode(this.hours) * 31) + Integer.hashCode(this.minutes)) * 31) + Boolean.hashCode(this.enabled)) * 31) + this.phase.hashCode()) * 31) + Long.hashCode(this.remainingMs)) * 31) + this.message.hashCode()) * 31) + Boolean.hashCode(this.available)) * 31) + this.access.hashCode();
    }

    public String toString() {
        return "TimedLockSnapshot(hours=" + this.hours + ", minutes=" + this.minutes + ", enabled=" + this.enabled + ", phase=" + this.phase + ", remainingMs=" + this.remainingMs + ", message=" + this.message + ", available=" + this.available + ", access=" + this.access + ")";
    }

    public TimedLockSnapshot(int i, int i2, boolean z, String str, long j, String str2, boolean z2, String str3) {
        Intrinsics.checkNotNullParameter(str, "phase");
        Intrinsics.checkNotNullParameter(str2, "message");
        Intrinsics.checkNotNullParameter(str3, "access");
        this.hours = i;
        this.minutes = i2;
        this.enabled = z;
        this.phase = str;
        this.remainingMs = j;
        this.message = str2;
        this.available = z2;
        this.access = str3;
    }

    public final int getHours() {
        return this.hours;
    }

    public final int getMinutes() {
        return this.minutes;
    }

    public final boolean getEnabled() {
        return this.enabled;
    }

    public /* synthetic */ TimedLockSnapshot(int i, int i2, boolean z, String str, long j, String str2, boolean z2, String str3, int i3, DefaultConstructorMarker defaultConstructorMarker) {
        this((i3 & 1) != 0 ? 1 : i, (i3 & 2) != 0 ? 0 : i2, (i3 & 4) != 0 ? false : z, (i3 & 8) != 0 ? "off" : str, (i3 & 16) != 0 ? 0L : j, (i3 & 32) != 0 ? "" : str2, (i3 & 64) == 0 ? z2 : false, (i3 & 128) == 0 ? str3 : "");
    }

    public final String getPhase() {
        return this.phase;
    }

    public final long getRemainingMs() {
        return this.remainingMs;
    }

    public final String getMessage() {
        return this.message;
    }

    public final boolean getAvailable() {
        return this.available;
    }

    public final String getAccess() {
        return this.access;
    }
}
