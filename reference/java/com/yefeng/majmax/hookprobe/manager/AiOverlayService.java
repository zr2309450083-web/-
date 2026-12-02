package com.yefeng.majmax.hookprobe.manager;

import android.R;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.net.Uri;
import android.os.Binder;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.Process;
import android.os.SystemClock;
import android.provider.Settings;
import androidx.core.app.NotificationCompat;
import androidx.core.content.ContextCompat;
import com.yefeng.majmax.hookprobe.helper.InGameLocalizer;
import java.io.DataInputStream;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicLong;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: AiOverlayService.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000Ë\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0010\u0003\n\u0002\b\u0004\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0014\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003*\u00018\b\u0007\u0018\u0000 m2\u00020\u0001:\u0002mnB\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\b\u00102\u001a\u000203H\u0002J\b\u00104\u001a\u000203H\u0002J\b\u00105\u001a\u000203H\u0002J\b\u0010:\u001a\u000203H\u0016J\u0010\u0010=\u001a\u00020>2\u0006\u0010?\u001a\u00020<H\u0002J\b\u0010@\u001a\u000203H\u0002J\b\u0010A\u001a\u00020%H\u0002J\b\u0010B\u001a\u000203H\u0002J\b\u0010C\u001a\u000203H\u0002J(\u0010D\u001a\u0002032\u0006\u0010E\u001a\u0002002\n\b\u0002\u0010F\u001a\u0004\u0018\u0001002\n\b\u0002\u0010G\u001a\u0004\u0018\u00010HH\u0002J\b\u0010I\u001a\u000203H\u0002J\u0010\u0010J\u001a\u0002032\u0006\u0010E\u001a\u000200H\u0002J\b\u0010K\u001a\u000203H\u0002J\"\u0010L\u001a\u00020M2\b\u0010N\u001a\u0004\u0018\u00010O2\u0006\u0010P\u001a\u00020M2\u0006\u0010Q\u001a\u00020MH\u0016J\u0012\u0010R\u001a\u0002002\b\u0010S\u001a\u0004\u0018\u000100H\u0002J\u0012\u0010T\u001a\u0002032\b\u0010S\u001a\u0004\u0018\u000100H\u0002J\u0010\u0010U\u001a\u0002032\u0006\u0010V\u001a\u000200H\u0002J\b\u0010W\u001a\u00020%H\u0002J\u0010\u0010X\u001a\u0002032\u0006\u0010S\u001a\u000200H\u0002J\u0010\u0010Y\u001a\u0002032\u0006\u0010S\u001a\u000200H\u0002J\u0010\u0010Z\u001a\u0002032\u0006\u0010S\u001a\u000200H\u0002J\u0010\u0010[\u001a\u0002032\u0006\u0010S\u001a\u000200H\u0002J\b\u0010\\\u001a\u000203H\u0002J\u0010\u0010]\u001a\u0002032\u0006\u0010^\u001a\u000200H\u0002J\u0010\u0010_\u001a\u0002032\u0006\u0010`\u001a\u00020\u0016H\u0002J\u0010\u0010a\u001a\u0002032\u0006\u0010`\u001a\u00020\u0016H\u0002J \u0010b\u001a\u0002032\u0006\u0010c\u001a\u00020d2\u0006\u0010`\u001a\u00020\u00162\u0006\u0010e\u001a\u00020\u0016H\u0002J\u0010\u0010f\u001a\u0002032\u0006\u0010g\u001a\u00020hH\u0016J\b\u0010i\u001a\u000203H\u0002J\b\u0010j\u001a\u000203H\u0016J\u0012\u0010k\u001a\u00020l2\b\u0010N\u001a\u0004\u0018\u00010OH\u0016R\u001b\u0010\u0004\u001a\u00020\u00058BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\b\u0010\t\u001a\u0004\b\u0006\u0010\u0007R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\rX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\rX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\rX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\rX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0012X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0012X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u0017\u001a\b\u0012\u0004\u0012\u00020\u00190\u0018X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u001bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u001dX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u001fX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010 \u001a\u0004\u0018\u00010!X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\"\u001a\u0004\u0018\u00010#X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020%X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010&\u001a\u0004\u0018\u00010'X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010(\u001a\u0004\u0018\u00010'X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010)\u001a\u0004\u0018\u00010*X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010+\u001a\u0004\u0018\u00010,X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010-\u001a\u0004\u0018\u00010.X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010/\u001a\u0004\u0018\u000100X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00101\u001a\u00020%X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00106\u001a\u00020%X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00107\u001a\u000208X\u0082\u0004¢\u0006\u0004\n\u0002\u00109R\u0010\u0010;\u001a\u0004\u0018\u00010<X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006o"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;", "Landroid/app/Service;", "<init>", "()V", "auto", "Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;", "getAuto", "()Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;", "auto$delegate", "Lkotlin/Lazy;", "recovery", "Lcom/yefeng/majmax/hookprobe/manager/UnattendedRecovery;", "alive", "Ljava/util/concurrent/atomic/AtomicBoolean;", "foregroundReady", "demoMode", "timedShutdown", "epoch", "Ljava/util/concurrent/atomic/AtomicLong;", "revision", "runNonce", "runStartedAt", "", "queue", "Ljava/util/concurrent/ArrayBlockingQueue;", "Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;", "main", "Landroid/os/Handler;", "transportLock", "", "captureLease", "Lcom/yefeng/majmax/hookprobe/manager/HostCaptureLease;", "server", "Ljava/net/ServerSocket;", "client", "Ljava/net/Socket;", "connected", "", "reader", "Ljava/lang/Thread;", "worker", "overlay", "Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;", "badges", "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;", "recommendationPanel", "Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;", "previousPanelResult", "", "previousPanelEnabled", "updateRecommendationPanel", "", "renderRecommendationPanel", "refreshLanguage", "fallbackLogged", "autoUiTick", "com/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1", "Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$autoUiTick$1;", "onCreate", "notificationLanguage", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "assistantNotification", "Landroid/app/Notification;", "language", "refreshNotificationLanguage", "promoteForeground", "startCore", "applyOverlaySurface", "failOverlayWindows", "reason", "diagnostic", "cause", "", "releaseOverlayWindows", "recordOverlayError", "replayHintSurface", "onStartCommand", "", "intent", "Landroid/content/Intent;", "flags", "startId", "pollAuto", "acks", "noteTimedLockSettlement", "performTimedShutdown", "id", "autoRematchWanted", "noteRematchAcks", "parseHandCoords", "parseHandGeometry", "parseButtonCoords", "switchHost", "reset", "message", "listen", "generation", "consume", "post", "result", "Lorg/json/JSONObject;", "ticket", "onConfigurationChanged", "newConfig", "Landroid/content/res/Configuration;", "shutdownCore", "onDestroy", "onBind", "Landroid/os/IBinder;", "Companion", "Packet", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class AiOverlayService extends Service {
    private static final String DEMO = "local-ai.DEMO";
    private static final String LIVE = "local-ai.LIVE";
    private static final String MODE_ENABLED = "enabled";
    private static final String MODE_PREFS = "unattended";
    private static final String STOP = "local-ai.STOP";
    private static final String TIMED_FINISH = "local-ai.TIMED_FINISH";
    private static volatile CaptureEndpoint advertisedEndpoint;
    private static volatile int hintButtonSourceH;
    private static volatile int hintButtonSourceW;
    private static volatile int hintSourceH;
    private static volatile int hintSourceW;
    private static volatile AiOverlayService instance;
    private TileBadgeOverlay badges;
    private volatile Socket client;
    private volatile boolean connected;
    private volatile boolean fallbackLogged;
    private ManagerLanguage notificationLanguage;
    private AiFloatingWindow overlay;
    private String previousPanelResult;
    private Thread reader;
    private RecommendationPanelOverlay recommendationPanel;
    private volatile long runStartedAt;
    private volatile ServerSocket server;
    private Thread worker;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    private static final Object engineLock = new Object();
    private static final Uri ENDPOINT_URI = Uri.parse("content://com.yefeng.majmax.hookprobe.ai/capture");
    private static volatile String hintResult = "";
    private static volatile String fullResult = "";
    private static volatile String hintCoords = "";
    private static volatile String hintButtons = "";

    /* JADX INFO: renamed from: auto$delegate, reason: from kotlin metadata */
    private final Lazy auto = LazyKt.lazy(new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiOverlayService$$ExternalSyntheticLambda6
        public final Object invoke() {
            return AiOverlayService.auto_delegate$lambda$5(this.f$0);
        }
    });
    private final UnattendedRecovery recovery = new UnattendedRecovery();
    private final AtomicBoolean alive = new AtomicBoolean(false);
    private final AtomicBoolean foregroundReady = new AtomicBoolean(false);
    private final AtomicBoolean demoMode = new AtomicBoolean(false);
    private final AtomicBoolean timedShutdown = new AtomicBoolean(false);
    private final AtomicLong epoch = new AtomicLong(0);
    private final AtomicLong revision = new AtomicLong(0);
    private final AtomicLong runNonce = new AtomicLong(0);
    private final ArrayBlockingQueue<Packet> queue = new ArrayBlockingQueue<>(64);
    private final Handler main = new Handler(Looper.getMainLooper());
    private final Object transportLock = new Object();
    private final HostCaptureLease captureLease = new HostCaptureLease();
    private boolean previousPanelEnabled = true;
    private final AiOverlayService$autoUiTick$1 autoUiTick = new Runnable() { // from class: com.yefeng.majmax.hookprobe.manager.AiOverlayService$autoUiTick$1
        @Override // java.lang.Runnable
        public void run() throws JSONException {
            Object objM3584constructorimpl;
            if (this.this$0.alive.get()) {
                this.this$0.refreshNotificationLanguage();
                this.this$0.applyOverlaySurface();
                this.this$0.updateRecommendationPanel();
                AiFloatingWindow aiFloatingWindow = this.this$0.overlay;
                if (aiFloatingWindow != null) {
                    aiFloatingWindow.updateAuto((AutoDiscardStatus) AutoDiscardState.INSTANCE.getMutable$MajsoulHookProbe_arm64Release().getValue());
                }
                AiFloatingWindow aiFloatingWindow2 = this.this$0.overlay;
                if (aiFloatingWindow2 != null) {
                    aiFloatingWindow2.updateRematch(AiOverlayService.INSTANCE.rematchState());
                }
                TimedLockSnapshot timedLockSnapshotSnapshot = TimedLockSettings.INSTANCE.snapshot(this.this$0);
                boolean z = false;
                if (Intrinsics.areEqual(timedLockSnapshotSnapshot.getPhase(), "waiting") && AutoRematchSettings.INSTANCE.read(this.this$0)) {
                    AutoRematchSettings.INSTANCE.save(this.this$0, false);
                }
                AiFloatingWindow aiFloatingWindow3 = this.this$0.overlay;
                if (aiFloatingWindow3 != null) {
                    aiFloatingWindow3.updateTimedLock(timedLockSnapshotSnapshot);
                }
                UnattendedRecovery unattendedRecovery = this.this$0.recovery;
                if (this.this$0.getAuto().isEnabled() && !this.this$0.demoMode.get() && !this.this$0.timedShutdown.get()) {
                    z = true;
                }
                if (unattendedRecovery.shouldLaunch(z, this.this$0.connected, SystemClock.elapsedRealtime())) {
                    AiOverlayService aiOverlayService = this.this$0;
                    try {
                        Result.Companion companion = Result.INSTANCE;
                        AiOverlayService$autoUiTick$1 aiOverlayService$autoUiTick$1 = this;
                        String strActive = HostClients.INSTANCE.active(aiOverlayService);
                        if (strActive == null) {
                            throw new IllegalStateException("Required value was null.".toString());
                        }
                        Intent launchIntentForPackage = aiOverlayService.getPackageManager().getLaunchIntentForPackage(strActive);
                        if (launchIntentForPackage == null) {
                            throw new IllegalStateException("Required value was null.".toString());
                        }
                        aiOverlayService.startActivity(launchIntentForPackage.addFlags(268566528));
                        DiagnosticsStore.appendAssistant$default(DiagnosticsStore.INSTANCE, aiOverlayService, "INFO", "assistant.autoplay", "GAME_RELAUNCHED", null, 16, null);
                        objM3584constructorimpl = Result.m3584constructorimpl(Unit.INSTANCE);
                        AiOverlayService aiOverlayService2 = this.this$0;
                        if (Result.m3587exceptionOrNullimpl(objM3584constructorimpl) != null) {
                            DiagnosticsStore.appendAssistant$default(DiagnosticsStore.INSTANCE, aiOverlayService2, "WARN", "assistant.autoplay", "GAME_RELAUNCH_FAILED", null, 16, null);
                        }
                    } catch (Throwable th) {
                        Result.Companion companion2 = Result.INSTANCE;
                        objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
                    }
                }
                this.this$0.main.postDelayed(this, 200L);
            }
        }
    };

    @JvmStatic
    public static final void hostChanged() {
        INSTANCE.hostChanged();
    }

    /* JADX INFO: compiled from: AiOverlayService.kt */
    @Metadata(d1 = {"\u0000`\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0013\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0019\u0010\u0014\u001a\u0004\u0018\u00010\u00052\b\u0010\u0015\u001a\u0004\u0018\u00010\u0005H\u0000¢\u0006\u0002\b\u0016J\b\u0010\u0017\u001a\u00020\u0018H\u0007J\r\u0010\"\u001a\u00020#H\u0000¢\u0006\u0002\b$J\u0015\u0010%\u001a\u00020&2\u0006\u0010'\u001a\u00020&H\u0000¢\u0006\u0002\b(J\u0006\u0010)\u001a\u00020\u0018J\b\u0010*\u001a\u00020+H\u0002J\u0019\u0010,\u001a\u0004\u0018\u00010-2\u0006\u0010.\u001a\u00020-H\u0000¢\u0006\u0004\b/\u00100J\u001d\u00101\u001a\u00020\u00182\u0006\u00102\u001a\u0002032\u0006\u0010.\u001a\u00020-H\u0000¢\u0006\u0002\b4J\u0019\u00105\u001a\u0004\u0018\u00010-2\u0006\u0010.\u001a\u00020-H\u0000¢\u0006\u0004\b6\u00100J\u0011\u00107\u001a\u0004\u0018\u00010-H\u0000¢\u0006\u0004\b8\u00109J\r\u0010:\u001a\u00020-H\u0000¢\u0006\u0002\b;J\r\u0010<\u001a\u00020-H\u0000¢\u0006\u0002\b=J\r\u0010>\u001a\u00020-H\u0000¢\u0006\u0002\b?J\u000f\u0010@\u001a\u0004\u0018\u00010\u0011H\u0000¢\u0006\u0002\bAJ\u0018\u0010B\u001a\u00020\u00182\u0006\u00102\u001a\u0002032\b\b\u0002\u0010C\u001a\u00020-J\u000e\u0010D\u001a\u00020\u00182\u0006\u00102\u001a\u000203J\u000e\u0010E\u001a\u00020\u00182\u0006\u00102\u001a\u000203R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u0018\u0010\f\u001a\n \u000e*\u0004\u0018\u00010\r0\rX\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u000fR\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u0013X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u001dX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u001dX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020\u001dX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\u001dX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006F"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;", "", "<init>", "()V", "LIVE", "", "DEMO", "STOP", "TIMED_FINISH", "engineLock", "MODE_PREFS", "MODE_ENABLED", "ENDPOINT_URI", "Landroid/net/Uri;", "kotlin.jvm.PlatformType", "Landroid/net/Uri;", "advertisedEndpoint", "Lcom/yefeng/majmax/hookprobe/manager/CaptureEndpoint;", "instance", "Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;", "autoPoll", "acks", "autoPoll$MajsoulHookProbe_arm64Release", "hostChanged", "", "hintResult", "fullResult", "hintCoords", "hintSourceW", "", "hintSourceH", "hintButtons", "hintButtonSourceW", "hintButtonSourceH", "hintSnapshot", "Landroid/os/Bundle;", "hintSnapshot$MajsoulHookProbe_arm64Release", "trimHint", "Lorg/json/JSONObject;", "result", "trimHint$MajsoulHookProbe_arm64Release", "toggleAuto", "rematchState", "Lcom/yefeng/majmax/hookprobe/manager/RematchState;", "setRematchEnabled", "", "enabled", "setRematchEnabled$MajsoulHookProbe_arm64Release", "(Z)Ljava/lang/Boolean;", "publishRematch", "context", "Landroid/content/Context;", "publishRematch$MajsoulHookProbe_arm64Release", "setAutoEnabled", "setAutoEnabled$MajsoulHookProbe_arm64Release", "autoEnabled", "autoEnabled$MajsoulHookProbe_arm64Release", "()Ljava/lang/Boolean;", "isAlive", "isAlive$MajsoulHookProbe_arm64Release", "timedLockCanArm", "timedLockCanArm$MajsoulHookProbe_arm64Release", "hasInstance", "hasInstance$MajsoulHookProbe_arm64Release", "currentEndpoint", "currentEndpoint$MajsoulHookProbe_arm64Release", "start", "demo", "stop", "stopFollowHost", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final String autoPoll$MajsoulHookProbe_arm64Release(String acks) {
            String strPollAuto;
            AiOverlayService aiOverlayService = AiOverlayService.instance;
            if (aiOverlayService == null) {
                return null;
            }
            synchronized (aiOverlayService.transportLock) {
                strPollAuto = aiOverlayService.pollAuto(acks);
            }
            return strPollAuto;
        }

        @JvmStatic
        public final void hostChanged() {
            AssistLaunch.revokeHostToken();
            AiOverlayService aiOverlayService = AiOverlayService.instance;
            if (aiOverlayService != null) {
                aiOverlayService.switchHost();
            }
        }

        public final Bundle hintSnapshot$MajsoulHookProbe_arm64Release() {
            String wire;
            AssistantDisplayMode mode;
            Bundle bundle = new Bundle();
            AiOverlayService aiOverlayService = AiOverlayService.instance;
            DisplayRunSnapshot current = AssistantDisplayRun.INSTANCE.getCurrent();
            boolean z = (current != null ? current.getMode() : null) == AssistantDisplayMode.OVERLAY;
            boolean z2 = (aiOverlayService == null || !aiOverlayService.alive.get() || aiOverlayService.demoMode.get() || z) ? false : true;
            if (current == null || (mode = current.getMode()) == null || (wire = mode.getWire()) == null) {
                wire = "";
            }
            bundle.putString("runMode", wire);
            if ((current != null ? current.getOverlayError() : null) != null) {
                bundle.putString("displayError", current.getOverlayError());
            }
            bundle.putBoolean("overlayMode", z);
            bundle.putBoolean(AssistLaunch.RUNNING, z2);
            bundle.putBoolean("recommendationPanel", aiOverlayService != null ? RecommendationPanelSettings.read(aiOverlayService) : false);
            if (z2) {
                bundle.putString("result", AiOverlayService.hintResult);
                bundle.putString("coords", AiOverlayService.hintCoords);
                bundle.putInt("sourceW", AiOverlayService.hintSourceW);
                bundle.putInt("sourceH", AiOverlayService.hintSourceH);
                bundle.putString("buttons", AiOverlayService.hintButtons);
                bundle.putInt("buttonSourceW", AiOverlayService.hintButtonSourceW);
                bundle.putInt("buttonSourceH", AiOverlayService.hintButtonSourceH);
            }
            return bundle;
        }

        public final JSONObject trimHint$MajsoulHookProbe_arm64Release(JSONObject result) throws JSONException {
            Intrinsics.checkNotNullParameter(result, "result");
            JSONObject jSONObjectPut = new JSONObject().put(NotificationCompat.CATEGORY_STATUS, result.optString(NotificationCompat.CATEGORY_STATUS)).put("canAct", result.optBoolean("canAct")).put("inputPending", result.optBoolean("inputPending")).put("hand", result.optJSONArray("hand")).put("recommendations", result.optJSONArray("recommendations")).put("legalOperations", result.optJSONArray("legalOperations")).put("recommendationPanel", RecommendationPanelOverlay.INSTANCE.dataFor(result));
            Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
            return jSONObjectPut;
        }

        public final void toggleAuto() {
            AutoDiscardController auto;
            AiOverlayService aiOverlayService = AiOverlayService.instance;
            if (aiOverlayService == null || (auto = aiOverlayService.getAuto()) == null) {
                return;
            }
            auto.toggle();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final RematchState rematchState() {
            AiOverlayService aiOverlayService = AiOverlayService.instance;
            boolean z = aiOverlayService != null && aiOverlayService.alive.get();
            boolean z2 = aiOverlayService != null && aiOverlayService.demoMode.get();
            return new RematchState(aiOverlayService != null ? AutoRematchSettings.INSTANCE.read(aiOverlayService) : ((Boolean) AutoRematchState.INSTANCE.getMutable$MajsoulHookProbe_arm64Release().getValue()).booleanValue(), aiOverlayService != null && z && !z2 && aiOverlayService.getAuto().isEnabled(), z2);
        }

        public final Boolean setRematchEnabled$MajsoulHookProbe_arm64Release(boolean enabled) throws JSONException {
            AiOverlayService aiOverlayService = AiOverlayService.instance;
            if (aiOverlayService == null) {
                return null;
            }
            if (enabled && TimedLockSettings.INSTANCE.blocksRematch(aiOverlayService)) {
                return false;
            }
            AiOverlayService aiOverlayService2 = aiOverlayService;
            AutoRematchSettings.INSTANCE.save(aiOverlayService2, enabled);
            DiagnosticsStore diagnosticsStore = DiagnosticsStore.INSTANCE;
            JSONObject jSONObjectPut = new JSONObject().put("enabled", enabled);
            Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
            diagnosticsStore.appendAssistant(aiOverlayService2, "INFO", "assistant.rematch", "OPT_IN", jSONObjectPut);
            return Boolean.valueOf(enabled);
        }

        public final void publishRematch$MajsoulHookProbe_arm64Release(Context context, boolean enabled) throws JSONException {
            Intrinsics.checkNotNullParameter(context, "context");
            if (enabled && TimedLockSettings.INSTANCE.blocksRematch(context)) {
                return;
            }
            AutoRematchSettings.INSTANCE.save(context, enabled);
            DiagnosticsStore diagnosticsStore = DiagnosticsStore.INSTANCE;
            JSONObject jSONObjectPut = new JSONObject().put("enabled", enabled);
            Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
            diagnosticsStore.appendAssistant(context, "INFO", "assistant.rematch", "OPT_IN", jSONObjectPut);
        }

        public final Boolean setAutoEnabled$MajsoulHookProbe_arm64Release(boolean enabled) {
            AiOverlayService aiOverlayService = AiOverlayService.instance;
            if (aiOverlayService == null || !aiOverlayService.alive.get() || aiOverlayService.demoMode.get() || aiOverlayService.timedShutdown.get()) {
                return null;
            }
            aiOverlayService.getAuto().setEnabled(enabled);
            return Boolean.valueOf(aiOverlayService.getAuto().isEnabled());
        }

        public final Boolean autoEnabled$MajsoulHookProbe_arm64Release() {
            AutoDiscardController auto;
            AiOverlayService aiOverlayService = AiOverlayService.instance;
            if (aiOverlayService == null) {
                return null;
            }
            if (!aiOverlayService.alive.get() || aiOverlayService.demoMode.get()) {
                aiOverlayService = null;
            }
            if (aiOverlayService == null || (auto = aiOverlayService.getAuto()) == null) {
                return null;
            }
            return Boolean.valueOf(auto.isEnabled());
        }

        public final boolean isAlive$MajsoulHookProbe_arm64Release() {
            AtomicBoolean atomicBoolean;
            AiOverlayService aiOverlayService = AiOverlayService.instance;
            return (aiOverlayService == null || (atomicBoolean = aiOverlayService.alive) == null || !atomicBoolean.get()) ? false : true;
        }

        public final boolean timedLockCanArm$MajsoulHookProbe_arm64Release() {
            AiOverlayService aiOverlayService = AiOverlayService.instance;
            return (aiOverlayService == null || !aiOverlayService.alive.get() || aiOverlayService.demoMode.get() || aiOverlayService.timedShutdown.get()) ? false : true;
        }

        public final boolean hasInstance$MajsoulHookProbe_arm64Release() {
            return AiOverlayService.instance != null;
        }

        public final CaptureEndpoint currentEndpoint$MajsoulHookProbe_arm64Release() {
            CaptureEndpoint captureEndpoint = AiOverlayService.advertisedEndpoint;
            if (captureEndpoint == null) {
                return null;
            }
            int port = captureEndpoint.getPort();
            byte[] token = captureEndpoint.getToken();
            byte[] bArrCopyOf = Arrays.copyOf(token, token.length);
            Intrinsics.checkNotNullExpressionValue(bArrCopyOf, "copyOf(...)");
            return new CaptureEndpoint(port, bArrCopyOf);
        }

        public static /* synthetic */ void start$default(Companion companion, Context context, boolean z, int i, Object obj) {
            if ((i & 2) != 0) {
                z = false;
            }
            companion.start(context, z);
        }

        public final void start(Context context, boolean demo) {
            Intrinsics.checkNotNullParameter(context, "context");
            if (TimedLockSettings.INSTANCE.isExecuting()) {
                return;
            }
            ContextCompat.startForegroundService(context, new Intent(context, (Class<?>) AiOverlayService.class).setAction(demo ? AiOverlayService.DEMO : AiOverlayService.LIVE));
        }

        public final void stop(Context context) {
            AutoDiscardController auto;
            Intrinsics.checkNotNullParameter(context, "context");
            SharedPreferences sharedPreferences = context.getSharedPreferences("host_binding", 0);
            sharedPreferences.edit().putString("stopped_session", sharedPreferences.getString("active_session", null)).commit();
            HostBindingService.INSTANCE.manualStop();
            context.getSharedPreferences(AiOverlayService.MODE_PREFS, 0).edit().putBoolean("enabled", false).commit();
            AiOverlayService aiOverlayService = AiOverlayService.instance;
            if (aiOverlayService != null && (auto = aiOverlayService.getAuto()) != null) {
                auto.pause("助手已停止，无人值守模式已关闭");
            }
            final AiOverlayService aiOverlayService2 = AiOverlayService.instance;
            if (aiOverlayService2 != null) {
                aiOverlayService2.main.post(new Runnable() { // from class: com.yefeng.majmax.hookprobe.manager.AiOverlayService$Companion$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        AiOverlayService.Companion.stop$lambda$10$lambda$9(aiOverlayService2);
                    }
                });
            }
            context.stopService(new Intent(context, (Class<?>) AiOverlayService.class));
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void stop$lambda$10$lambda$9(AiOverlayService aiOverlayService) {
            aiOverlayService.shutdownCore();
            aiOverlayService.stopForeground(1);
        }

        public final void stopFollowHost(Context context) {
            Intrinsics.checkNotNullParameter(context, "context");
            context.stopService(new Intent(context, (Class<?>) AiOverlayService.class));
        }
    }

    /* JADX INFO: compiled from: AiOverlayService.kt */
    @Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0012\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u001a\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0082\b\u0018\u00002\u00020\u0001BQ\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\b\b\u0002\u0010\b\u001a\u00020\t\u0012\b\b\u0002\u0010\n\u001a\u00020\u000b\u0012\b\b\u0002\u0010\f\u001a\u00020\u0003\u0012\b\b\u0002\u0010\r\u001a\u00020\u0003¢\u0006\u0004\b\u000e\u0010\u000fJ\t\u0010\u001c\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001d\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001f\u001a\u00020\u0007HÆ\u0003J\t\u0010 \u001a\u00020\tHÆ\u0003J\t\u0010!\u001a\u00020\u000bHÆ\u0003J\t\u0010\"\u001a\u00020\u0003HÆ\u0003J\t\u0010#\u001a\u00020\u0003HÆ\u0003JY\u0010$\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\t2\b\b\u0002\u0010\n\u001a\u00020\u000b2\b\b\u0002\u0010\f\u001a\u00020\u00032\b\b\u0002\u0010\r\u001a\u00020\u0003HÆ\u0001J\u0013\u0010%\u001a\u00020&2\b\u0010'\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010(\u001a\u00020\u0007HÖ\u0001J\t\u0010)\u001a\u00020\u000bHÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0011R\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0011R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R\u0011\u0010\n\u001a\u00020\u000b¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0019R\u0011\u0010\f\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0011R\u0011\u0010\r\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u0011¨\u0006*"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Packet;", "", "epoch", "", "revision", "connection", "kind", "", "bytes", "", "message", "", "source", "sequence", "<init>", "(JJJI[BLjava/lang/String;JJ)V", "getEpoch", "()J", "getRevision", "getConnection", "getKind", "()I", "getBytes", "()[B", "getMessage", "()Ljava/lang/String;", "getSource", "getSequence", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "copy", "equals", "", "other", "hashCode", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    private static final /* data */ class Packet {
        private final byte[] bytes;
        private final long connection;
        private final long epoch;
        private final int kind;
        private final String message;
        private final long revision;
        private final long sequence;
        private final long source;

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final long getEpoch() {
            return this.epoch;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final long getRevision() {
            return this.revision;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final long getConnection() {
            return this.connection;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final int getKind() {
            return this.kind;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final byte[] getBytes() {
            return this.bytes;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final String getMessage() {
            return this.message;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final long getSource() {
            return this.source;
        }

        /* JADX INFO: renamed from: component8, reason: from getter */
        public final long getSequence() {
            return this.sequence;
        }

        public final Packet copy(long epoch, long revision, long connection, int kind, byte[] bytes, String message, long source, long sequence) {
            Intrinsics.checkNotNullParameter(bytes, "bytes");
            Intrinsics.checkNotNullParameter(message, "message");
            return new Packet(epoch, revision, connection, kind, bytes, message, source, sequence);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Packet)) {
                return false;
            }
            Packet packet = (Packet) other;
            return this.epoch == packet.epoch && this.revision == packet.revision && this.connection == packet.connection && this.kind == packet.kind && Intrinsics.areEqual(this.bytes, packet.bytes) && Intrinsics.areEqual(this.message, packet.message) && this.source == packet.source && this.sequence == packet.sequence;
        }

        public int hashCode() {
            return (((((((((((((Long.hashCode(this.epoch) * 31) + Long.hashCode(this.revision)) * 31) + Long.hashCode(this.connection)) * 31) + Integer.hashCode(this.kind)) * 31) + Arrays.hashCode(this.bytes)) * 31) + this.message.hashCode()) * 31) + Long.hashCode(this.source)) * 31) + Long.hashCode(this.sequence);
        }

        public String toString() {
            return "Packet(epoch=" + this.epoch + ", revision=" + this.revision + ", connection=" + this.connection + ", kind=" + this.kind + ", bytes=" + Arrays.toString(this.bytes) + ", message=" + this.message + ", source=" + this.source + ", sequence=" + this.sequence + ")";
        }

        public Packet(long j, long j2, long j3, int i, byte[] bArr, String str, long j4, long j5) {
            Intrinsics.checkNotNullParameter(bArr, "bytes");
            Intrinsics.checkNotNullParameter(str, "message");
            this.epoch = j;
            this.revision = j2;
            this.connection = j3;
            this.kind = i;
            this.bytes = bArr;
            this.message = str;
            this.source = j4;
            this.sequence = j5;
        }

        public /* synthetic */ Packet(long j, long j2, long j3, int i, byte[] bArr, String str, long j4, long j5, int i2, DefaultConstructorMarker defaultConstructorMarker) {
            this(j, j2, (i2 & 4) != 0 ? 0L : j3, i, (i2 & 16) != 0 ? new byte[0] : bArr, (i2 & 32) != 0 ? "" : str, (i2 & 64) != 0 ? 0L : j4, (i2 & 128) != 0 ? 0L : j5);
        }

        public final long getConnection() {
            return this.connection;
        }

        public final long getEpoch() {
            return this.epoch;
        }

        public final long getRevision() {
            return this.revision;
        }

        public final byte[] getBytes() {
            return this.bytes;
        }

        public final int getKind() {
            return this.kind;
        }

        public final String getMessage() {
            return this.message;
        }

        public final long getSequence() {
            return this.sequence;
        }

        public final long getSource() {
            return this.source;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final AutoDiscardController getAuto() {
        return (AutoDiscardController) this.auto.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit auto_delegate$lambda$5$lambda$0(AiOverlayService aiOverlayService, String str) throws JSONException {
        Intrinsics.checkNotNullParameter(str, "message");
        List listSplit$default = StringsKt.split$default(str, new char[]{' '}, false, 2, 2, (Object) null);
        DiagnosticsStore diagnosticsStore = DiagnosticsStore.INSTANCE;
        AiOverlayService aiOverlayService2 = aiOverlayService;
        String strRemoveSuffix = StringsKt.removeSuffix((String) listSplit$default.get(0), ":");
        JSONObject jSONObject = new JSONObject();
        String str2 = (String) CollectionsKt.getOrNull(listSplit$default, 1);
        if (str2 == null) {
            str2 = "";
        }
        JSONObject jSONObjectPut = jSONObject.put("reason", str2);
        Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
        diagnosticsStore.appendAssistant(aiOverlayService2, "INFO", "assistant.autoplay", strRemoveSuffix, jSONObjectPut);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final long auto_delegate$lambda$5$lambda$1(AiOverlayService aiOverlayService) {
        return AutoDelaySettings.INSTANCE.read(aiOverlayService).randomDelayMs();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int auto_delegate$lambda$5$lambda$4(AiOverlayService aiOverlayService) {
        return RandomnessSettings.INSTANCE.read(aiOverlayService);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final AutoDiscardController auto_delegate$lambda$5(final AiOverlayService aiOverlayService) {
        return new AutoDiscardController(new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.AiOverlayService$$ExternalSyntheticLambda14
            public final Object invoke(Object obj) {
                return AiOverlayService.auto_delegate$lambda$5$lambda$0(this.f$0, (String) obj);
            }
        }, null, new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiOverlayService$$ExternalSyntheticLambda15
            public final Object invoke() {
                return Long.valueOf(AiOverlayService.auto_delegate$lambda$5$lambda$1(this.f$0));
            }
        }, aiOverlayService.getSharedPreferences(MODE_PREFS, 0).getBoolean("enabled", false), new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.AiOverlayService$$ExternalSyntheticLambda16
            public final Object invoke(Object obj) {
                return AiOverlayService.auto_delegate$lambda$5$lambda$2(this.f$0, ((Boolean) obj).booleanValue());
            }
        }, new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.AiOverlayService$$ExternalSyntheticLambda17
            public final Object invoke(Object obj) {
                return AiOverlayService.auto_delegate$lambda$5$lambda$3(this.f$0, (AutoDiscardEvent) obj);
            }
        }, new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiOverlayService$$ExternalSyntheticLambda18
            public final Object invoke() {
                return Integer.valueOf(AiOverlayService.auto_delegate$lambda$5$lambda$4(this.f$0));
            }
        }, null, 130, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit auto_delegate$lambda$5$lambda$2(AiOverlayService aiOverlayService, boolean z) {
        aiOverlayService.getSharedPreferences(MODE_PREFS, 0).edit().putBoolean("enabled", z).commit();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit auto_delegate$lambda$5$lambda$3(AiOverlayService aiOverlayService, AutoDiscardEvent autoDiscardEvent) {
        Intrinsics.checkNotNullParameter(autoDiscardEvent, "item");
        DiagnosticsStore.INSTANCE.appendAutoplay(aiOverlayService, autoDiscardEvent.getCode(), autoDiscardEvent.getStage(), autoDiscardEvent.getDetail(), (480 & 16) != 0 ? "" : autoDiscardEvent.getAckId(), (480 & 32) != 0 ? null : null, (480 & 64) != 0 ? null : null, (480 & 128) != 0 ? null : null, (480 & 256) != 0 ? 0 : 0);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateRecommendationPanel() throws JSONException {
        Object objM3584constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            AiOverlayService aiOverlayService = this;
            renderRecommendationPanel();
            objM3584constructorimpl = Result.m3584constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        Throwable thM3587exceptionOrNullimpl = Result.m3587exceptionOrNullimpl(objM3584constructorimpl);
        if (thM3587exceptionOrNullimpl != null) {
            JSONObject jSONObjectPut = new JSONObject().put("error", thM3587exceptionOrNullimpl.getClass().getSimpleName());
            Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
            DiagnosticsStore.INSTANCE.appendAssistant(this, "WARN", "assistant.service", "RECOMMENDATION_PANEL_UPDATE_FAILED", jSONObjectPut);
        }
    }

    private final void renderRecommendationPanel() throws JSONException {
        RecommendationPanelOverlay recommendationPanelOverlay = this.recommendationPanel;
        if (recommendationPanelOverlay == null) {
            return;
        }
        String str = hintResult;
        AiOverlayService aiOverlayService = this;
        boolean z = RecommendationPanelSettings.read(aiOverlayService);
        String strCurrentTag = InGameLocalizer.currentTag(aiOverlayService);
        if (strCurrentTag != null) {
            RecommendationPanelOverlay.setLanguageTag$default(recommendationPanelOverlay, strCurrentTag, false, 2, null);
        }
        if (Intrinsics.areEqual(str, this.previousPanelResult) && z == this.previousPanelEnabled) {
            return;
        }
        String str2 = !StringsKt.isBlank(str) ? str : null;
        recommendationPanelOverlay.update(str2 != null ? new JSONObject(str2) : null, z);
        this.previousPanelResult = str;
        this.previousPanelEnabled = z;
    }

    private final void refreshLanguage() throws JSONException {
        Object objM3584constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            AiOverlayService aiOverlayService = this;
            UiLanguage.refresh(this);
            objM3584constructorimpl = Result.m3584constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        Throwable thM3587exceptionOrNullimpl = Result.m3587exceptionOrNullimpl(objM3584constructorimpl);
        if (thM3587exceptionOrNullimpl != null) {
            JSONObject jSONObjectPut = new JSONObject().put("error", thM3587exceptionOrNullimpl.getClass().getSimpleName());
            Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
            DiagnosticsStore.INSTANCE.appendAssistant(this, "WARN", "assistant.service", "UI_LANGUAGE_REFRESH_FAILED", jSONObjectPut);
        }
    }

    @Override // android.app.Service
    public void onCreate() throws JSONException {
        super.onCreate();
        instance = this;
        startCore();
    }

    private final Notification assistantNotification(ManagerLanguage language) {
        ((NotificationManager) getSystemService(NotificationManager.class)).createNotificationChannel(new NotificationChannel("local-ai", ManagerLanguageKt.tr(language, "本地牌局助手", "Local game assistant", "ローカル対局アシスト"), 2));
        AiOverlayService aiOverlayService = this;
        PendingIntent activity = PendingIntent.getActivity(aiOverlayService, 0, new Intent(aiOverlayService, (Class<?>) MainActivity.class), 201326592);
        Notification notificationBuild = new NotificationCompat.Builder(aiOverlayService, "local-ai").setSmallIcon(R.drawable.ic_dialog_info).setContentTitle(ManagerLanguageKt.tr(language, "雀魂本地助手已开启", "Majsoul local assistant is running", "雀魂ローカルアシスト実行中")).setContentText(ManagerLanguageKt.tr(language, "手机本地分析 · 点击返回管理 · 可随时停止", "On-device analysis · Tap to manage · Stop anytime", "端末内で分析 · タップして管理 · いつでも停止可能")).setContentIntent(activity).setOngoing(true).addAction(0, ManagerLanguageKt.tr(language, "停止助手", "Stop assistant", "アシストを停止"), PendingIntent.getService(aiOverlayService, 1, new Intent(aiOverlayService, (Class<?>) AiOverlayService.class).setAction(STOP), 201326592)).build();
        Intrinsics.checkNotNullExpressionValue(notificationBuild, "build(...)");
        return notificationBuild;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void refreshNotificationLanguage() {
        ManagerLanguage current;
        if (this.foregroundReady.get() && (current = ManagerLanguageState.INSTANCE.getCurrent()) != this.notificationLanguage) {
            try {
                Result.Companion companion = Result.INSTANCE;
                AiOverlayService aiOverlayService = this;
                ((NotificationManager) getSystemService(NotificationManager.class)).notify(105, assistantNotification(current));
                this.notificationLanguage = current;
                Result.m3584constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m3584constructorimpl(ResultKt.createFailure(th));
            }
        }
    }

    private final boolean promoteForeground() throws JSONException {
        refreshLanguage();
        ManagerLanguage current = ManagerLanguageState.INSTANCE.getCurrent();
        try {
            startForeground(105, assistantNotification(current));
            this.notificationLanguage = current;
            AiStatus.INSTANCE.setStartBlocked$MajsoulHookProbe_arm64Release(null);
            this.foregroundReady.set(true);
            return true;
        } catch (RuntimeException e) {
            this.foregroundReady.set(false);
            AiStatus.INSTANCE.setStartBlocked$MajsoulHookProbe_arm64Release(e.getClass().getSimpleName());
            JSONObject jSONObjectPut = new JSONObject().put("reason", e.getClass().getSimpleName());
            Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
            DiagnosticsStore.INSTANCE.appendAssistant(this, "WARN", "assistant.service", "FOREGROUND_START_REFUSED", jSONObjectPut);
            stopSelf();
            return false;
        }
    }

    private final void startCore() throws JSONException {
        if (TimedLockSettings.INSTANCE.isExecuting() || this.timedShutdown.get() || !this.alive.compareAndSet(false, true)) {
            return;
        }
        getAuto().isEnabled();
        AiOverlayService aiOverlayService = this;
        AutoRematchSettings.INSTANCE.publish(aiOverlayService);
        OnnxModelStore.INSTANCE.initialize(aiOverlayService);
        DiagnosticsStore.appendAssistant$default(DiagnosticsStore.INSTANCE, aiOverlayService, "INFO", "assistant.service", "SERVICE_STARTED", null, 16, null);
        GeometryTrace.INSTANCE.bind(aiOverlayService);
        AssistantDisplayMode assistantDisplayMode = AssistantDisplayModeSettings.INSTANCE.read(aiOverlayService);
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        this.runStartedAt = jElapsedRealtime;
        DisplayRunSnapshot displayRunSnapshotStart = AssistantDisplayRun.INSTANCE.start(assistantDisplayMode, jElapsedRealtime, String.valueOf(this.runNonce.incrementAndGet()));
        DiagnosticsStore diagnosticsStore = DiagnosticsStore.INSTANCE;
        JSONObject jSONObjectPut = new JSONObject().put("mode", displayRunSnapshotStart.getMode().getWire()).put("overlayPermission", Settings.canDrawOverlays(aiOverlayService)).put("selected", assistantDisplayMode.getWire());
        Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
        diagnosticsStore.appendAssistant(aiOverlayService, "INFO", "assistant.display", "RUN_MODE", jSONObjectPut);
        applyOverlaySurface();
        this.main.post(this.autoUiTick);
        final long j = this.runNonce.get();
        Thread thread = new Thread(new Runnable() { // from class: com.yefeng.majmax.hookprobe.manager.AiOverlayService$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                AiOverlayService.startCore$lambda$15(this.f$0, j);
            }
        }, "majmax-ai-engine");
        thread.start();
        this.worker = thread;
        Thread thread2 = new Thread(new Runnable() { // from class: com.yefeng.majmax.hookprobe.manager.AiOverlayService$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() throws Throwable {
                this.f$0.listen(j);
            }
        }, "majmax-ai-reader");
        thread2.start();
        this.reader = thread2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startCore$lambda$15(AiOverlayService aiOverlayService, long j) {
        synchronized (engineLock) {
            if (aiOverlayService.alive.get() && aiOverlayService.runNonce.get() == j) {
                aiOverlayService.consume(j);
            }
            Unit unit = Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void applyOverlaySurface() throws JSONException {
        Object objM3584constructorimpl;
        Object objM3584constructorimpl2;
        Object objM3584constructorimpl3;
        Object objM3584constructorimpl4;
        DisplayRunSnapshot current = AssistantDisplayRun.INSTANCE.getCurrent();
        if (current != null && current.getMode() == AssistantDisplayMode.OVERLAY) {
            AiOverlayService aiOverlayService = this;
            if (!Settings.canDrawOverlays(aiOverlayService)) {
                releaseOverlayWindows();
                recordOverlayError("overlay_permission_missing");
                return;
            }
            boolean z = this.overlay != null;
            boolean z2 = this.badges != null;
            RecommendationPanelOverlay recommendationPanelOverlay = this.recommendationPanel;
            boolean z3 = recommendationPanelOverlay != null;
            if (recommendationPanelOverlay == null) {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    AiOverlayService aiOverlayService2 = this;
                    objM3584constructorimpl = Result.m3584constructorimpl(new RecommendationPanelOverlay(this, null, 2, null));
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
                }
                if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
                    objM3584constructorimpl = null;
                }
                RecommendationPanelOverlay recommendationPanelOverlay2 = (RecommendationPanelOverlay) objM3584constructorimpl;
                if (recommendationPanelOverlay2 == null) {
                    failOverlayWindows$default(this, "recommendation_panel_failed", null, null, 6, null);
                    return;
                } else {
                    this.recommendationPanel = recommendationPanelOverlay2;
                    this.previousPanelResult = null;
                    this.previousPanelEnabled = true;
                }
            }
            if (this.overlay == null) {
                try {
                    Result.Companion companion3 = Result.INSTANCE;
                    AiOverlayService aiOverlayService3 = this;
                    objM3584constructorimpl2 = Result.m3584constructorimpl(new AiFloatingWindow(this, new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiOverlayService$$ExternalSyntheticLambda20
                        public final Object invoke() {
                            return AiOverlayService.applyOverlaySurface$lambda$24$lambda$20(this.f$0);
                        }
                    }, new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiOverlayService$$ExternalSyntheticLambda21
                        public final Object invoke() {
                            return AiOverlayService.applyOverlaySurface$lambda$24$lambda$21(this.f$0);
                        }
                    }, new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.AiOverlayService$$ExternalSyntheticLambda1
                        public final Object invoke(Object obj) {
                            return AiOverlayService.applyOverlaySurface$lambda$24$lambda$22(((Boolean) obj).booleanValue());
                        }
                    }, new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiOverlayService$$ExternalSyntheticLambda2
                        public final Object invoke() {
                            return AiOverlayService.applyOverlaySurface$lambda$24$lambda$23();
                        }
                    }));
                } catch (Throwable th2) {
                    Result.Companion companion4 = Result.INSTANCE;
                    objM3584constructorimpl2 = Result.m3584constructorimpl(ResultKt.createFailure(th2));
                }
                if (Result.m3590isFailureimpl(objM3584constructorimpl2)) {
                    objM3584constructorimpl2 = null;
                }
                AiFloatingWindow aiFloatingWindow = (AiFloatingWindow) objM3584constructorimpl2;
                if (aiFloatingWindow == null) {
                    failOverlayWindows$default(this, "floating_window_failed", "LEGACY_OVERLAY_UNAVAILABLE", null, 4, null);
                    return;
                }
                try {
                    aiFloatingWindow.show();
                    this.overlay = aiFloatingWindow;
                } catch (Throwable th3) {
                    try {
                        Result.Companion companion5 = Result.INSTANCE;
                        aiFloatingWindow.close();
                        Result.m3584constructorimpl(Unit.INSTANCE);
                    } catch (Throwable th4) {
                        Result.Companion companion6 = Result.INSTANCE;
                        Result.m3584constructorimpl(ResultKt.createFailure(th4));
                    }
                    failOverlayWindows("floating_window_failed", "LEGACY_OVERLAY_UNAVAILABLE", th3);
                    return;
                }
            }
            if (this.badges == null) {
                try {
                    Result.Companion companion7 = Result.INSTANCE;
                    AiOverlayService aiOverlayService4 = this;
                    objM3584constructorimpl3 = Result.m3584constructorimpl(new TileBadgeOverlay(this, null, 2, null));
                } catch (Throwable th5) {
                    Result.Companion companion8 = Result.INSTANCE;
                    objM3584constructorimpl3 = Result.m3584constructorimpl(ResultKt.createFailure(th5));
                }
                if (Result.m3590isFailureimpl(objM3584constructorimpl3)) {
                    objM3584constructorimpl3 = null;
                }
                TileBadgeOverlay tileBadgeOverlay = (TileBadgeOverlay) objM3584constructorimpl3;
                if (tileBadgeOverlay == null) {
                    failOverlayWindows$default(this, "badge_overlay_failed", "BADGE_OVERLAY_UNAVAILABLE", null, 4, null);
                    return;
                }
                try {
                    tileBadgeOverlay.show();
                    this.badges = tileBadgeOverlay;
                } catch (Throwable th6) {
                    try {
                        Result.Companion companion9 = Result.INSTANCE;
                        tileBadgeOverlay.close();
                        Result.m3584constructorimpl(Unit.INSTANCE);
                    } catch (Throwable th7) {
                        Result.Companion companion10 = Result.INSTANCE;
                        Result.m3584constructorimpl(ResultKt.createFailure(th7));
                    }
                    failOverlayWindows("badge_overlay_failed", "BADGE_OVERLAY_UNAVAILABLE", th6);
                    return;
                }
            }
            if (!Settings.canDrawOverlays(aiOverlayService) || this.overlay == null || this.badges == null || this.recommendationPanel == null) {
                failOverlayWindows$default(this, !Settings.canDrawOverlays(aiOverlayService) ? "overlay_permission_missing" : "badge_overlay_failed", null, null, 6, null);
                return;
            }
            try {
                Result.Companion companion11 = Result.INSTANCE;
                AiOverlayService aiOverlayService5 = this;
                renderRecommendationPanel();
                objM3584constructorimpl4 = Result.m3584constructorimpl(Unit.INSTANCE);
            } catch (Throwable th8) {
                Result.Companion companion12 = Result.INSTANCE;
                objM3584constructorimpl4 = Result.m3584constructorimpl(ResultKt.createFailure(th8));
            }
            Throwable thM3587exceptionOrNullimpl = Result.m3587exceptionOrNullimpl(objM3584constructorimpl4);
            if (thM3587exceptionOrNullimpl != null) {
                failOverlayWindows("recommendation_panel_failed", "RECOMMENDATION_PANEL_UNAVAILABLE", thM3587exceptionOrNullimpl);
                return;
            }
            DisplayRunSnapshot current2 = AssistantDisplayRun.INSTANCE.getCurrent();
            if ((current2 != null ? current2.getOverlayError() : null) != null) {
                AssistantDisplayRun.INSTANCE.clearOverlayError();
                DiagnosticsStore diagnosticsStore = DiagnosticsStore.INSTANCE;
                JSONObject jSONObjectPut = new JSONObject().put("mode", current.getMode().getWire());
                Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
                diagnosticsStore.appendAssistant(aiOverlayService, "INFO", "assistant.display", "OVERLAY_RECOVERED", jSONObjectPut);
            }
            if (!z || !z2 || !z3) {
                DiagnosticsStore diagnosticsStore2 = DiagnosticsStore.INSTANCE;
                JSONObject jSONObjectPut2 = new JSONObject().put("mode", current.getMode().getWire()).put("floating", this.overlay != null).put("badge", this.badges != null).put("panel", this.recommendationPanel != null).put("nonce", current.getNonce());
                Intrinsics.checkNotNullExpressionValue(jSONObjectPut2, "put(...)");
                diagnosticsStore2.appendAssistant(aiOverlayService, "INFO", "assistant.display", "OVERLAY_SHOWN", jSONObjectPut2);
            }
            if (z && z2) {
                return;
            }
            replayHintSurface();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit applyOverlaySurface$lambda$24$lambda$20(AiOverlayService aiOverlayService) {
        INSTANCE.stop(aiOverlayService);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit applyOverlaySurface$lambda$24$lambda$21(AiOverlayService aiOverlayService) {
        aiOverlayService.getAuto().toggle();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Boolean applyOverlaySurface$lambda$24$lambda$22(boolean z) {
        return INSTANCE.setRematchEnabled$MajsoulHookProbe_arm64Release(z);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final RematchState applyOverlaySurface$lambda$24$lambda$23() {
        return INSTANCE.rematchState();
    }

    static /* synthetic */ void failOverlayWindows$default(AiOverlayService aiOverlayService, String str, String str2, Throwable th, int i, Object obj) throws JSONException {
        if ((i & 2) != 0) {
            str2 = null;
        }
        if ((i & 4) != 0) {
            th = null;
        }
        aiOverlayService.failOverlayWindows(str, str2, th);
    }

    private final void failOverlayWindows(String reason, String diagnostic, Throwable cause) throws JSONException {
        String simpleName;
        Class<?> cls;
        releaseOverlayWindows();
        recordOverlayError(reason);
        if (diagnostic != null) {
            DiagnosticsStore diagnosticsStore = DiagnosticsStore.INSTANCE;
            AiOverlayService aiOverlayService = this;
            JSONObject jSONObjectPut = new JSONObject().put("reason", reason);
            if (cause == null || (cls = cause.getClass()) == null || (simpleName = cls.getSimpleName()) == null) {
                simpleName = "";
            }
            JSONObject jSONObjectPut2 = jSONObjectPut.put("error", simpleName);
            Intrinsics.checkNotNullExpressionValue(jSONObjectPut2, "put(...)");
            diagnosticsStore.appendAssistant(aiOverlayService, "WARN", "assistant.service", diagnostic, jSONObjectPut2);
        }
    }

    private final void releaseOverlayWindows() {
        RecommendationPanelOverlay recommendationPanelOverlay = this.recommendationPanel;
        if (recommendationPanelOverlay != null) {
            recommendationPanelOverlay.close();
        }
        this.recommendationPanel = null;
        this.previousPanelResult = null;
        this.previousPanelEnabled = true;
        AiFloatingWindow aiFloatingWindow = this.overlay;
        if (aiFloatingWindow != null) {
            aiFloatingWindow.close();
        }
        this.overlay = null;
        TileBadgeOverlay tileBadgeOverlay = this.badges;
        if (tileBadgeOverlay != null) {
            tileBadgeOverlay.close();
        }
        this.badges = null;
    }

    private final void recordOverlayError(String reason) throws JSONException {
        DisplayRunSnapshot current = AssistantDisplayRun.INSTANCE.getCurrent();
        if (current == null || Intrinsics.areEqual(current.getOverlayError(), reason)) {
            return;
        }
        AssistantDisplayRun.INSTANCE.noteOverlayError(reason);
        JSONObject jSONObjectPut = new JSONObject().put("mode", current.getMode().getWire()).put("reason", reason).put("nonce", current.getNonce());
        Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
        DiagnosticsStore.INSTANCE.appendAssistant(this, "WARN", "assistant.display", "OVERLAY_UNAVAILABLE", jSONObjectPut);
    }

    private final void replayHintSurface() throws JSONException {
        Object objM3584constructorimpl;
        Object objM3584constructorimpl2;
        Object objM3584constructorimpl3;
        Object objM3584constructorimpl4;
        updateRecommendationPanel();
        AiFloatingWindow aiFloatingWindow = this.overlay;
        if (aiFloatingWindow != null && !StringsKt.isBlank(fullResult)) {
            try {
                Result.Companion companion = Result.INSTANCE;
                AiOverlayService aiOverlayService = this;
                aiFloatingWindow.update(new JSONObject(fullResult));
                objM3584constructorimpl4 = Result.m3584constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM3584constructorimpl4 = Result.m3584constructorimpl(ResultKt.createFailure(th));
            }
            if (Result.m3587exceptionOrNullimpl(objM3584constructorimpl4) != null) {
                DiagnosticsStore.appendAssistant$default(DiagnosticsStore.INSTANCE, this, "WARN", "assistant.service", "REPLAY_FLOATING_FAILED", null, 16, null);
            }
        }
        TileBadgeOverlay tileBadgeOverlay = this.badges;
        if (tileBadgeOverlay != null) {
            if (!StringsKt.isBlank(hintCoords)) {
                try {
                    Result.Companion companion3 = Result.INSTANCE;
                    AiOverlayService aiOverlayService2 = this;
                    tileBadgeOverlay.updateHookedCoords(new JSONArray(hintCoords), hintSourceW, hintSourceH);
                    objM3584constructorimpl = Result.m3584constructorimpl(Unit.INSTANCE);
                } catch (Throwable th2) {
                    Result.Companion companion4 = Result.INSTANCE;
                    objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th2));
                }
                if (Result.m3587exceptionOrNullimpl(objM3584constructorimpl) != null) {
                    GeometryTrace.INSTANCE.note("REPLAY_COORDS", "reason=apply_failed");
                }
            }
            if (!StringsKt.isBlank(hintButtons)) {
                try {
                    Result.Companion companion5 = Result.INSTANCE;
                    AiOverlayService aiOverlayService3 = this;
                    tileBadgeOverlay.updateHookedButtons(new JSONArray(hintButtons), hintButtonSourceW, hintButtonSourceH);
                    objM3584constructorimpl2 = Result.m3584constructorimpl(Unit.INSTANCE);
                } catch (Throwable th3) {
                    Result.Companion companion6 = Result.INSTANCE;
                    objM3584constructorimpl2 = Result.m3584constructorimpl(ResultKt.createFailure(th3));
                }
                if (Result.m3587exceptionOrNullimpl(objM3584constructorimpl2) != null) {
                    GeometryTrace.INSTANCE.note("REPLAY_BUTTONS", "reason=apply_failed");
                }
            }
            if (StringsKt.isBlank(hintResult)) {
                return;
            }
            try {
                Result.Companion companion7 = Result.INSTANCE;
                AiOverlayService aiOverlayService4 = this;
                tileBadgeOverlay.update(new JSONObject(hintResult));
                objM3584constructorimpl3 = Result.m3584constructorimpl(Unit.INSTANCE);
            } catch (Throwable th4) {
                Result.Companion companion8 = Result.INSTANCE;
                objM3584constructorimpl3 = Result.m3584constructorimpl(ResultKt.createFailure(th4));
            }
            if (Result.m3587exceptionOrNullimpl(objM3584constructorimpl3) != null) {
                GeometryTrace.INSTANCE.note("REPLAY_RESULT", "reason=apply_failed");
            }
        }
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int flags, int startId) throws JSONException {
        Unit unit;
        if (Intrinsics.areEqual(intent != null ? intent.getAction() : null, STOP)) {
            INSTANCE.stop(this);
            return 2;
        }
        if (!promoteForeground()) {
            return 2;
        }
        if (Intrinsics.areEqual(intent != null ? intent.getAction() : null, TIMED_FINISH) || this.timedShutdown.get()) {
            return 2;
        }
        startCore();
        this.demoMode.set(Intrinsics.areEqual(intent != null ? intent.getAction() : null, DEMO));
        if (this.demoMode.get()) {
            TimedLockSettings.INSTANCE.serviceStopped();
            getAuto().pause("模型自检中，无人值守模式已关闭");
        }
        DiagnosticsAccess.grantToGame$default(DiagnosticsAccess.INSTANCE, this, null, 2, null);
        reset(this.demoMode.get() ? "正在加载本地模型自检…" : "等待游戏连接，请先开启助手再进入牌局");
        if (this.demoMode.get()) {
            this.queue.offer(new Packet(this.epoch.get(), this.revision.incrementAndGet(), 0L, 5, null, null, 0L, 0L, 244, null));
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            AiOverlayService aiOverlayService = this;
            Socket socket = this.client;
            if (socket != null) {
                socket.close();
                unit = Unit.INSTANCE;
            } else {
                unit = null;
            }
            Result.m3584constructorimpl(unit);
            return 1;
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m3584constructorimpl(ResultKt.createFailure(th));
            return 1;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String pollAuto(String acks) throws JSONException {
        JSONObject jSONObjectPut;
        boolean z = false;
        if (acks != null && StringsKt.contains$default(acks, "\"hand_coords\"", false, 2, (Object) null)) {
            parseHandCoords(acks);
        }
        if (acks != null && StringsKt.contains$default(acks, "\"hand_geometry\"", false, 2, (Object) null)) {
            parseHandGeometry(acks);
        }
        if (acks != null && StringsKt.contains$default(acks, "\"button_coords\"", false, 2, (Object) null)) {
            parseButtonCoords(acks);
        }
        if (acks != null && StringsKt.contains$default(acks, "rematch_", false, 2, (Object) null)) {
            noteRematchAcks(acks);
        }
        if (!this.demoMode.get() && !this.timedShutdown.get()) {
            noteTimedLockSettlement(acks);
        }
        String strPoll = getAuto().poll(acks);
        AiOverlayService aiOverlayService = this;
        AutoDelayRange autoDelayRange = AutoDelaySettings.INSTANCE.read(aiOverlayService);
        if (strPoll == null || this.demoMode.get()) {
            JSONObject jSONObjectPut2 = new JSONObject().put("control", "mode");
            if (getAuto().isEnabled() && !this.demoMode.get()) {
                z = true;
            }
            jSONObjectPut = jSONObjectPut2.put("enabled", z).put("resync", getAuto().needsSync()).put("nonce", SystemClock.elapsedRealtime());
        } else {
            jSONObjectPut = new JSONObject(strPoll).put(MODE_PREFS, true);
        }
        jSONObjectPut.put("delayMinMs", autoDelayRange.getMinTenths() * 100).put("delayMaxMs", autoDelayRange.getMaxTenths() * 100).put("autoRematch", autoRematchWanted()).put("geometryRevision", this.captureLease.geometryRevision());
        TimedLockSettings timedLockSettings = TimedLockSettings.INSTANCE;
        Intrinsics.checkNotNull(jSONObjectPut);
        String string = timedLockSettings.heartbeat(aiOverlayService, jSONObjectPut).toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return string;
    }

    private final void noteTimedLockSettlement(String acks) throws JSONException {
        Object objM3584constructorimpl;
        if (acks != null) {
            if (StringsKt.contains$default(acks, "timed_lock_settlement", false, 2, (Object) null)) {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    AiOverlayService aiOverlayService = this;
                    JSONArray jSONArray = new JSONArray(acks);
                    int length = jSONArray.length();
                    for (int i = 0; i < length; i++) {
                        JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
                        if (jSONObjectOptJSONObject != null && Intrinsics.areEqual(jSONObjectOptJSONObject.optString("state"), "timed_lock_settlement")) {
                            final String strOptString = jSONObjectOptJSONObject.optString("id");
                            String strOptString2 = jSONObjectOptJSONObject.optString("reason");
                            Intrinsics.checkNotNull(strOptString);
                            Intrinsics.checkNotNull(strOptString2);
                            if (TimedLockSettings.INSTANCE.claimExit(this, strOptString, strOptString2, Binder.getCallingPid())) {
                                this.timedShutdown.set(true);
                                new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: com.yefeng.majmax.hookprobe.manager.AiOverlayService$$ExternalSyntheticLambda9
                                    @Override // java.lang.Runnable
                                    public final void run() {
                                        AiOverlayService.noteTimedLockSettlement$lambda$39$lambda$38(this.f$0, strOptString);
                                    }
                                });
                                break;
                            }
                        }
                    }
                    objM3584constructorimpl = Result.m3584constructorimpl(Unit.INSTANCE);
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
                }
                if (Result.m3587exceptionOrNullimpl(objM3584constructorimpl) != null) {
                    GeometryTrace.INSTANCE.note("TIMED_LOCK_ACK", "reason=decode_failed");
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void noteTimedLockSettlement$lambda$39$lambda$38(AiOverlayService aiOverlayService, String str) {
        Intrinsics.checkNotNull(str);
        aiOverlayService.performTimedShutdown(str);
    }

    private final void performTimedShutdown(final String id) {
        final Context applicationContext = getApplicationContext();
        AutoRematchSettings autoRematchSettings = AutoRematchSettings.INSTANCE;
        Intrinsics.checkNotNull(applicationContext);
        autoRematchSettings.save(applicationContext, false);
        getAuto().pause("定时时间已到，正在退出雀魂，随后等待系统自动息屏");
        getSharedPreferences(MODE_PREFS, 0).edit().putBoolean("enabled", false).commit();
        SharedPreferences sharedPreferences = getSharedPreferences("host_binding", 0);
        sharedPreferences.edit().putString("stopped_session", sharedPreferences.getString("active_session", null)).commit();
        try {
            Result.Companion companion = Result.INSTANCE;
            AiOverlayService aiOverlayService = this;
            ContextCompat.startForegroundService(this, new Intent(this, (Class<?>) AiOverlayService.class).setAction(TIMED_FINISH));
            Result.m3584constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        HostBindingService.INSTANCE.manualStop();
        DiagnosticsStore.appendAssistant$default(DiagnosticsStore.INSTANCE, applicationContext, "INFO", "assistant.service", "TIMED_LOCK_SETTLEMENT", null, 16, null);
        shutdownCore();
        final AtomicBoolean atomicBoolean = new AtomicBoolean(false);
        final Handler handler = new Handler(Looper.getMainLooper());
        final Function0 function0 = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiOverlayService$$ExternalSyntheticLambda7
            public final Object invoke() {
                return AiOverlayService.performTimedShutdown$lambda$46(handler, atomicBoolean, this, applicationContext);
            }
        };
        new Thread(new Runnable() { // from class: com.yefeng.majmax.hookprobe.manager.AiOverlayService$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                AiOverlayService.performTimedShutdown$lambda$50(this.f$0, applicationContext, id, function0, handler, atomicBoolean);
            }
        }, "majmax-timed-exit").start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit performTimedShutdown$lambda$46(final Handler handler, final AtomicBoolean atomicBoolean, final AiOverlayService aiOverlayService, final Context context) {
        handler.post(new Runnable() { // from class: com.yefeng.majmax.hookprobe.manager.AiOverlayService$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                AiOverlayService.performTimedShutdown$lambda$46$lambda$45(atomicBoolean, handler, aiOverlayService, context);
            }
        });
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void performTimedShutdown$lambda$46$lambda$45(AtomicBoolean atomicBoolean, Handler handler, AiOverlayService aiOverlayService, Context context) {
        if (atomicBoolean.compareAndSet(false, true)) {
            handler.removeCallbacksAndMessages(null);
            try {
                Result.Companion companion = Result.INSTANCE;
                TimedLockSettings timedLockSettings = TimedLockSettings.INSTANCE;
                Intrinsics.checkNotNull(context);
                TimedLockSnapshot timedLockSnapshotSnapshot = timedLockSettings.snapshot(context);
                DiagnosticsStore diagnosticsStore = DiagnosticsStore.INSTANCE;
                String str = Intrinsics.areEqual(timedLockSnapshotSnapshot.getPhase(), "done") ? "INFO" : "WARN";
                String str2 = Intrinsics.areEqual(timedLockSnapshotSnapshot.getPhase(), "done") ? "TIMED_EXIT_ACCEPTED" : "TIMED_EXIT_FAILED";
                JSONObject jSONObjectPut = new JSONObject().put("reason", StringsKt.take(timedLockSnapshotSnapshot.getMessage(), 120));
                Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
                diagnosticsStore.appendAssistant(context, str, "assistant.service", str2, jSONObjectPut);
                Result.m3584constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m3584constructorimpl(ResultKt.createFailure(th));
            }
            try {
                Result.Companion companion3 = Result.INSTANCE;
                AssistLaunch.INSTANCE.releaseForTimedLock$MajsoulHookProbe_arm64Release();
                Result.m3584constructorimpl(Unit.INSTANCE);
            } catch (Throwable th2) {
                Result.Companion companion4 = Result.INSTANCE;
                Result.m3584constructorimpl(ResultKt.createFailure(th2));
            }
            try {
                Result.Companion companion5 = Result.INSTANCE;
                aiOverlayService.stopForeground(1);
                Result.m3584constructorimpl(Unit.INSTANCE);
            } catch (Throwable th3) {
                Result.Companion companion6 = Result.INSTANCE;
                Result.m3584constructorimpl(ResultKt.createFailure(th3));
            }
            aiOverlayService.stopSelf();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void performTimedShutdown$lambda$50(AiOverlayService aiOverlayService, final Context context, String str, final Function0 function0, final Handler handler, final AtomicBoolean atomicBoolean) {
        try {
            Thread thread = aiOverlayService.worker;
            if (thread != null) {
                thread.join(15000L);
            }
            if (thread != null && thread.isAlive()) {
                TimedLockSettings timedLockSettings = TimedLockSettings.INSTANCE;
                Intrinsics.checkNotNull(context);
                timedLockSettings.complete(context, str, false, "推理线程未能释放，已停止助手；请手动退出雀魂");
                function0.invoke();
                return;
            }
            TimedLockSettings timedLockSettings2 = TimedLockSettings.INSTANCE;
            Intrinsics.checkNotNull(context);
            if (timedLockSettings2.prepareExit(context, str, function0)) {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    DiagnosticsStore.appendAssistant$default(DiagnosticsStore.INSTANCE, context, "INFO", "assistant.service", "TIMED_EXIT_READY", null, 16, null);
                    Result.m3584constructorimpl(Unit.INSTANCE);
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    Result.m3584constructorimpl(ResultKt.createFailure(th));
                }
                handler.post(new Runnable() { // from class: com.yefeng.majmax.hookprobe.manager.AiOverlayService$$ExternalSyntheticLambda11
                    @Override // java.lang.Runnable
                    public final void run() {
                        AiOverlayService.performTimedShutdown$lambda$50$lambda$49(atomicBoolean, handler, context, function0);
                    }
                });
                return;
            }
            TimedLockSettings.INSTANCE.complete(context, str, false, "退出请求已失效，请手动退出雀魂");
            function0.invoke();
        } catch (Exception unused) {
            TimedLockSettings timedLockSettings3 = TimedLockSettings.INSTANCE;
            Intrinsics.checkNotNull(context);
            timedLockSettings3.complete(context, str, false, "退出执行中断，请手动退出雀魂");
            function0.invoke();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void performTimedShutdown$lambda$50$lambda$49(AtomicBoolean atomicBoolean, Handler handler, final Context context, final Function0 function0) {
        if (atomicBoolean.get()) {
            return;
        }
        handler.postDelayed(new Runnable() { // from class: com.yefeng.majmax.hookprobe.manager.AiOverlayService$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                AiOverlayService.performTimedShutdown$lambda$50$lambda$49$lambda$48(context, function0);
            }
        }, 30100L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void performTimedShutdown$lambda$50$lambda$49$lambda$48(Context context, Function0 function0) {
        TimedLockSettings timedLockSettings = TimedLockSettings.INSTANCE;
        Intrinsics.checkNotNull(context);
        timedLockSettings.expireExitTicket(context);
        function0.invoke();
    }

    private final boolean autoRematchWanted() {
        if (!this.timedShutdown.get()) {
            AiOverlayService aiOverlayService = this;
            if (!TimedLockSettings.INSTANCE.blocksRematch(aiOverlayService) && AutoRematchSettings.INSTANCE.active(aiOverlayService, this.demoMode.get())) {
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private final void noteRematchAcks(String acks) throws JSONException {
        Object objM3584constructorimpl;
        String str;
        try {
            Result.Companion companion = Result.INSTANCE;
            AiOverlayService aiOverlayService = this;
            JSONArray jSONArray = new JSONArray(acks);
            int length = jSONArray.length();
            for (int i = 0; i < length; i++) {
                JSONObject jSONObject = jSONArray.getJSONObject(i);
                String strOptString = jSONObject.optString("state");
                if (strOptString != null) {
                    switch (strOptString.hashCode()) {
                        case -1930476099:
                            if (strOptString.equals("result_confirmed")) {
                                str = "RESULT_CONFIRMED";
                            }
                            break;
                        case -1870742415:
                            if (strOptString.equals("result_manual_cancel")) {
                                str = "RESULT_MANUAL_CANCEL";
                            }
                            break;
                        case -1757538391:
                            if (strOptString.equals("result_manual_confirm")) {
                                str = "RESULT_MANUAL_CONFIRM";
                            }
                            break;
                        case -1715146183:
                            if (strOptString.equals("result_confirmation_timeout")) {
                                str = "RESULT_CONFIRMATION_TIMEOUT";
                            }
                            break;
                        case -1532106800:
                            if (strOptString.equals("result_step_timeout")) {
                                str = "RESULT_STEP_TIMEOUT";
                            }
                            break;
                        case -1146495329:
                            if (strOptString.equals("result_failed")) {
                                str = "RESULT_FAILED";
                            }
                            break;
                        case -859839600:
                            if (strOptString.equals("result_paused")) {
                                str = "RESULT_PAUSED";
                            }
                            break;
                        case -210999189:
                            if (strOptString.equals("result_again_invoked")) {
                                str = "RESULT_AGAIN_INVOKED";
                            }
                            break;
                        case -92581246:
                            if (strOptString.equals("result_next_invoked")) {
                                str = "RESULT_NEXT_INVOKED";
                            }
                            break;
                        case 1558966212:
                            if (strOptString.equals("result_confirmation_invoked")) {
                                str = "RESULT_CONFIRMATION_INVOKED";
                            }
                            break;
                        default:
                            continue;
                    }
                    String str2 = str;
                    JSONObject jSONObject2 = new JSONObject();
                    String strOptString2 = jSONObject.optString("reason");
                    Intrinsics.checkNotNullExpressionValue(strOptString2, "optString(...)");
                    JSONObject jSONObjectPut = jSONObject2.put("reason", StringsKt.take(strOptString2, 120));
                    Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
                    DiagnosticsStore.INSTANCE.appendAssistant(this, "INFO", "assistant.rematch", str2, jSONObjectPut);
                }
            }
            objM3584constructorimpl = Result.m3584constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m3587exceptionOrNullimpl(objM3584constructorimpl) != null) {
            GeometryTrace.INSTANCE.note("REMATCH_ACK", "reason=decode_failed");
        }
    }

    private final void parseHandCoords(String acks) throws JSONException {
        Object objM3584constructorimpl;
        try {
            JSONArray jSONArray = new JSONArray(acks);
            int length = jSONArray.length();
            final JSONArray jSONArray2 = null;
            final int iOptInt = 0;
            final int iOptInt2 = 0;
            for (int i = 0; i < length; i++) {
                JSONObject jSONObject = jSONArray.getJSONObject(i);
                if (Intrinsics.areEqual(jSONObject.optString("state"), "hand_coords")) {
                    String strOptString = jSONObject.optString("reason");
                    Intrinsics.checkNotNull(strOptString);
                    if (!StringsKt.isBlank(strOptString)) {
                        try {
                            Result.Companion companion = Result.INSTANCE;
                            AiOverlayService aiOverlayService = this;
                            objM3584constructorimpl = Result.m3584constructorimpl(new JSONObject(strOptString));
                        } catch (Throwable th) {
                            Result.Companion companion2 = Result.INSTANCE;
                            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
                        }
                        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
                            objM3584constructorimpl = null;
                        }
                        JSONObject jSONObject2 = (JSONObject) objM3584constructorimpl;
                        if (jSONObject2 != null) {
                            iOptInt = jSONObject2.optInt("screenW", 0);
                            iOptInt2 = jSONObject2.optInt("screenH", 0);
                            jSONArray2 = jSONObject2.optJSONArray("coords");
                        } else {
                            jSONArray2 = new JSONArray(strOptString);
                        }
                    }
                }
            }
            if (jSONArray2 == null) {
                return;
            }
            String string = jSONArray2.toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            hintCoords = StringsKt.take(string, 16384);
            hintSourceW = iOptInt;
            hintSourceH = iOptInt2;
            final long generation = this.captureLease.snapshot().getGeneration();
            this.main.post(new Runnable() { // from class: com.yefeng.majmax.hookprobe.manager.AiOverlayService$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() throws JSONException {
                    AiOverlayService.parseHandCoords$lambda$56(this.f$0, generation, jSONArray2, iOptInt, iOptInt2);
                }
            });
        } catch (Throwable unused) {
            GeometryTrace.INSTANCE.note("HOOK_COORDS", "reason=decode_failed");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void parseHandCoords$lambda$56(AiOverlayService aiOverlayService, long j, JSONArray jSONArray, int i, int i2) throws JSONException {
        Object objM3584constructorimpl;
        Unit unit;
        if (aiOverlayService.alive.get() && aiOverlayService.captureLease.current(j)) {
            try {
                Result.Companion companion = Result.INSTANCE;
                TileBadgeOverlay tileBadgeOverlay = aiOverlayService.badges;
                if (tileBadgeOverlay != null) {
                    tileBadgeOverlay.updateHookedCoords(jSONArray, i, i2);
                    unit = Unit.INSTANCE;
                } else {
                    unit = null;
                }
                objM3584constructorimpl = Result.m3584constructorimpl(unit);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
            }
            if (Result.m3587exceptionOrNullimpl(objM3584constructorimpl) != null) {
                GeometryTrace.INSTANCE.note("HOOK_COORDS", "reason=apply_failed");
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:18:0x019a  */
    private final void parseHandGeometry(String acks) {
        Pair<Integer, Integer> pairDescribeGeometry;
        try {
            JSONArray jSONArray = new JSONArray(acks);
            int length = jSONArray.length();
            int i = 0;
            while (i < length) {
                JSONObject jSONObject = jSONArray.getJSONObject(i);
                if (Intrinsics.areEqual(jSONObject.optString("state"), "hand_geometry")) {
                    String strOptString = jSONObject.optString("reason");
                    Intrinsics.checkNotNull(strOptString);
                    if (!StringsKt.isBlank(strOptString)) {
                        JSONObject jSONObject2 = new JSONObject(strOptString);
                        TileBadgeOverlay tileBadgeOverlay = this.badges;
                        if (tileBadgeOverlay != null && (pairDescribeGeometry = tileBadgeOverlay.describeGeometry()) != null) {
                            int iIntValue = pairDescribeGeometry.component1().intValue();
                            int iIntValue2 = pairDescribeGeometry.component2().intValue();
                            String strOptString2 = jSONObject2.optString("cams");
                            GeometryTrace geometryTrace = GeometryTrace.INSTANCE;
                            int iOptInt = jSONObject2.optInt("screenW");
                            int iOptInt2 = jSONObject2.optInt("screenH");
                            int iOptInt3 = jSONObject2.optInt("handpai");
                            int iOptInt4 = jSONObject2.optInt("concealed");
                            int iOptInt5 = jSONObject2.optInt("open");
                            int iOptInt6 = jSONObject2.optInt("baida");
                            int iOptInt7 = jSONObject2.optInt("behind");
                            double dOptDouble = jSONObject2.optDouble("minNx", Double.NaN);
                            double dOptDouble2 = jSONObject2.optDouble("maxNx", Double.NaN);
                            double dOptDouble3 = jSONObject2.optDouble("minNy", Double.NaN);
                            double dOptDouble4 = jSONObject2.optDouble("maxNy", Double.NaN);
                            boolean zOptBoolean = jSONObject2.optBoolean("ortho");
                            String strOptString3 = jSONObject2.optString("cam");
                            Intrinsics.checkNotNull(strOptString2);
                            geometryTrace.note("GAME_GEOMETRY", "screenW=" + iOptInt + ";screenH=" + iOptInt2 + ";overlayW=" + iIntValue + ";overlayH=" + iIntValue2 + ";hand=" + iOptInt3 + ";views=" + iOptInt4 + ";open=" + iOptInt5 + ";baida=" + iOptInt6 + ";behind=" + iOptInt7 + ";minNx=" + dOptDouble + ";maxNx=" + dOptDouble2 + ";minNy=" + dOptDouble3 + ";maxNy=" + dOptDouble4 + ";ortho=" + (zOptBoolean ? 1 : 0) + ";cam=" + strOptString3 + (!StringsKt.isBlank(strOptString2) ? ";cams=" + strOptString2 : ""));
                        }
                    }
                }
                i++;
                length = length;
                jSONArray = jSONArray;
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX WARN: Code duplicated, block: B:30:0x0086  */
    private final void parseButtonCoords(String acks) throws JSONException {
        Object objM3584constructorimpl;
        try {
            JSONArray jSONArray = new JSONArray(acks);
            int length = jSONArray.length();
            final JSONArray jSONArray2 = null;
            final int iOptInt = 0;
            final int iOptInt2 = 0;
            for (int i = 0; i < length; i++) {
                JSONObject jSONObject = jSONArray.getJSONObject(i);
                if (Intrinsics.areEqual(jSONObject.optString("state"), "button_coords")) {
                    String strOptString = jSONObject.optString("reason");
                    Intrinsics.checkNotNull(strOptString);
                    if (!StringsKt.isBlank(strOptString)) {
                        try {
                            Result.Companion companion = Result.INSTANCE;
                            AiOverlayService aiOverlayService = this;
                            objM3584constructorimpl = Result.m3584constructorimpl(new JSONObject(strOptString));
                        } catch (Throwable th) {
                            Result.Companion companion2 = Result.INSTANCE;
                            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
                        }
                        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
                            objM3584constructorimpl = null;
                        }
                        JSONObject jSONObject2 = (JSONObject) objM3584constructorimpl;
                        if (jSONObject2 != null) {
                            iOptInt = jSONObject2.optInt("screenW", 0);
                            iOptInt2 = jSONObject2.optInt("screenH", 0);
                            JSONArray jSONArrayOptJSONArray = jSONObject2.optJSONArray("buttons");
                            if (jSONArrayOptJSONArray == null) {
                                JSONObject jSONObjectOptJSONObject = jSONObject2.optJSONObject("buttons");
                                if (jSONObjectOptJSONObject == null) {
                                    jSONArray2 = null;
                                } else {
                                    if (jSONObjectOptJSONObject.length() != 0) {
                                        jSONObjectOptJSONObject = null;
                                    }
                                    if (jSONObjectOptJSONObject != null) {
                                        jSONArray2 = new JSONArray();
                                    } else {
                                        jSONArray2 = null;
                                    }
                                }
                            } else {
                                jSONArray2 = jSONArrayOptJSONArray;
                            }
                        }
                    }
                }
            }
            if (jSONArray2 == null) {
                return;
            }
            String string = jSONArray2.toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            hintButtons = StringsKt.take(string, 16384);
            hintButtonSourceW = iOptInt;
            hintButtonSourceH = iOptInt2;
            final long generation = this.captureLease.snapshot().getGeneration();
            this.main.post(new Runnable() { // from class: com.yefeng.majmax.hookprobe.manager.AiOverlayService$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() throws JSONException {
                    AiOverlayService.parseButtonCoords$lambda$63(this.f$0, generation, jSONArray2, iOptInt, iOptInt2);
                }
            });
        } catch (Throwable unused) {
            GeometryTrace.INSTANCE.note("BUTTON_COORDS", "reason=decode_failed");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void parseButtonCoords$lambda$63(AiOverlayService aiOverlayService, long j, JSONArray jSONArray, int i, int i2) throws JSONException {
        Object objM3584constructorimpl;
        Unit unit;
        if (aiOverlayService.alive.get() && aiOverlayService.captureLease.current(j)) {
            try {
                Result.Companion companion = Result.INSTANCE;
                TileBadgeOverlay tileBadgeOverlay = aiOverlayService.badges;
                if (tileBadgeOverlay != null) {
                    tileBadgeOverlay.updateHookedButtons(jSONArray, i, i2);
                    unit = Unit.INSTANCE;
                } else {
                    unit = null;
                }
                objM3584constructorimpl = Result.m3584constructorimpl(unit);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
            }
            if (Result.m3587exceptionOrNullimpl(objM3584constructorimpl) != null) {
                GeometryTrace.INSTANCE.note("BUTTON_COORDS", "reason=apply_failed");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void switchHost() {
        synchronized (this.transportLock) {
            if (this.alive.get()) {
                this.captureLease.rotate();
                this.client = null;
                this.connected = false;
                CaptureEndpoint captureEndpoint = advertisedEndpoint;
                advertisedEndpoint = captureEndpoint != null ? new CaptureEndpoint(captureEndpoint.getPort(), this.captureLease.snapshot().getToken()) : null;
                hintResult = "";
                fullResult = "";
                hintCoords = "";
                hintSourceW = 0;
                hintSourceH = 0;
                hintButtons = "";
                hintButtonSourceW = 0;
                hintButtonSourceH = 0;
                reset("宿主已切换，等待当前客户端重新同步");
                final long generation = this.captureLease.snapshot().getGeneration();
                this.main.post(new Runnable() { // from class: com.yefeng.majmax.hookprobe.manager.AiOverlayService$$ExternalSyntheticLambda12
                    @Override // java.lang.Runnable
                    public final void run() throws JSONException {
                        AiOverlayService.switchHost$lambda$66$lambda$65(this.f$0, generation);
                    }
                });
            }
            Unit unit = Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void switchHost$lambda$66$lambda$65(AiOverlayService aiOverlayService, long j) throws JSONException {
        if (aiOverlayService.captureLease.current(j)) {
            aiOverlayService.recovery.shouldLaunch(false, false, SystemClock.elapsedRealtime());
            TileBadgeOverlay tileBadgeOverlay = aiOverlayService.badges;
            if (tileBadgeOverlay != null) {
                tileBadgeOverlay.updateHookedCoords(new JSONArray(), 0, 0);
            }
            TileBadgeOverlay tileBadgeOverlay2 = aiOverlayService.badges;
            if (tileBadgeOverlay2 != null) {
                tileBadgeOverlay2.updateHookedButtons(new JSONArray(), 0, 0);
            }
            aiOverlayService.previousPanelResult = null;
            aiOverlayService.updateRecommendationPanel();
        }
    }

    private final void reset(String message) throws JSONException {
        this.captureLease.resyncGeometry();
        getAuto().invalidate("连接或同步已变化，等待恢复 · 无人值守模式保持原开关状态");
        long jIncrementAndGet = this.epoch.incrementAndGet();
        this.queue.clear();
        long jIncrementAndGet2 = this.revision.incrementAndGet();
        this.queue.offer(new Packet(jIncrementAndGet, jIncrementAndGet2, 0L, 3, null, message, 0L, 0L, 212, null));
        JSONObject jSONObjectPut = new JSONObject().put(NotificationCompat.CATEGORY_STATUS, "waiting").put("message", message);
        Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
        post(jSONObjectPut, jIncrementAndGet, jIncrementAndGet2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:198:0x03fa A[Catch: all -> 0x0442, TryCatch #16 {, blocks: (B:196:0x03f5, B:198:0x03fa, B:200:0x040b, B:202:0x042b, B:204:0x0433, B:206:0x043a), top: B:295:0x03f5 }] */
    /* JADX WARN: Code duplicated, block: B:200:0x040b A[Catch: all -> 0x0442, TryCatch #16 {, blocks: (B:196:0x03f5, B:198:0x03fa, B:200:0x040b, B:202:0x042b, B:204:0x0433, B:206:0x043a), top: B:295:0x03f5 }] */
    /* JADX WARN: Code duplicated, block: B:205:0x0439  */
    /* JADX WARN: Code duplicated, block: B:251:0x04d4 A[Catch: all -> 0x04ff, TRY_LEAVE, TryCatch #15 {all -> 0x04ff, blocks: (B:121:0x02b1, B:122:0x02b3, B:152:0x0359, B:134:0x02f8, B:135:0x02f9, B:120:0x02a8, B:249:0x04cc, B:251:0x04d4, B:172:0x038d, B:173:0x038f, B:184:0x03d5, B:185:0x03d6, B:187:0x03d8, B:188:0x03d9, B:171:0x0384, B:194:0x03f2, B:195:0x03f4, B:207:0x043c, B:210:0x0443, B:211:0x0444, B:193:0x03e9, B:141:0x0314, B:142:0x0316, B:155:0x0360, B:156:0x0361, B:140:0x030b, B:223:0x0474, B:232:0x0497, B:233:0x0498), top: B:294:0x0007 }] */
    /* JADX WARN: Code duplicated, block: B:295:0x03f5 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:54:0x0114  */
    public final void listen(long generation) throws Throwable {
        Throwable th;
        Throwable th2;
        Long lValueOf;
        ServerSocket serverSocket;
        boolean z;
        HostCaptureLease hostCaptureLease;
        long jLongValue;
        Long lAttach;
        Object obj;
        boolean zOffer;
        ServerSocket serverSocket2 = new ServerSocket();
        try {
            try {
                if (this.alive.get() && this.runNonce.get() == generation) {
                    serverSocket2.setReuseAddress(false);
                    serverSocket2.bind(new InetSocketAddress(InetAddress.getByName("127.0.0.1"), 0), 8);
                    this.server = serverSocket2;
                    try {
                        synchronized (this.transportLock) {
                            if (this.alive.get() && this.runNonce.get() == generation) {
                                advertisedEndpoint = new CaptureEndpoint(serverSocket2.getLocalPort(), this.captureLease.snapshot().getToken());
                                Unit unit = Unit.INSTANCE;
                                while (this.alive.get() && this.runNonce.get() == generation) {
                                    Socket socketAccept = serverSocket2.accept();
                                    try {
                                        socketAccept.setSoTimeout(2000);
                                        DataInputStream dataInputStream = new DataInputStream(socketAccept.getInputStream());
                                        byte[] bArr = new byte[32];
                                        dataInputStream.readFully(bArr);
                                        if (socketAccept.getInetAddress().isLoopbackAddress()) {
                                            synchronized (this.transportLock) {
                                                try {
                                                    if (this.alive.get() && this.runNonce.get() == generation) {
                                                        HostCaptureLease hostCaptureLease2 = this.captureLease;
                                                        Intrinsics.checkNotNull(socketAccept);
                                                        lAttach = hostCaptureLease2.attach(bArr, socketAccept);
                                                        if (lAttach != null) {
                                                            lValueOf = Long.valueOf(lAttach.longValue());
                                                            try {
                                                                this.client = socketAccept;
                                                                this.connected = true;
                                                                DiagnosticsStore.appendAssistant$default(DiagnosticsStore.INSTANCE, this, "INFO", "assistant.service", "GAME_HOOK_CONNECTED", null, 16, null);
                                                                if (!this.demoMode.get()) {
                                                                    reset("Hook 已连接，等待进入牌局或恢复完整牌局同步");
                                                                }
                                                            } catch (Throwable th3) {
                                                                th = th3;
                                                                throw th;
                                                            }
                                                        } else {
                                                            lAttach = null;
                                                            lValueOf = null;
                                                        }
                                                    } else {
                                                        lAttach = null;
                                                        lValueOf = null;
                                                    }
                                                    try {
                                                        if (lAttach != null) {
                                                            long jLongValue2 = lAttach.longValue();
                                                            socketAccept.setSoTimeout(8000);
                                                            long j = 0;
                                                            long j2 = 0;
                                                            long j3 = 0;
                                                            long j4 = 0;
                                                            Long lValueOf2 = null;
                                                            while (true) {
                                                                if (!this.alive.get() || this.runNonce.get() != generation || !this.captureLease.current(jLongValue2)) {
                                                                    serverSocket = serverSocket2;
                                                                    break;
                                                                }
                                                                int i = dataInputStream.readInt();
                                                                if (i < 0 || i >= 1048577) {
                                                                    throw new IllegalArgumentException("Failed requirement.".toString());
                                                                }
                                                                long j5 = dataInputStream.readLong();
                                                                long j6 = dataInputStream.readLong();
                                                                long j7 = dataInputStream.readLong();
                                                                int unsignedByte = dataInputStream.readUnsignedByte();
                                                                serverSocket = serverSocket2;
                                                                try {
                                                                    if (!CollectionsKt.listOf(new Integer[]{0, 1, 2, 4}).contains(Integer.valueOf(unsignedByte))) {
                                                                        throw new IllegalArgumentException("Failed requirement.".toString());
                                                                    }
                                                                    byte[] bArr2 = new byte[i];
                                                                    dataInputStream.readFully(bArr2);
                                                                    synchronized (this.transportLock) {
                                                                        if (this.captureLease.current(jLongValue2)) {
                                                                            if (this.demoMode.get()) {
                                                                                dataInputStream = dataInputStream;
                                                                                jLongValue2 = jLongValue2;
                                                                            } else {
                                                                                if (lValueOf2 != null && lValueOf2.longValue() != j5) {
                                                                                    reset("检测到消息丢失，等待恢复完整牌局同步");
                                                                                }
                                                                                lValueOf2 = Long.valueOf(j5);
                                                                                if (unsignedByte == 0) {
                                                                                    j2++;
                                                                                } else if (unsignedByte == 1) {
                                                                                    j++;
                                                                                } else if (unsignedByte == 4) {
                                                                                    j3++;
                                                                                }
                                                                                long jElapsedRealtime = SystemClock.elapsedRealtime();
                                                                                if (jElapsedRealtime - j4 >= 10000) {
                                                                                    JSONObject jSONObjectPut = new JSONObject().put("reason", "up=" + j + " down=" + j2 + " heartbeat=" + j3);
                                                                                    Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
                                                                                    DiagnosticsStore.INSTANCE.appendAssistant(this, "INFO", "assistant.engine", "CAPTURE_COUNTS", jSONObjectPut);
                                                                                    j4 = jElapsedRealtime;
                                                                                }
                                                                                if (unsignedByte != 4) {
                                                                                    zOffer = this.queue.offer(new Packet(this.epoch.get(), this.revision.incrementAndGet(), j6, unsignedByte, bArr2, null, j5, j7, 32, null));
                                                                                    if (!zOffer) {
                                                                                        reset("分析未跟上牌局，等待恢复完整牌局同步");
                                                                                    }
                                                                                }
                                                                            }
                                                                            zOffer = true;
                                                                        } else {
                                                                            dataInputStream = dataInputStream;
                                                                            jLongValue2 = jLongValue2;
                                                                            zOffer = false;
                                                                        }
                                                                    }
                                                                    if (!zOffer) {
                                                                        break;
                                                                    }
                                                                    serverSocket2 = serverSocket;
                                                                    dataInputStream = dataInputStream;
                                                                    jLongValue2 = jLongValue2;
                                                                } catch (Exception unused) {
                                                                    Result.Companion companion = Result.INSTANCE;
                                                                    socketAccept.close();
                                                                    Result.m3584constructorimpl(Unit.INSTANCE);
                                                                    synchronized (this.transportLock) {
                                                                        Long l = lValueOf;
                                                                        if (lValueOf != null) {
                                                                            hostCaptureLease = this.captureLease;
                                                                            jLongValue = lValueOf.longValue();
                                                                            Intrinsics.checkNotNull(socketAccept);
                                                                            if (hostCaptureLease.release(jLongValue, socketAccept)) {
                                                                                this.client = null;
                                                                                z = false;
                                                                                this.connected = false;
                                                                                DiagnosticsStore.appendAssistant$default(DiagnosticsStore.INSTANCE, this, "WARN", "assistant.service", "GAME_HOOK_DISCONNECTED", null, 16, null);
                                                                                if (this.alive.get()) {
                                                                                    reset("游戏连接已断开，等待重新同步");
                                                                                }
                                                                            } else {
                                                                                z = false;
                                                                            }
                                                                        } else {
                                                                            z = false;
                                                                        }
                                                                        Unit unit2 = Unit.INSTANCE;
                                                                        serverSocket2 = serverSocket;
                                                                    }
                                                                } catch (Throwable th4) {
                                                                    th = th4;
                                                                    th2 = th;
                                                                    try {
                                                                        Result.Companion companion2 = Result.INSTANCE;
                                                                        socketAccept.close();
                                                                        Result.m3584constructorimpl(Unit.INSTANCE);
                                                                    } catch (Throwable th5) {
                                                                        Result.Companion companion3 = Result.INSTANCE;
                                                                        Result.m3584constructorimpl(ResultKt.createFailure(th5));
                                                                    }
                                                                    synchronized (this.transportLock) {
                                                                        Long l2 = lValueOf;
                                                                        if (lValueOf != null) {
                                                                            HostCaptureLease hostCaptureLease3 = this.captureLease;
                                                                            long jLongValue3 = lValueOf.longValue();
                                                                            Intrinsics.checkNotNull(socketAccept);
                                                                            if (hostCaptureLease3.release(jLongValue3, socketAccept)) {
                                                                                this.client = null;
                                                                                this.connected = false;
                                                                                DiagnosticsStore.appendAssistant$default(DiagnosticsStore.INSTANCE, this, "WARN", "assistant.service", "GAME_HOOK_DISCONNECTED", null, 16, null);
                                                                                if (this.alive.get() && !this.demoMode.get()) {
                                                                                    reset("游戏连接已断开，等待重新同步");
                                                                                }
                                                                            }
                                                                        }
                                                                        Unit unit3 = Unit.INSTANCE;
                                                                    }
                                                                    throw th2;
                                                                }
                                                                try {
                                                                    Result.Companion companion4 = Result.INSTANCE;
                                                                    socketAccept.close();
                                                                    Result.m3584constructorimpl(Unit.INSTANCE);
                                                                } catch (Throwable th6) {
                                                                    Result.Companion companion5 = Result.INSTANCE;
                                                                    Result.m3584constructorimpl(ResultKt.createFailure(th6));
                                                                }
                                                                synchronized (this.transportLock) {
                                                                    Long l3 = lValueOf;
                                                                    if (lValueOf != null) {
                                                                        hostCaptureLease = this.captureLease;
                                                                        jLongValue = lValueOf.longValue();
                                                                        Intrinsics.checkNotNull(socketAccept);
                                                                        if (hostCaptureLease.release(jLongValue, socketAccept)) {
                                                                            this.client = null;
                                                                            z = false;
                                                                            this.connected = false;
                                                                            DiagnosticsStore.appendAssistant$default(DiagnosticsStore.INSTANCE, this, "WARN", "assistant.service", "GAME_HOOK_DISCONNECTED", null, 16, null);
                                                                            if (this.alive.get() && !this.demoMode.get()) {
                                                                                reset("游戏连接已断开，等待重新同步");
                                                                            }
                                                                        } else {
                                                                            z = false;
                                                                        }
                                                                    } else {
                                                                        z = false;
                                                                    }
                                                                    Unit unit4 = Unit.INSTANCE;
                                                                }
                                                                serverSocket2 = serverSocket;
                                                            }
                                                            try {
                                                                Result.Companion companion6 = Result.INSTANCE;
                                                                AiOverlayService aiOverlayService = this;
                                                                socketAccept.close();
                                                                Result.m3584constructorimpl(Unit.INSTANCE);
                                                            } catch (Throwable th7) {
                                                                Result.Companion companion7 = Result.INSTANCE;
                                                                Result.m3584constructorimpl(ResultKt.createFailure(th7));
                                                            }
                                                            obj = this.transportLock;
                                                            synchronized (obj) {
                                                                if (lValueOf != null) {
                                                                    HostCaptureLease hostCaptureLease4 = this.captureLease;
                                                                    long jLongValue4 = lValueOf.longValue();
                                                                    Intrinsics.checkNotNull(socketAccept);
                                                                    if (hostCaptureLease4.release(jLongValue4, socketAccept)) {
                                                                        this.client = null;
                                                                        this.connected = false;
                                                                        DiagnosticsStore.appendAssistant$default(DiagnosticsStore.INSTANCE, this, "WARN", "assistant.service", "GAME_HOOK_DISCONNECTED", null, 16, null);
                                                                        if (this.alive.get() && !this.demoMode.get()) {
                                                                            reset("游戏连接已断开，等待重新同步");
                                                                        }
                                                                    }
                                                                }
                                                                Unit unit5 = Unit.INSTANCE;
                                                            }
                                                        } else {
                                                            serverSocket = serverSocket2;
                                                            try {
                                                                Result.Companion companion8 = Result.INSTANCE;
                                                                AiOverlayService aiOverlayService2 = this;
                                                                socketAccept.close();
                                                                Result.m3584constructorimpl(Unit.INSTANCE);
                                                            } catch (Throwable th8) {
                                                                Result.Companion companion9 = Result.INSTANCE;
                                                                Result.m3584constructorimpl(ResultKt.createFailure(th8));
                                                            }
                                                            obj = this.transportLock;
                                                            synchronized (obj) {
                                                                if (lValueOf != null) {
                                                                    HostCaptureLease hostCaptureLease5 = this.captureLease;
                                                                    long jLongValue5 = lValueOf.longValue();
                                                                    Intrinsics.checkNotNull(socketAccept);
                                                                    if (hostCaptureLease5.release(jLongValue5, socketAccept)) {
                                                                        this.client = null;
                                                                        this.connected = false;
                                                                        DiagnosticsStore.appendAssistant$default(DiagnosticsStore.INSTANCE, this, "WARN", "assistant.service", "GAME_HOOK_DISCONNECTED", null, 16, null);
                                                                        if (this.alive.get() && !this.demoMode.get()) {
                                                                            reset("游戏连接已断开，等待重新同步");
                                                                        }
                                                                    }
                                                                }
                                                                Unit unit6 = Unit.INSTANCE;
                                                            }
                                                        }
                                                        serverSocket2 = serverSocket;
                                                    } catch (Exception unused2) {
                                                        serverSocket = serverSocket2;
                                                    } catch (Throwable th9) {
                                                        th = th9;
                                                    }
                                                } catch (Throwable th10) {
                                                    th = th10;
                                                }
                                            }
                                        } else {
                                            try {
                                                Result.Companion companion10 = Result.INSTANCE;
                                                AiOverlayService aiOverlayService3 = this;
                                                socketAccept.close();
                                                Result.m3584constructorimpl(Unit.INSTANCE);
                                            } catch (Throwable th11) {
                                                Result.Companion companion11 = Result.INSTANCE;
                                                Result.m3584constructorimpl(ResultKt.createFailure(th11));
                                            }
                                            synchronized (this.transportLock) {
                                                try {
                                                    Unit unit7 = Unit.INSTANCE;
                                                } catch (Throwable th12) {
                                                    throw th12;
                                                }
                                            }
                                        }
                                    } catch (Exception unused3) {
                                        serverSocket = serverSocket2;
                                        lValueOf = null;
                                    } catch (Throwable th13) {
                                        th2 = th13;
                                        lValueOf = null;
                                    }
                                }
                                ServerSocket serverSocket3 = serverSocket2;
                                try {
                                    Result.Companion companion12 = Result.INSTANCE;
                                    AiOverlayService aiOverlayService4 = this;
                                    serverSocket3.close();
                                    Result.m3584constructorimpl(Unit.INSTANCE);
                                } catch (Throwable th14) {
                                    Result.Companion companion13 = Result.INSTANCE;
                                    Result.m3584constructorimpl(ResultKt.createFailure(th14));
                                }
                                if (instance != this || this.runNonce.get() != generation) {
                                    return;
                                }
                                advertisedEndpoint = null;
                                return;
                            }
                            Result.Companion companion14 = Result.INSTANCE;
                            serverSocket2.close();
                            Result.m3584constructorimpl(Unit.INSTANCE);
                            if (instance == this && this.runNonce.get() == generation) {
                                advertisedEndpoint = null;
                                return;
                            }
                            return;
                        }
                    } catch (Exception unused4) {
                        if (this.alive.get()) {
                            reset("采集服务未启动，请确认游戏已安装并重新开启助手");
                        }
                        try {
                            Result.Companion companion15 = Result.INSTANCE;
                            serverSocket.close();
                            Result.m3584constructorimpl(Unit.INSTANCE);
                        } catch (Throwable th15) {
                            Result.Companion companion16 = Result.INSTANCE;
                            Result.m3584constructorimpl(ResultKt.createFailure(th15));
                        }
                        if (instance == this || this.runNonce.get() != generation) {
                        }
                    }
                }
                try {
                    Result.Companion companion17 = Result.INSTANCE;
                    AiOverlayService aiOverlayService5 = this;
                    serverSocket2.close();
                    Result.m3584constructorimpl(Unit.INSTANCE);
                } catch (Throwable th16) {
                    Result.Companion companion18 = Result.INSTANCE;
                    Result.m3584constructorimpl(ResultKt.createFailure(th16));
                }
                if (instance == this && this.runNonce.get() == generation) {
                    advertisedEndpoint = null;
                }
            } catch (Throwable th17) {
                th = th17;
                th = th;
                try {
                    Result.Companion companion19 = Result.INSTANCE;
                    serverSocket.close();
                    Result.m3584constructorimpl(Unit.INSTANCE);
                } catch (Throwable th18) {
                    Result.Companion companion20 = Result.INSTANCE;
                    Result.m3584constructorimpl(ResultKt.createFailure(th18));
                }
                if (instance != this || this.runNonce.get() != generation) {
                    throw th;
                }
                advertisedEndpoint = null;
                throw th;
            }
        } catch (Exception unused5) {
            ServerSocket serverSocket4 = serverSocket2;
            if (this.alive.get()) {
                reset("采集服务未启动，请确认游戏已安装并重新开启助手");
            }
            Result.Companion companion110 = Result.INSTANCE;
            serverSocket4.close();
            Result.m3584constructorimpl(Unit.INSTANCE);
            if (instance == this) {
            }
        } catch (Throwable th19) {
            th = th19;
            ServerSocket serverSocket5 = serverSocket2;
            th = th;
            Result.Companion companion111 = Result.INSTANCE;
            serverSocket5.close();
            Result.m3584constructorimpl(Unit.INSTANCE);
            if (instance != this) {
                throw th;
            }
            throw th;
        }
    }

    /* JADX WARN: Code duplicated, block: B:90:0x02c9  */
    private final void consume(long generation) throws JSONException {
        HashMap map;
        String string;
        String strOptString;
        JSONObject jSONObjectPut = new JSONObject().put(NotificationCompat.CATEGORY_STATUS, "waiting").put("message", "等待牌局");
        HashMap map2 = new HashMap();
        String str = "";
        int i = 3;
        try {
            try {
                Process.setThreadPriority(10);
                AiNative.reset();
                OnnxModelStore.INSTANCE.prepareSelected(this);
                AiNative.configurePolicy(OnnxModelStore.INSTANCE.enabledMask(this));
                long j = 0;
                while (this.alive.get() && this.runNonce.get() == generation) {
                    Packet packetTake = this.queue.take();
                    if (this.alive.get() && this.runNonce.get() == generation && packetTake.getEpoch() == this.epoch.get()) {
                        if (packetTake.getKind() == i) {
                            map2.clear();
                        } else {
                            int kind = packetTake.getKind();
                            if (kind >= 0 && kind < i) {
                                map2.put(Long.valueOf(packetTake.getConnection()), TuplesKt.to(Long.valueOf(packetTake.getSource()), Long.valueOf(packetTake.getSequence())));
                            }
                        }
                        int kind2 = packetTake.getKind();
                        if (kind2 != i) {
                            string = kind2 != 5 ? AiNative.frame(packetTake.getConnection(), packetTake.getKind(), packetTake.getBytes()) : AiNative.selfTest();
                        } else {
                            AiNative.reset();
                            string = new JSONObject().put(NotificationCompat.CATEGORY_STATUS, "waiting").put("message", packetTake.getMessage()).toString();
                        }
                        if (this.alive.get() && this.runNonce.get() == generation && packetTake.getEpoch() == this.epoch.get()) {
                            if (string != null) {
                                jSONObjectPut = new JSONObject(string);
                                String strOptString2 = jSONObjectPut.optString("connection");
                                Intrinsics.checkNotNullExpressionValue(strOptString2, "optString(...)");
                                Pair pair = (Pair) map2.get(StringsKt.toLongOrNull(strOptString2));
                                if (pair != null) {
                                    jSONObjectPut.put("sourceGeneration", ((Number) pair.component1()).longValue()).put("sourceSequence", ((Number) pair.component2()).longValue());
                                }
                                JSONObject jSONObjectOptJSONObject = jSONObjectPut.optJSONObject("syncDiagnostic");
                                String strOptString3 = jSONObjectPut.optString(NotificationCompat.CATEGORY_STATUS);
                                boolean zOptBoolean = jSONObjectPut.optBoolean("modelFallback");
                                String strOptString4 = jSONObjectPut.optString("message");
                                Intrinsics.checkNotNullExpressionValue(strOptString4, "optString(...)");
                                String strTake = StringsKt.take(strOptString4, 96);
                                if (jSONObjectOptJSONObject == null || (strOptString = jSONObjectOptJSONObject.optString("stage")) == null) {
                                    strOptString = "none";
                                }
                                map = map2;
                                String str2 = "status=" + strOptString3 + " fallback=" + zOptBoolean + " message=" + strTake + " stage=" + strOptString + " category=" + (jSONObjectOptJSONObject != null ? jSONObjectOptJSONObject.opt("category") : null) + " mode=" + (jSONObjectOptJSONObject != null ? jSONObjectOptJSONObject.opt("mode") : null) + " seats=" + (jSONObjectOptJSONObject != null ? jSONObjectOptJSONObject.opt("seats") : null) + " error=" + (jSONObjectOptJSONObject != null ? jSONObjectOptJSONObject.opt("error") : null);
                                long jElapsedRealtime = SystemClock.elapsedRealtime();
                                if (!Intrinsics.areEqual(jSONObjectPut.optString(NotificationCompat.CATEGORY_STATUS), "live") || jSONObjectPut.optBoolean("modelFallback")) {
                                    if (!Intrinsics.areEqual(str2, str) || jElapsedRealtime - j >= 10000) {
                                        JSONObject jSONObjectPut2 = new JSONObject().put("reason", str2);
                                        Intrinsics.checkNotNullExpressionValue(jSONObjectPut2, "put(...)");
                                        DiagnosticsStore.INSTANCE.appendAssistant(this, "INFO", "assistant.engine", "SYNC_STATE", jSONObjectPut2);
                                        str = str2;
                                        j = jElapsedRealtime;
                                    }
                                } else if (str.length() > 0) {
                                    DiagnosticsStore.appendAssistant$default(DiagnosticsStore.INSTANCE, this, "INFO", "assistant.engine", "SYNC_READY", null, 16, null);
                                    str = "";
                                }
                                synchronized (this.transportLock) {
                                    try {
                                        try {
                                            try {
                                                if (packetTake.getEpoch() == this.epoch.get()) {
                                                    getAuto().observe(jSONObjectPut);
                                                }
                                                Unit unit = Unit.INSTANCE;
                                            } catch (Throwable th) {
                                                throw th;
                                            }
                                        } catch (Throwable th2) {
                                            Result.Companion companion = Result.INSTANCE;
                                            Result.m3584constructorimpl(ResultKt.createFailure(th2));
                                            try {
                                                Result.Companion companion2 = Result.INSTANCE;
                                                AiNative.configurePolicy(0);
                                                Result.m3584constructorimpl(Unit.INSTANCE);
                                            } catch (Throwable th3) {
                                                Result.Companion companion3 = Result.INSTANCE;
                                                Result.m3584constructorimpl(ResultKt.createFailure(th3));
                                            }
                                            try {
                                                Result.Companion companion4 = Result.INSTANCE;
                                                AiNative.configureCustomContract(3, 0, 0, 0, 0);
                                                Result.m3584constructorimpl(Unit.INSTANCE);
                                            } catch (Throwable th4) {
                                                Result.Companion companion5 = Result.INSTANCE;
                                                Result.m3584constructorimpl(ResultKt.createFailure(th4));
                                            }
                                            try {
                                                Result.Companion companion6 = Result.INSTANCE;
                                                AiNative.configureCustomContract(4, 0, 0, 0, 0);
                                                Result.m3584constructorimpl(Unit.INSTANCE);
                                            } catch (Throwable th5) {
                                                Result.Companion companion7 = Result.INSTANCE;
                                                Result.m3584constructorimpl(ResultKt.createFailure(th5));
                                            }
                                            Result.Companion companion8 = Result.INSTANCE;
                                            OnnxModelStore.INSTANCE.closeAll();
                                            Result.m3584constructorimpl(Unit.INSTANCE);
                                        }
                                    } catch (Throwable th6) {
                                        try {
                                            Result.Companion companion9 = Result.INSTANCE;
                                            AiNative.reset();
                                            Result.m3584constructorimpl(Unit.INSTANCE);
                                        } catch (Throwable th7) {
                                            Result.Companion companion10 = Result.INSTANCE;
                                            Result.m3584constructorimpl(ResultKt.createFailure(th7));
                                        }
                                        try {
                                            Result.Companion companion11 = Result.INSTANCE;
                                            AiNative.configurePolicy(0);
                                            Result.m3584constructorimpl(Unit.INSTANCE);
                                        } catch (Throwable th8) {
                                            Result.Companion companion12 = Result.INSTANCE;
                                            Result.m3584constructorimpl(ResultKt.createFailure(th8));
                                        }
                                        try {
                                            Result.Companion companion13 = Result.INSTANCE;
                                            AiNative.configureCustomContract(3, 0, 0, 0, 0);
                                            Result.m3584constructorimpl(Unit.INSTANCE);
                                        } catch (Throwable th9) {
                                            Result.Companion companion14 = Result.INSTANCE;
                                            Result.m3584constructorimpl(ResultKt.createFailure(th9));
                                        }
                                        try {
                                            Result.Companion companion15 = Result.INSTANCE;
                                            AiNative.configureCustomContract(4, 0, 0, 0, 0);
                                            Result.m3584constructorimpl(Unit.INSTANCE);
                                        } catch (Throwable th10) {
                                            Result.Companion companion16 = Result.INSTANCE;
                                            Result.m3584constructorimpl(ResultKt.createFailure(th10));
                                        }
                                        try {
                                            Result.Companion companion17 = Result.INSTANCE;
                                            OnnxModelStore.INSTANCE.closeAll();
                                            Result.m3584constructorimpl(Unit.INSTANCE);
                                            throw th6;
                                        } catch (Throwable th11) {
                                            Result.Companion companion18 = Result.INSTANCE;
                                            Result.m3584constructorimpl(ResultKt.createFailure(th11));
                                            throw th6;
                                        }
                                    }
                                }
                                if (jSONObjectPut.optBoolean("modelFallback") && !this.fallbackLogged) {
                                    this.fallbackLogged = true;
                                    DiagnosticsStore.appendAssistant$default(DiagnosticsStore.INSTANCE, this, "ERROR", "assistant.model", "MODEL_RUNTIME_FALLBACK", null, 16, null);
                                }
                            } else {
                                map = map2;
                            }
                            String str3 = str;
                            long j2 = j;
                            if (this.queue.isEmpty()) {
                                Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "element");
                                post(jSONObjectPut, packetTake.getEpoch(), packetTake.getRevision());
                            }
                            str = str3;
                            j = j2;
                        } else {
                            map = map2;
                        }
                    } else {
                        map = map2;
                    }
                    map2 = map;
                    i = 3;
                }
                try {
                    Result.Companion companion19 = Result.INSTANCE;
                    AiOverlayService aiOverlayService = this;
                    AiNative.reset();
                    Result.m3584constructorimpl(Unit.INSTANCE);
                } catch (Throwable th12) {
                    Result.Companion companion20 = Result.INSTANCE;
                    Result.m3584constructorimpl(ResultKt.createFailure(th12));
                }
                try {
                    Result.Companion companion21 = Result.INSTANCE;
                    AiOverlayService aiOverlayService2 = this;
                    AiNative.configurePolicy(0);
                    Result.m3584constructorimpl(Unit.INSTANCE);
                } catch (Throwable th13) {
                    Result.Companion companion22 = Result.INSTANCE;
                    Result.m3584constructorimpl(ResultKt.createFailure(th13));
                }
                try {
                    Result.Companion companion23 = Result.INSTANCE;
                    AiOverlayService aiOverlayService3 = this;
                    AiNative.configureCustomContract(3, 0, 0, 0, 0);
                    Result.m3584constructorimpl(Unit.INSTANCE);
                } catch (Throwable th14) {
                    Result.Companion companion24 = Result.INSTANCE;
                    Result.m3584constructorimpl(ResultKt.createFailure(th14));
                }
                try {
                    Result.Companion companion25 = Result.INSTANCE;
                    AiOverlayService aiOverlayService4 = this;
                    AiNative.configureCustomContract(4, 0, 0, 0, 0);
                    Result.m3584constructorimpl(Unit.INSTANCE);
                } catch (Throwable th15) {
                    Result.Companion companion26 = Result.INSTANCE;
                    Result.m3584constructorimpl(ResultKt.createFailure(th15));
                }
                Result.Companion companion27 = Result.INSTANCE;
                AiOverlayService aiOverlayService5 = this;
                OnnxModelStore.INSTANCE.closeAll();
                Result.m3584constructorimpl(Unit.INSTANCE);
            } catch (Throwable th16) {
                Result.Companion companion28 = Result.INSTANCE;
                Result.m3584constructorimpl(ResultKt.createFailure(th16));
            }
        } catch (InterruptedException unused) {
            Result.Companion companion29 = Result.INSTANCE;
            AiNative.reset();
            Result.m3584constructorimpl(Unit.INSTANCE);
            Result.Companion companion30 = Result.INSTANCE;
            AiNative.configurePolicy(0);
            Result.m3584constructorimpl(Unit.INSTANCE);
            Result.Companion companion31 = Result.INSTANCE;
            AiNative.configureCustomContract(3, 0, 0, 0, 0);
            Result.m3584constructorimpl(Unit.INSTANCE);
            Result.Companion companion32 = Result.INSTANCE;
            AiNative.configureCustomContract(4, 0, 0, 0, 0);
            Result.m3584constructorimpl(Unit.INSTANCE);
            Result.Companion companion33 = Result.INSTANCE;
            OnnxModelStore.INSTANCE.closeAll();
            Result.m3584constructorimpl(Unit.INSTANCE);
        } catch (Throwable unused2) {
            getAuto().invalidate("本地引擎异常，等待恢复");
            JSONObject jSONObjectPut3 = new JSONObject().put(NotificationCompat.CATEGORY_STATUS, "error").put("message", "本地引擎加载失败，请停止助手并重启管理应用");
            Intrinsics.checkNotNull(jSONObjectPut3);
            post(jSONObjectPut3, this.epoch.get(), this.revision.get());
            try {
                Result.Companion companion34 = Result.INSTANCE;
                AiNative.reset();
                Result.m3584constructorimpl(Unit.INSTANCE);
            } catch (Throwable th17) {
                Result.Companion companion35 = Result.INSTANCE;
                Result.m3584constructorimpl(ResultKt.createFailure(th17));
            }
            try {
                Result.Companion companion36 = Result.INSTANCE;
                AiNative.configurePolicy(0);
                Result.m3584constructorimpl(Unit.INSTANCE);
            } catch (Throwable th18) {
                Result.Companion companion37 = Result.INSTANCE;
                Result.m3584constructorimpl(ResultKt.createFailure(th18));
            }
            try {
                Result.Companion companion38 = Result.INSTANCE;
                AiNative.configureCustomContract(3, 0, 0, 0, 0);
                Result.m3584constructorimpl(Unit.INSTANCE);
            } catch (Throwable th19) {
                Result.Companion companion39 = Result.INSTANCE;
                Result.m3584constructorimpl(ResultKt.createFailure(th19));
            }
            try {
                Result.Companion companion40 = Result.INSTANCE;
                AiNative.configureCustomContract(4, 0, 0, 0, 0);
                Result.m3584constructorimpl(Unit.INSTANCE);
            } catch (Throwable th20) {
                Result.Companion companion41 = Result.INSTANCE;
                Result.m3584constructorimpl(ResultKt.createFailure(th20));
            }
            Result.Companion companion42 = Result.INSTANCE;
            OnnxModelStore.INSTANCE.closeAll();
            Result.m3584constructorimpl(Unit.INSTANCE);
        }
    }

    private final void post(final JSONObject result, final long generation, final long ticket) {
        this.main.post(new Runnable() { // from class: com.yefeng.majmax.hookprobe.manager.AiOverlayService$$ExternalSyntheticLambda19
            @Override // java.lang.Runnable
            public final void run() throws JSONException {
                AiOverlayService.post$lambda$82(this.f$0, generation, ticket, result);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void post$lambda$82(AiOverlayService aiOverlayService, long j, long j2, JSONObject jSONObject) throws JSONException {
        if (aiOverlayService.alive.get() && aiOverlayService.epoch.get() == j && aiOverlayService.revision.get() == j2) {
            hintResult = INSTANCE.trimHint$MajsoulHookProbe_arm64Release(jSONObject).toString();
            fullResult = jSONObject.toString();
            AiFloatingWindow aiFloatingWindow = aiOverlayService.overlay;
            if (aiFloatingWindow != null) {
                aiFloatingWindow.update(jSONObject);
            }
            TileBadgeOverlay tileBadgeOverlay = aiOverlayService.badges;
            if (tileBadgeOverlay != null) {
                tileBadgeOverlay.update(jSONObject);
            }
            aiOverlayService.updateRecommendationPanel();
            MutableStateFlow<AiServiceStatus> mutable$MajsoulHookProbe_arm64Release = AiStatus.INSTANCE.getMutable$MajsoulHookProbe_arm64Release();
            boolean z = aiOverlayService.connected;
            String strOptString = jSONObject.optString("message");
            Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
            mutable$MajsoulHookProbe_arm64Release.setValue(new AiServiceStatus(true, z, strOptString));
        }
    }

    @Override // android.app.Service, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration newConfig) throws JSONException {
        Intrinsics.checkNotNullParameter(newConfig, "newConfig");
        super.onConfigurationChanged(newConfig);
        refreshLanguage();
        refreshNotificationLanguage();
        AiFloatingWindow aiFloatingWindow = this.overlay;
        if (aiFloatingWindow != null) {
            aiFloatingWindow.configurationChanged();
        }
        TileBadgeOverlay tileBadgeOverlay = this.badges;
        if (tileBadgeOverlay != null) {
            tileBadgeOverlay.configurationChanged();
        }
        RecommendationPanelOverlay recommendationPanelOverlay = this.recommendationPanel;
        if (recommendationPanelOverlay != null) {
            recommendationPanelOverlay.close();
        }
        this.previousPanelResult = null;
        replayHintSurface();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void shutdownCore() {
        Unit unit;
        Unit unit2;
        if (this.alive.getAndSet(false)) {
            synchronized (this.transportLock) {
                this.captureLease.rotate();
                Unit unit3 = Unit.INSTANCE;
            }
            TimedLockSettings.INSTANCE.serviceStopped();
            this.runNonce.incrementAndGet();
            this.foregroundReady.set(false);
            getAuto().invalidate("助手服务中断，等待恢复");
            this.epoch.incrementAndGet();
            advertisedEndpoint = null;
            hintResult = "";
            fullResult = "";
            hintCoords = "";
            hintSourceW = 0;
            hintSourceH = 0;
            hintButtons = "";
            hintButtonSourceW = 0;
            hintButtonSourceH = 0;
            try {
                Result.Companion companion = Result.INSTANCE;
                AiOverlayService aiOverlayService = this;
                Socket socket = this.client;
                if (socket != null) {
                    socket.close();
                    unit2 = Unit.INSTANCE;
                } else {
                    unit2 = null;
                }
                Result.m3584constructorimpl(unit2);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m3584constructorimpl(ResultKt.createFailure(th));
            }
            try {
                Result.Companion companion3 = Result.INSTANCE;
                AiOverlayService aiOverlayService2 = this;
                ServerSocket serverSocket = this.server;
                if (serverSocket != null) {
                    serverSocket.close();
                    unit = Unit.INSTANCE;
                } else {
                    unit = null;
                }
                Result.m3584constructorimpl(unit);
            } catch (Throwable th2) {
                Result.Companion companion4 = Result.INSTANCE;
                Result.m3584constructorimpl(ResultKt.createFailure(th2));
            }
            Thread thread = this.reader;
            if (thread != null) {
                thread.interrupt();
            }
            Thread thread2 = this.worker;
            if (thread2 != null) {
                thread2.interrupt();
            }
            this.queue.clear();
            this.main.removeCallbacksAndMessages(null);
            AssistantDisplayRun.INSTANCE.finish(this.runStartedAt);
            TileBadgeOverlay tileBadgeOverlay = this.badges;
            if (tileBadgeOverlay != null) {
                tileBadgeOverlay.close();
            }
            RecommendationPanelOverlay recommendationPanelOverlay = this.recommendationPanel;
            if (recommendationPanelOverlay != null) {
                recommendationPanelOverlay.close();
            }
            this.recommendationPanel = null;
            AiFloatingWindow aiFloatingWindow = this.overlay;
            if (aiFloatingWindow != null) {
                aiFloatingWindow.close();
            }
            try {
                Result.Companion companion5 = Result.INSTANCE;
                AiOverlayService aiOverlayService3 = this;
                revokeUriPermission(ENDPOINT_URI, 1);
                Result.m3584constructorimpl(Unit.INSTANCE);
            } catch (Throwable th3) {
                Result.Companion companion6 = Result.INSTANCE;
                Result.m3584constructorimpl(ResultKt.createFailure(th3));
            }
            AiStatus.INSTANCE.getMutable$MajsoulHookProbe_arm64Release().setValue(new AiServiceStatus(false, false, null, 7, null));
            DiagnosticsStore.appendAssistant$default(DiagnosticsStore.INSTANCE, this, "INFO", "assistant.service", "SERVICE_STOPPED", null, 16, null);
        }
    }

    @Override // android.app.Service
    public void onDestroy() {
        shutdownCore();
        if (instance == this) {
            instance = null;
        }
        super.onDestroy();
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return new Binder();
    }
}
