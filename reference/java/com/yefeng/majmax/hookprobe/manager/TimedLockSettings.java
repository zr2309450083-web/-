package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Bundle;
import java.util.UUID;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import org.json.JSONObject;

/* JADX INFO: compiled from: TimedLockSettings.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000T\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0012\n\u0002\u0018\u0002\n\u0002\b\u0003\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0011\u001a\u00020\f2\u0006\u0010\u0012\u001a\u00020\u0013H\u0002J\u000e\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0012\u001a\u00020\u0013J&\u0010\u0016\u001a\u00020\u00152\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0017\u001a\u00020\u000e2\u0006\u0010\u0018\u001a\u00020\u000e2\u0006\u0010\u0019\u001a\u00020\u0010J\u0016\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u001c\u001a\u00020\u001bJ\u000e\u0010\u001d\u001a\u00020\u00102\u0006\u0010\u0012\u001a\u00020\u0013J&\u0010\u001e\u001a\u00020\u00102\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u001f\u001a\u00020\u00052\u0006\u0010 \u001a\u00020\u00052\u0006\u0010!\u001a\u00020\u000eJ&\u0010\"\u001a\u00020\f2\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u001f\u001a\u00020\u00052\u0006\u0010#\u001a\u00020\u00102\u0006\u0010$\u001a\u00020\u0005J$\u0010%\u001a\u00020\u00102\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u001f\u001a\u00020\u00052\f\u0010&\u001a\b\u0012\u0004\u0012\u00020\f0\u000bJ\u0016\u0010'\u001a\u00020\u00052\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010!\u001a\u00020\u000eJ\u001e\u0010(\u001a\u00020\u00102\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010)\u001a\u00020\u00052\u0006\u0010!\u001a\u00020\u000eJ\u000e\u0010*\u001a\u00020\f2\u0006\u0010\u0012\u001a\u00020\u0013J\u0006\u0010+\u001a\u00020\fJ\u0006\u0010,\u001a\u00020\u0010J \u0010-\u001a\u00020.2\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010/\u001a\u00020.2\b\b\u0002\u00100\u001a\u00020\u0015R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\n\u001a\n\u0012\u0004\u0012\u00020\f\u0018\u00010\u000bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u000e¢\u0006\u0002\n\u0000¨\u00061"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;", "", "<init>", "()V", "PREFS", "", "clock", "Lcom/yefeng/majmax/hookprobe/manager/TimedLockClock;", "exitTicket", "Lcom/yefeng/majmax/hookprobe/manager/TimedExitTicket;", "exitCompleted", "Lkotlin/Function0;", "", "exitOwnerPid", "", "loaded", "", "load", "context", "Landroid/content/Context;", "snapshot", "Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;", "configure", "hours", "minutes", "enabled", "heartbeat", "Lorg/json/JSONObject;", "command", "blocksRematch", "claimExit", "id", "reason", "callerPid", "complete", "success", "message", "prepareExit", "onComplete", "pendingExitId", "acceptExit", "ticket", "expireExitTicket", "serviceStopped", "isExecuting", "putBundle", "Landroid/os/Bundle;", "bundle", "value", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class TimedLockSettings {
    private static final String PREFS = "timed-lock";
    private static Function0<Unit> exitCompleted;
    private static int exitOwnerPid;
    private static boolean loaded;
    public static final TimedLockSettings INSTANCE = new TimedLockSettings();
    private static final TimedLockClock clock = new TimedLockClock(TimedLockSettings$clock$1.INSTANCE);
    private static final TimedExitTicket exitTicket = new TimedExitTicket(TimedLockSettings$exitTicket$1.INSTANCE);
    public static final int $stable = 8;

    private TimedLockSettings() {
    }

    private final void load(Context context) {
        if (loaded) {
            return;
        }
        SharedPreferences sharedPreferences = context.getSharedPreferences(PREFS, 0);
        clock.setDuration(RangesKt.coerceIn(sharedPreferences.getInt("hours", 1), 0, 99), RangesKt.coerceIn(sharedPreferences.getInt("minutes", 0), 0, 59));
        loaded = true;
    }

    public final synchronized TimedLockSnapshot snapshot(Context context) {
        TimedLockSnapshot timedLockSnapshotSnapshot;
        Intrinsics.checkNotNullParameter(context, "context");
        load(context);
        expireExitTicket(context);
        timedLockSnapshotSnapshot = clock.snapshot();
        return timedLockSnapshotSnapshot.copy((223 & 1) != 0 ? timedLockSnapshotSnapshot.hours : 0, (223 & 2) != 0 ? timedLockSnapshotSnapshot.minutes : 0, (223 & 4) != 0 ? timedLockSnapshotSnapshot.enabled : false, (223 & 8) != 0 ? timedLockSnapshotSnapshot.phase : null, (223 & 16) != 0 ? timedLockSnapshotSnapshot.remainingMs : 0L, (223 & 32) != 0 ? timedLockSnapshotSnapshot.message : null, (223 & 64) != 0 ? timedLockSnapshotSnapshot.available : true, (223 & 128) != 0 ? timedLockSnapshotSnapshot.access : "无需额外权限 · 退出后等待系统自动息屏");
    }

    public final synchronized TimedLockSnapshot configure(Context context, int hours, int minutes, boolean enabled) {
        Intrinsics.checkNotNullParameter(context, "context");
        load(context);
        TimedLockClock timedLockClock = clock;
        TimedLockSnapshot timedLockSnapshotSnapshot = timedLockClock.snapshot();
        if (hours < 0 || hours >= 100 || minutes < 0 || minutes >= 60) {
            return configure$rejected(context, "时间范围：0–99 小时、0–59 分钟");
        }
        if (Intrinsics.areEqual(timedLockSnapshotSnapshot.getPhase(), "executing")) {
            return configure$rejected(context, "退出操作已开始");
        }
        if (timedLockSnapshotSnapshot.getEnabled() && enabled) {
            if (hours == timedLockSnapshotSnapshot.getHours() && minutes == timedLockSnapshotSnapshot.getMinutes()) {
                return snapshot(context);
            }
            return configure$rejected(context, "请先关闭定时，再修改时间");
        }
        if (enabled) {
            if (hours == 0 && minutes == 0) {
                return configure$rejected(context, "请设置大于 0 分钟的时间");
            }
            if (!AiOverlayService.INSTANCE.timedLockCanArm$MajsoulHookProbe_arm64Release()) {
                return configure$rejected(context, "请先开启实时助手，模型自检中不可启用");
            }
        }
        timedLockClock.cancel();
        timedLockClock.setDuration(hours, minutes);
        if (!context.getSharedPreferences(PREFS, 0).edit().putInt("hours", hours).putInt("minutes", minutes).commit()) {
            return configure$rejected(context, "定时时间保存失败");
        }
        if (enabled) {
            String string = UUID.randomUUID().toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            timedLockClock.arm(string);
        }
        return snapshot(context);
    }

    private static final TimedLockSnapshot configure$rejected(Context context, String str) {
        TimedLockSnapshot timedLockSnapshotSnapshot = INSTANCE.snapshot(context);
        return timedLockSnapshotSnapshot.copy((223 & 1) != 0 ? timedLockSnapshotSnapshot.hours : 0, (223 & 2) != 0 ? timedLockSnapshotSnapshot.minutes : 0, (223 & 4) != 0 ? timedLockSnapshotSnapshot.enabled : false, (223 & 8) != 0 ? timedLockSnapshotSnapshot.phase : null, (223 & 16) != 0 ? timedLockSnapshotSnapshot.remainingMs : 0L, (223 & 32) != 0 ? timedLockSnapshotSnapshot.message : str, (223 & 64) != 0 ? timedLockSnapshotSnapshot.available : false, (223 & 128) != 0 ? timedLockSnapshotSnapshot.access : null);
    }

    public final synchronized JSONObject heartbeat(Context context, JSONObject command) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(command, "command");
        load(context);
        TimedLockClock timedLockClock = clock;
        TimedLockSnapshot timedLockSnapshotSnapshot = timedLockClock.snapshot();
        command.put("timedLockId", timedLockClock.activeId()).put("timedLockRemainingMs", timedLockSnapshotSnapshot.getRemainingMs()).put("timedLockDue", Intrinsics.areEqual(timedLockSnapshotSnapshot.getPhase(), "waiting") || Intrinsics.areEqual(timedLockSnapshotSnapshot.getPhase(), "executing"));
        if (Intrinsics.areEqual(timedLockSnapshotSnapshot.getPhase(), "waiting") || Intrinsics.areEqual(timedLockSnapshotSnapshot.getPhase(), "executing")) {
            command.put("autoRematch", false);
        }
        return command;
    }

    public final synchronized boolean blocksRematch(Context context) {
        String phase;
        Intrinsics.checkNotNullParameter(context, "context");
        load(context);
        phase = clock.snapshot().getPhase();
        return Intrinsics.areEqual(phase, "waiting") || Intrinsics.areEqual(phase, "executing");
    }

    public final synchronized boolean claimExit(Context context, String id, String reason, int callerPid) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(id, "id");
        Intrinsics.checkNotNullParameter(reason, "reason");
        load(context);
        if (!Intrinsics.areEqual(reason, "final_result_visible") && !Intrinsics.areEqual(reason, "not_in_match")) {
            return false;
        }
        if (callerPid > 0 && clock.claimSettlement(id)) {
            exitOwnerPid = callerPid;
            return true;
        }
        return false;
    }

    public final synchronized void complete(Context context, String id, boolean success, String message) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(id, "id");
        Intrinsics.checkNotNullParameter(message, "message");
        load(context);
        if (clock.finish(id, success, message)) {
            exitTicket.clear();
            exitOwnerPid = 0;
            Function0<Unit> function0 = exitCompleted;
            exitCompleted = null;
            if (function0 != null) {
                function0.invoke();
            }
        }
    }

    public final synchronized boolean prepareExit(Context context, String id, Function0<Unit> onComplete) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(id, "id");
        Intrinsics.checkNotNullParameter(onComplete, "onComplete");
        load(context);
        TimedLockClock timedLockClock = clock;
        if (Intrinsics.areEqual(timedLockClock.snapshot().getPhase(), "executing") && Intrinsics.areEqual(timedLockClock.activeId(), id)) {
            TimedExitTicket timedExitTicket = exitTicket;
            String string = UUID.randomUUID().toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            timedExitTicket.issue(id, string);
            exitCompleted = onComplete;
            return true;
        }
        return false;
    }

    public final synchronized String pendingExitId(Context context, int callerPid) {
        Intrinsics.checkNotNullParameter(context, "context");
        load(context);
        expireExitTicket(context);
        return callerPid == exitOwnerPid ? exitTicket.peek() : "";
    }

    public final synchronized boolean acceptExit(Context context, String ticket, int callerPid) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(ticket, "ticket");
        load(context);
        expireExitTicket(context);
        if (callerPid == exitOwnerPid) {
            TimedLockClock timedLockClock = clock;
            if (Intrinsics.areEqual(timedLockClock.snapshot().getPhase(), "executing")) {
                String strConsume = exitTicket.consume(ticket);
                if (strConsume == null) {
                    return false;
                }
                exitOwnerPid = 0;
                timedLockClock.finish(strConsume, true, "已通知雀魂自行退出，等待系统自动息屏");
                Function0<Unit> function0 = exitCompleted;
                exitCompleted = null;
                if (function0 != null) {
                    function0.invoke();
                }
                return true;
            }
        }
        return false;
    }

    public final synchronized void expireExitTicket(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        load(context);
        String strExpiredRun = exitTicket.expiredRun();
        if (strExpiredRun == null) {
            return;
        }
        exitOwnerPid = 0;
        clock.finish(strExpiredRun, false, "助手已释放，雀魂未确认退出，请手动退出游戏");
        Function0<Unit> function0 = exitCompleted;
        exitCompleted = null;
        if (function0 != null) {
            function0.invoke();
        }
    }

    public final synchronized void serviceStopped() {
        clock.stopWithService();
    }

    public final synchronized boolean isExecuting() {
        return Intrinsics.areEqual(clock.snapshot().getPhase(), "executing");
    }

    public static /* synthetic */ Bundle putBundle$default(TimedLockSettings timedLockSettings, Context context, Bundle bundle, TimedLockSnapshot timedLockSnapshot, int i, Object obj) {
        if ((i & 4) != 0) {
            timedLockSnapshot = timedLockSettings.snapshot(context);
        }
        return timedLockSettings.putBundle(context, bundle, timedLockSnapshot);
    }

    public final Bundle putBundle(Context context, Bundle bundle, TimedLockSnapshot value) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(bundle, "bundle");
        Intrinsics.checkNotNullParameter(value, "value");
        bundle.putInt("timedLockHours", value.getHours());
        bundle.putInt("timedLockMinutes", value.getMinutes());
        bundle.putBoolean("timedLockEnabled", value.getEnabled());
        bundle.putString("timedLockPhase", value.getPhase());
        bundle.putLong("timedLockRemainingMs", value.getRemainingMs());
        bundle.putString("timedLockMessage", value.getMessage());
        bundle.putBoolean("timedLockAvailable", value.getAvailable());
        bundle.putString("timedLockAccess", value.getAccess());
        return bundle;
    }
}
