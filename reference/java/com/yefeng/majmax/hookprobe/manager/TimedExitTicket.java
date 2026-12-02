package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: TimedExitTicket.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\b\b\u0001\u0018\u0000 \u00132\u00020\u0001:\u0001\u0013B\u0015\u0012\f\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\u0004\b\u0005\u0010\u0006J\u0016\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\b2\u0006\u0010\u000e\u001a\u00020\bJ\u0006\u0010\u000f\u001a\u00020\bJ\u0010\u0010\u0010\u001a\u0004\u0018\u00010\b2\u0006\u0010\u000e\u001a\u00020\bJ\b\u0010\u0011\u001a\u0004\u0018\u00010\bJ\u0006\u0010\u0012\u001a\u00020\fR\u0014\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0014"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/TimedExitTicket;", "", "now", "Lkotlin/Function0;", "", "<init>", "(Lkotlin/jvm/functions/Function0;)V", "runId", "", "ticketId", "expiresAt", "issue", "", "run", "ticket", "peek", "consume", "expiredRun", "clear", "Companion", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class TimedExitTicket {
    public static final long LIFETIME_MS = 30000;
    private long expiresAt;
    private final Function0<Long> now;
    private String runId;
    private String ticketId;
    public static final int $stable = 8;

    public TimedExitTicket(Function0<Long> function0) {
        Intrinsics.checkNotNullParameter(function0, "now");
        this.now = function0;
        this.runId = "";
        this.ticketId = "";
    }

    public final synchronized void issue(String run, String ticket) {
        Intrinsics.checkNotNullParameter(run, "run");
        Intrinsics.checkNotNullParameter(ticket, "ticket");
        if (StringsKt.isBlank(run) || StringsKt.isBlank(ticket)) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
        if (this.ticketId.length() != 0) {
            throw new IllegalStateException("An exit handoff is already pending".toString());
        }
        this.runId = run;
        this.ticketId = ticket;
        this.expiresAt = ((Number) this.now.invoke()).longValue() + LIFETIME_MS;
    }

    public final synchronized String peek() {
        return (this.ticketId.length() <= 0 || ((Number) this.now.invoke()).longValue() >= this.expiresAt) ? "" : this.ticketId;
    }

    public final synchronized String consume(String ticket) {
        Intrinsics.checkNotNullParameter(ticket, "ticket");
        if (ticket.length() != 0 && Intrinsics.areEqual(ticket, peek())) {
            String str = this.runId;
            clear();
            return str;
        }
        return null;
    }

    public final synchronized String expiredRun() {
        if (this.ticketId.length() != 0 && ((Number) this.now.invoke()).longValue() >= this.expiresAt) {
            String str = this.runId;
            clear();
            return str;
        }
        return null;
    }

    public final synchronized void clear() {
        this.runId = "";
        this.ticketId = "";
        this.expiresAt = 0L;
    }
}
