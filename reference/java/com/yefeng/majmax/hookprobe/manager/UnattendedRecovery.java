package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: UnattendedRecovery.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0001\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u001e\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u000b2\u0006\u0010\u000e\u001a\u00020\u0005R\u0012\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0004\n\u0002\u0010\u0006R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u000f"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/UnattendedRecovery;", "", "<init>", "()V", "disconnectedAt", "", "Ljava/lang/Long;", "nextAttempt", "failures", "", "shouldLaunch", "", "enabled", "connected", "now", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class UnattendedRecovery {
    public static final int $stable = 8;
    private Long disconnectedAt;
    private int failures;
    private long nextAttempt;

    public final boolean shouldLaunch(boolean enabled, boolean connected, long now) {
        long jLongValue;
        if (!enabled || connected) {
            this.disconnectedAt = null;
            this.nextAttempt = 0L;
            this.failures = 0;
            return false;
        }
        Long l = this.disconnectedAt;
        if (l != null) {
            jLongValue = l.longValue();
        } else {
            this.disconnectedAt = Long.valueOf(now);
            jLongValue = now;
        }
        if (now - jLongValue < 10000 || now < this.nextAttempt) {
            return false;
        }
        this.nextAttempt = now + (TimedExitTicket.LIFETIME_MS << RangesKt.coerceAtMost(this.failures, 2));
        this.failures++;
        return true;
    }
}
