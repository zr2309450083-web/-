package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Binder;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import androidx.core.app.NotificationCompat;
import java.security.MessageDigest;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicBoolean;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Charsets;
import org.json.JSONObject;

/* JADX INFO: compiled from: AiEndpointProvider.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0007\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0010\u0016\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\b\n\u0002\u0010\b\n\u0000*\u0001 \bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\b\u0010\"\u001a\u00020#H\u0007J\u0010\u0010$\u001a\u00020#2\u0006\u0010%\u001a\u00020\u001aH\u0002J\r\u0010&\u001a\u00020#H\u0000¢\u0006\u0002\b'J\u0010\u0010(\u001a\u00020\u00052\u0006\u0010%\u001a\u00020\u001aH\u0007J\u0010\u0010)\u001a\u00020\u00052\u0006\u0010%\u001a\u00020\u001aH\u0007J\u0012\u0010*\u001a\u00020\u00052\b\b\u0002\u0010+\u001a\u00020\rH\u0002J\b\u0010,\u001a\u00020-H\u0007J\u0018\u0010.\u001a\u00020#2\u0006\u0010%\u001a\u00020\u001a2\u0006\u0010/\u001a\u00020-H\u0007J\u0017\u00100\u001a\u0004\u0018\u0001012\u0006\u0010%\u001a\u00020\u001aH\u0001¢\u0006\u0002\b2J\u0018\u00103\u001a\u00020-2\u0006\u0010%\u001a\u00020\u001a2\u0006\u0010/\u001a\u00020-H\u0007J\b\u00104\u001a\u000205H\u0007J\b\u00106\u001a\u000205H\u0007J\u0010\u00107\u001a\u00020\u00052\u0006\u0010%\u001a\u00020\u001aH\u0007J\b\u00108\u001a\u00020\u0005H\u0007J\b\u00109\u001a\u00020#H\u0007J\u0012\u0010:\u001a\u0002052\b\u0010;\u001a\u0004\u0018\u00010\u0005H\u0007J\u0010\u0010<\u001a\u00020#2\u0006\u0010=\u001a\u00020>H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\rX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\rX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\rX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u0015\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\rX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\rX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\rX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\rX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\rX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u001eX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u001f\u001a\u00020 X\u0082\u0004¢\u0006\u0004\n\u0002\u0010!¨\u0006?"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;", "", "<init>", "()V", "RUNNING", "", "STARTED", "RESTRICTED", "FORBIDDEN", "UNAVAILABLE", "PREFS", "KEY_ENABLED", "TOKEN_TTL_MS", "", "START_COOLDOWN_MS", "START_CONFIRM_TIMEOUT_MS", "CONFIRM_DELAYS_MS", "", "main", "Landroid/os/Handler;", "lock", "token", "tokenAt", "lastStartAt", "lastGameHeartbeatAt", "appContext", "Landroid/content/Context;", "GAME_DEATH_TIMEOUT_MS", "WATCHDOG_INTERVAL_MS", "watchdogStarted", "Ljava/util/concurrent/atomic/AtomicBoolean;", "watchdogTick", "com/yefeng/majmax/hookprobe/manager/AssistLaunch$watchdogTick$1", "Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch$watchdogTick$1;", "noteGameHeartbeat", "", "ensureWatchdog", "context", "releaseForTimedLock", "releaseForTimedLock$MajsoulHookProbe_arm64Release", "followHost", "start", "awaitStart", "timeoutMs", NotificationCompat.CATEGORY_STATUS, "Landroid/os/Bundle;", "putDisplaySnapshot", "bundle", "readDisplaySnapshot", "Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;", "readDisplaySnapshot$MajsoulHookProbe_arm64Release", "withDisplayMode", "isForegroundReady", "", "isStartBlocked", "startFromForeground", "issueToken", "revokeHostToken", "consumeToken", "candidate", "confirmMode", "attempt", "", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class AssistLaunch {
    public static final String FORBIDDEN = "forbidden";
    private static final long GAME_DEATH_TIMEOUT_MS = 30000;
    private static final String KEY_ENABLED = "enabled";
    private static final String PREFS = "unattended";
    public static final String RESTRICTED = "restricted";
    public static final String RUNNING = "running";
    public static final String STARTED = "started";
    private static final long START_COOLDOWN_MS = 2000;
    private static final long TOKEN_TTL_MS = 20000;
    public static final String UNAVAILABLE = "unavailable";
    private static final long WATCHDOG_INTERVAL_MS = 5000;
    private static volatile Context appContext;
    private static volatile long lastGameHeartbeatAt;
    private static long lastStartAt;
    private static String token;
    private static long tokenAt;
    public static final AssistLaunch INSTANCE = new AssistLaunch();
    private static final long START_CONFIRM_TIMEOUT_MS = 1500;
    private static final long[] CONFIRM_DELAYS_MS = {250, 700, START_CONFIRM_TIMEOUT_MS, FloatingShapeMachine.IDLE_STEP_MS};
    private static final Handler main = new Handler(Looper.getMainLooper());
    private static final Object lock = new Object();
    private static final AtomicBoolean watchdogStarted = new AtomicBoolean(false);
    private static final AssistLaunch$watchdogTick$1 watchdogTick = new Runnable() { // from class: com.yefeng.majmax.hookprobe.manager.AssistLaunch$watchdogTick$1
        @Override // java.lang.Runnable
        public void run() {
            Context context = AssistLaunch.appContext;
            long j = AssistLaunch.lastGameHeartbeatAt;
            if (context != null && j != 0 && AiOverlayService.INSTANCE.isAlive$MajsoulHookProbe_arm64Release()) {
                long jElapsedRealtime = SystemClock.elapsedRealtime() - j;
                if (jElapsedRealtime > TimedExitTicket.LIFETIME_MS) {
                    try {
                        Result.Companion companion = Result.INSTANCE;
                        AssistLaunch$watchdogTick$1 assistLaunch$watchdogTick$1 = this;
                        DiagnosticsStore diagnosticsStore = DiagnosticsStore.INSTANCE;
                        JSONObject jSONObjectPut = new JSONObject().put("idleMs", jElapsedRealtime);
                        Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
                        diagnosticsStore.appendAssistant(context, "INFO", "assistant.service", "HOST_PROCESS_GONE", jSONObjectPut);
                        Result.m3584constructorimpl(Unit.INSTANCE);
                    } catch (Throwable th) {
                        Result.Companion companion2 = Result.INSTANCE;
                        Result.m3584constructorimpl(ResultKt.createFailure(th));
                    }
                    AiOverlayService.INSTANCE.stopFollowHost(context);
                }
            }
            AssistLaunch.main.postDelayed(this, 5000L);
        }
    };
    public static final int $stable = 8;

    private AssistLaunch() {
    }

    @JvmStatic
    public static final void noteGameHeartbeat() {
        lastGameHeartbeatAt = SystemClock.elapsedRealtime();
    }

    private final void ensureWatchdog(Context context) {
        appContext = context.getApplicationContext();
        if (watchdogStarted.compareAndSet(false, true)) {
            main.post(watchdogTick);
        }
    }

    public final void releaseForTimedLock$MajsoulHookProbe_arm64Release() {
        main.removeCallbacks(watchdogTick);
        watchdogStarted.set(false);
        appContext = null;
        lastGameHeartbeatAt = 0L;
        synchronized (lock) {
            token = null;
            lastStartAt = 0L;
            Unit unit = Unit.INSTANCE;
        }
    }

    @JvmStatic
    public static final String followHost(Context context) {
        String str;
        Intrinsics.checkNotNullParameter(context, "context");
        Context applicationContext = context.getApplicationContext();
        if (TimedLockSettings.INSTANCE.isExecuting()) {
            return UNAVAILABLE;
        }
        AssistLaunch assistLaunch = INSTANCE;
        Intrinsics.checkNotNull(applicationContext);
        assistLaunch.ensureWatchdog(applicationContext);
        noteGameHeartbeat();
        boolean z = false;
        if (applicationContext.getSharedPreferences(PREFS, 0).getBoolean("enabled", false)) {
            return start(applicationContext);
        }
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        synchronized (lock) {
            if (jElapsedRealtime - lastStartAt < 2000) {
                return STARTED;
            }
            lastStartAt = jElapsedRealtime;
            Unit unit = Unit.INSTANCE;
            try {
                try {
                    AiStatus.INSTANCE.setStartBlocked$MajsoulHookProbe_arm64Release(null);
                    AiOverlayService.Companion.start$default(AiOverlayService.INSTANCE, applicationContext, false, 2, null);
                    z = true;
                    return STARTED;
                } catch (RuntimeException e) {
                    if (e instanceof SecurityException) {
                        str = FORBIDDEN;
                    } else {
                        str = e instanceof IllegalStateException ? RESTRICTED : UNAVAILABLE;
                    }
                    if (!z) {
                        synchronized (lock) {
                            lastStartAt = 0L;
                            Unit unit2 = Unit.INSTANCE;
                        }
                    }
                    return str;
                }
            } catch (Throwable th) {
                if (!z) {
                    synchronized (lock) {
                        lastStartAt = 0L;
                        Unit unit3 = Unit.INSTANCE;
                    }
                }
                throw th;
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:68:0x00e5  */
    /* JADX WARN: Code duplicated, block: B:73:0x00ef  */
    /* JADX WARN: Code duplicated, block: B:87:0x00e8 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    @JvmStatic
    public static final String start(Context context) throws Throwable {
        String str;
        Intrinsics.checkNotNullParameter(context, "context");
        Context applicationContext = context.getApplicationContext();
        if (TimedLockSettings.INSTANCE.isExecuting()) {
            return UNAVAILABLE;
        }
        Boolean boolAutoEnabled$MajsoulHookProbe_arm64Release = AiOverlayService.INSTANCE.autoEnabled$MajsoulHookProbe_arm64Release();
        boolean z = true;
        if (boolAutoEnabled$MajsoulHookProbe_arm64Release != null) {
            if (!boolAutoEnabled$MajsoulHookProbe_arm64Release.booleanValue()) {
                AiOverlayService.INSTANCE.setAutoEnabled$MajsoulHookProbe_arm64Release(true);
                return RUNNING;
            }
            return RUNNING;
        }
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        Object obj = lock;
        synchronized (obj) {
            if (jElapsedRealtime - lastStartAt < 2000) {
                return STARTED;
            }
            AssistLaunch assistLaunch = INSTANCE;
            lastStartAt = jElapsedRealtime;
            Unit unit = Unit.INSTANCE;
            SharedPreferences sharedPreferences = applicationContext.getSharedPreferences(PREFS, 0);
            boolean z2 = sharedPreferences.getBoolean("enabled", false);
            if (!z2) {
                sharedPreferences.edit().putBoolean("enabled", true).commit();
            }
            try {
                try {
                    AiStatus.INSTANCE.setStartBlocked$MajsoulHookProbe_arm64Release(null);
                    AiOverlayService.Companion companion = AiOverlayService.INSTANCE;
                    Intrinsics.checkNotNull(applicationContext);
                    AiOverlayService.Companion.start$default(companion, applicationContext, false, 2, null);
                    try {
                        if (!Intrinsics.areEqual(Looper.myLooper(), Looper.getMainLooper())) {
                            String strAwaitStart$default = awaitStart$default(assistLaunch, 0L, 1, null);
                            if (!Intrinsics.areEqual(strAwaitStart$default, RUNNING)) {
                                if (!z2) {
                                    sharedPreferences.edit().putBoolean("enabled", false).commit();
                                }
                                synchronized (obj) {
                                    lastStartAt = 0L;
                                    Unit unit2 = Unit.INSTANCE;
                                }
                                return strAwaitStart$default;
                            }
                        }
                        assistLaunch.confirmMode(0);
                        return STARTED;
                    } catch (RuntimeException e) {
                        e = e;
                        if (e instanceof SecurityException) {
                            str = FORBIDDEN;
                        } else {
                            str = e instanceof IllegalStateException ? RESTRICTED : UNAVAILABLE;
                        }
                        if (!z) {
                            synchronized (lock) {
                                lastStartAt = 0L;
                                Unit unit3 = Unit.INSTANCE;
                            }
                            if (!z2) {
                                sharedPreferences.edit().putBoolean("enabled", false).commit();
                            }
                        }
                        return str;
                    }
                } catch (Throwable th) {
                    th = th;
                    if (!z) {
                        synchronized (lock) {
                            lastStartAt = 0L;
                            Unit unit4 = Unit.INSTANCE;
                        }
                        if (!z2) {
                            sharedPreferences.edit().putBoolean("enabled", false).commit();
                        }
                    }
                    throw th;
                }
            } catch (RuntimeException e2) {
                e = e2;
                z = false;
            } catch (Throwable th2) {
                th = th2;
                z = false;
                if (!z) {
                    synchronized (lock) {
                        lastStartAt = 0L;
                        Unit unit5 = Unit.INSTANCE;
                        if (!z2) {
                            sharedPreferences.edit().putBoolean("enabled", false).commit();
                        }
                    }
                }
                throw th;
            }
        }
    }

    static /* synthetic */ String awaitStart$default(AssistLaunch assistLaunch, long j, int i, Object obj) {
        if ((i & 1) != 0) {
            j = START_CONFIRM_TIMEOUT_MS;
        }
        return assistLaunch.awaitStart(j);
    }

    private final String awaitStart(long timeoutMs) throws InterruptedException {
        long jElapsedRealtime = SystemClock.elapsedRealtime() + timeoutMs;
        while (SystemClock.elapsedRealtime() < jElapsedRealtime) {
            if (AiOverlayService.INSTANCE.isAlive$MajsoulHookProbe_arm64Release()) {
                return RUNNING;
            }
            if (AiStatus.INSTANCE.getStartBlocked$MajsoulHookProbe_arm64Release() != null) {
                return RESTRICTED;
            }
            Thread.sleep(40L);
        }
        return UNAVAILABLE;
    }

    @JvmStatic
    public static final Bundle status() {
        Boolean boolAutoEnabled$MajsoulHookProbe_arm64Release = AiOverlayService.INSTANCE.autoEnabled$MajsoulHookProbe_arm64Release();
        AiServiceStatus aiServiceStatus = (AiServiceStatus) AiStatus.INSTANCE.getMutable$MajsoulHookProbe_arm64Release().getValue();
        Bundle bundle = new Bundle();
        boolean z = false;
        bundle.putBoolean("available", boolAutoEnabled$MajsoulHookProbe_arm64Release != null);
        bundle.putBoolean("enabled", Intrinsics.areEqual(boolAutoEnabled$MajsoulHookProbe_arm64Release, true));
        bundle.putBoolean("demo", boolAutoEnabled$MajsoulHookProbe_arm64Release == null && aiServiceStatus.getRunning());
        if (boolAutoEnabled$MajsoulHookProbe_arm64Release != null && aiServiceStatus.getConnected()) {
            z = true;
        }
        bundle.putBoolean("connected", z);
        bundle.putString("message", aiServiceStatus.getMessage());
        return bundle;
    }

    @JvmStatic
    public static final void putDisplaySnapshot(Context context, Bundle bundle) {
        Object objM3584constructorimpl;
        Object objM3584constructorimpl2;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(bundle, "bundle");
        try {
            Result.Companion companion = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(readDisplaySnapshot$MajsoulHookProbe_arm64Release(context));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = null;
        }
        DisplayModeSnapshotStore.Snapshot snapshot = (DisplayModeSnapshotStore.Snapshot) objM3584constructorimpl;
        if (snapshot == null || snapshot.getSource() == 0) {
            bundle.putInt("displaySource", 0);
            bundle.putString("overlayError", AiEndpointProviderKt.DISPLAY_MODE_UNAVAILABLE);
            return;
        }
        bundle.putString("mode", snapshot.getMode().getWire());
        bundle.putString("displayMode", snapshot.getMode().getWire());
        bundle.putBoolean("overlayMode", snapshot.getMode() == AssistantDisplayMode.OVERLAY);
        bundle.putBoolean("overlayReady", snapshot.getOverlayReady());
        bundle.putInt("displaySource", snapshot.getSource());
        bundle.putString("displayNonce", snapshot.getNonce());
        if (snapshot.getOverlayError() != null) {
            bundle.putString("overlayError", snapshot.getOverlayError());
        }
        try {
            Result.Companion companion3 = Result.INSTANCE;
            objM3584constructorimpl2 = Result.m3584constructorimpl(AssistantDisplayModeSettings.INSTANCE.read(context).getWire());
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            objM3584constructorimpl2 = Result.m3584constructorimpl(ResultKt.createFailure(th2));
        }
        String wire = AssistantDisplayMode.HOOK.getWire();
        if (Result.m3590isFailureimpl(objM3584constructorimpl2)) {
            objM3584constructorimpl2 = wire;
        }
        bundle.putString("displaySelected", (String) objM3584constructorimpl2);
    }

    @JvmStatic
    public static final DisplayModeSnapshotStore.Snapshot readDisplaySnapshot$MajsoulHookProbe_arm64Release(Context context) {
        Object objM3584constructorimpl;
        Intrinsics.checkNotNullParameter(context, "context");
        DisplayModeSnapshotStore.Snapshot snapshotOfService = DisplayModeSnapshotStore.INSTANCE.ofService();
        if (snapshotOfService != null) {
            return snapshotOfService;
        }
        if (AiOverlayService.INSTANCE.hasInstance$MajsoulHookProbe_arm64Release()) {
            return null;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(DisplayModeSnapshotStore.INSTANCE.snapshot(context));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = null;
        }
        DisplayModeSnapshotStore.Snapshot snapshot = (DisplayModeSnapshotStore.Snapshot) objM3584constructorimpl;
        if (snapshot == null || snapshot.getSource() == 0) {
            return null;
        }
        return snapshot;
    }

    @JvmStatic
    public static final Bundle withDisplayMode(Context context, Bundle bundle) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(bundle, "bundle");
        putDisplaySnapshot(context, bundle);
        bundle.putBoolean("rematch", AutoRematchSettings.INSTANCE.read(context));
        bundle.putBoolean("rematchActive", !TimedLockSettings.INSTANCE.blocksRematch(context) && AutoRematchSettings.INSTANCE.active(context, bundle.getBoolean("demo")));
        long jClearCallingIdentity = Binder.clearCallingIdentity();
        try {
            TimedLockSettings.putBundle$default(TimedLockSettings.INSTANCE, context, bundle, null, 4, null);
            Binder.restoreCallingIdentity(jClearCallingIdentity);
            bundle.putBoolean("recommendationPanel", RecommendationPanelSettings.read(context));
            bundle.putString(AiEndpointProviderKt.KEY_NAMING, OpponentNamingSettings.INSTANCE.read(context).toJson().toString());
            return bundle;
        } catch (Throwable th) {
            Binder.restoreCallingIdentity(jClearCallingIdentity);
            throw th;
        }
    }

    @JvmStatic
    public static final boolean isForegroundReady() {
        return AiOverlayService.INSTANCE.isAlive$MajsoulHookProbe_arm64Release();
    }

    @JvmStatic
    public static final boolean isStartBlocked() {
        return AiStatus.INSTANCE.getStartBlocked$MajsoulHookProbe_arm64Release() != null;
    }

    @JvmStatic
    public static final String startFromForeground(Context context) throws Throwable {
        Intrinsics.checkNotNullParameter(context, "context");
        Context applicationContext = context.getApplicationContext();
        Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
        String strStart = start(applicationContext);
        try {
            Result.Companion companion = Result.INSTANCE;
            DiagnosticsStore diagnosticsStore = DiagnosticsStore.INSTANCE;
            Context applicationContext2 = context.getApplicationContext();
            Intrinsics.checkNotNullExpressionValue(applicationContext2, "getApplicationContext(...)");
            JSONObject jSONObjectPut = new JSONObject().put("result", strStart);
            Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
            diagnosticsStore.appendAssistant(applicationContext2, "INFO", "assistant.service", "TRAMPOLINE_START", jSONObjectPut);
            Result.m3584constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        return strStart;
    }

    @JvmStatic
    public static final String issueToken() {
        String string;
        synchronized (lock) {
            string = UUID.randomUUID().toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            token = string;
            tokenAt = SystemClock.elapsedRealtime();
        }
        return string;
    }

    @JvmStatic
    public static final void revokeHostToken() {
        synchronized (lock) {
            token = null;
            Unit unit = Unit.INSTANCE;
        }
    }

    @JvmStatic
    public static final boolean consumeToken(String candidate) {
        synchronized (lock) {
            String str = token;
            token = null;
            if (str != null && candidate != null) {
                if (SystemClock.elapsedRealtime() - tokenAt > TOKEN_TTL_MS) {
                    return false;
                }
                byte[] bytes = str.getBytes(Charsets.UTF_8);
                Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                byte[] bytes2 = candidate.getBytes(Charsets.UTF_8);
                Intrinsics.checkNotNullExpressionValue(bytes2, "getBytes(...)");
                return MessageDigest.isEqual(bytes, bytes2);
            }
            return false;
        }
    }

    private final void confirmMode(final int attempt) {
        long[] jArr = CONFIRM_DELAYS_MS;
        if (attempt >= jArr.length) {
            return;
        }
        main.postDelayed(new Runnable() { // from class: com.yefeng.majmax.hookprobe.manager.AssistLaunch$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                AssistLaunch.confirmMode$lambda$15(attempt);
            }
        }, jArr[attempt]);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void confirmMode$lambda$15(int i) {
        Boolean boolAutoEnabled$MajsoulHookProbe_arm64Release = AiOverlayService.INSTANCE.autoEnabled$MajsoulHookProbe_arm64Release();
        if (Intrinsics.areEqual(boolAutoEnabled$MajsoulHookProbe_arm64Release, true)) {
            return;
        }
        if (Intrinsics.areEqual(boolAutoEnabled$MajsoulHookProbe_arm64Release, false)) {
            AiOverlayService.INSTANCE.setAutoEnabled$MajsoulHookProbe_arm64Release(true);
        } else {
            if (boolAutoEnabled$MajsoulHookProbe_arm64Release != null) {
                throw new NoWhenBranchMatchedException();
            }
            INSTANCE.confirmMode(i + 1);
        }
    }
}
