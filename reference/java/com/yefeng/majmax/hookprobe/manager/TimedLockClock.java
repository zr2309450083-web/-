package com.yefeng.majmax.hookprobe.manager;

import java.util.Set;
import kotlin.Metadata;
import kotlin.collections.SetsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: TimedLockClock.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\b\b\u0001\u0018\u0000 \u001d2\u00020\u0001:\u0001\u001dB\u0015\u0012\f\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\u0004\b\u0005\u0010\u0006J\u0016\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\bJ\u000e\u0010\u0011\u001a\u00020\u00102\u0006\u0010\u0012\u001a\u00020\u000bJ\u0006\u0010\u0013\u001a\u00020\u0014J\u0006\u0010\u0015\u001a\u00020\u0016J\u0006\u0010\u0017\u001a\u00020\u000bJ\u000e\u0010\u0018\u001a\u00020\u00142\u0006\u0010\u0012\u001a\u00020\u000bJ\u001e\u0010\u0019\u001a\u00020\u00142\u0006\u0010\u0012\u001a\u00020\u000b2\u0006\u0010\u001a\u001a\u00020\u00142\u0006\u0010\u001b\u001a\u00020\u000bJ\u0006\u0010\u001c\u001a\u00020\u0010R\u0014\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000bX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u001e"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;", "", "now", "Lkotlin/Function0;", "", "<init>", "(Lkotlin/jvm/functions/Function0;)V", "hours", "", "minutes", "phase", "", "deadline", "nonce", "message", "setDuration", "", "arm", "id", "cancel", "", "snapshot", "Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;", "activeId", "claimSettlement", "finish", "success", "detail", "stopWithService", "Companion", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class TimedLockClock {
    private long deadline;
    private int hours;
    private String message;
    private int minutes;
    private String nonce;
    private final Function0<Long> now;
    private String phase;
    public static final int $stable = 8;
    private static final Set<String> ACTIVE = SetsKt.setOf(new String[]{"countdown", "waiting", "executing"});

    public TimedLockClock(Function0<Long> function0) {
        Intrinsics.checkNotNullParameter(function0, "now");
        this.now = function0;
        this.hours = 1;
        this.phase = "off";
        this.nonce = "";
        this.message = "";
    }

    public final synchronized void setDuration(int hours, int minutes) {
        try {
            if (hours < 0 || hours >= 100 || minutes < 0 || minutes >= 60) {
                throw new IllegalArgumentException("Failed requirement.".toString());
            }
            if (ACTIVE.contains(this.phase)) {
                throw new IllegalStateException("Disable the timer before changing its duration".toString());
            }
            this.hours = hours;
            this.minutes = minutes;
        } catch (Throwable th) {
            throw th;
        }
    }

    public final synchronized void arm(String id) {
        Intrinsics.checkNotNullParameter(id, "id");
        if (ACTIVE.contains(this.phase)) {
            throw new IllegalStateException("Check failed.".toString());
        }
        if (StringsKt.isBlank(id)) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
        long j = ((((long) this.hours) * 60) + ((long) this.minutes)) * 60000;
        if (j <= 0) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
        this.nonce = id;
        this.deadline = ((Number) this.now.invoke()).longValue() + j;
        this.phase = "countdown";
        this.message = "";
    }

    public final synchronized boolean cancel() {
        if (Intrinsics.areEqual(this.phase, "executing")) {
            return false;
        }
        this.phase = "off";
        this.deadline = 0L;
        this.nonce = "";
        this.message = "";
        return true;
    }

    public final synchronized TimedLockSnapshot snapshot() {
        Set<String> set;
        long jCoerceAtLeast;
        set = ACTIVE;
        jCoerceAtLeast = set.contains(this.phase) ? RangesKt.coerceAtLeast(this.deadline - ((Number) this.now.invoke()).longValue(), 0L) : 0L;
        if (Intrinsics.areEqual(this.phase, "countdown") && jCoerceAtLeast == 0) {
            this.phase = "waiting";
        }
        return new TimedLockSnapshot(this.hours, this.minutes, set.contains(this.phase), this.phase, jCoerceAtLeast, this.message, false, null, 192, null);
    }

    public final synchronized String activeId() {
        return ACTIVE.contains(this.phase) ? this.nonce : "";
    }

    public final synchronized boolean claimSettlement(String id) {
        Intrinsics.checkNotNullParameter(id, "id");
        if (id.length() != 0 && Intrinsics.areEqual(id, this.nonce) && Intrinsics.areEqual(snapshot().getPhase(), "waiting")) {
            this.phase = "executing";
            this.message = "正在释放助手并退出雀魂，随后等待系统自动息屏";
            return true;
        }
        return false;
    }

    public final synchronized boolean finish(String id, boolean success, String detail) {
        Intrinsics.checkNotNullParameter(id, "id");
        Intrinsics.checkNotNullParameter(detail, "detail");
        if (Intrinsics.areEqual(id, this.nonce) && Intrinsics.areEqual(this.phase, "executing")) {
            this.phase = success ? "done" : "error";
            this.nonce = "";
            this.deadline = 0L;
            this.message = detail;
            return true;
        }
        return false;
    }

    public final synchronized void stopWithService() {
        if (Intrinsics.areEqual(this.phase, "countdown") || Intrinsics.areEqual(this.phase, "waiting")) {
            cancel();
        }
    }
}
