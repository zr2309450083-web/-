package com.yefeng.majmax.hookprobe.manager;

import android.app.Service;
import android.content.ComponentName;
import android.content.Intent;
import android.content.ServiceConnection;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.Message;
import android.os.Messenger;
import android.os.RemoteException;
import androidx.core.app.NotificationCompat;
import com.yefeng.majmax.hookprobe.BuildConfig;
import com.yefeng.majmax.hookprobe.GameClients;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Regex;

/* JADX INFO: compiled from: HostBindingService.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000R\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0004\b\u0007\u0018\u0000 !2\u00020\u0001:\u0001!B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\b\u0010\u0004\u001a\u00020\u0005H\u0016J\b\u0010\u0006\u001a\u00020\u0005H\u0002J\u0010\u0010\u0017\u001a\u00020\u00052\u0006\u0010\u0018\u001a\u00020\u0019H\u0002J\b\u0010\u001b\u001a\u00020\u0005H\u0002J\u0012\u0010\u001c\u001a\u00020\f2\b\u0010\u001d\u001a\u0004\u0018\u00010\u001eH\u0016J\u0012\u0010\u001f\u001a\u00020\n2\b\u0010\u001d\u001a\u0004\u0018\u00010\u001eH\u0016J\b\u0010 \u001a\u00020\u0005H\u0016R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\fX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u0013X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0015X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0019X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\""}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;", "Landroid/app/Service;", "<init>", "()V", "onCreate", "", "lostCore", "main", "Landroid/os/Handler;", "bound", "", "client", "Landroid/os/IBinder;", "session", "", "clientPackage", "lease", "Lcom/yefeng/majmax/hookprobe/manager/HostLeaseGuard;", "death", "Landroid/os/IBinder$DeathRecipient;", "core", "Landroid/content/ServiceConnection;", "coreReady", "attach", "reply", "Landroid/os/Messenger;", "messenger", BuildConfig.BUILD_TYPE, "onBind", "intent", "Landroid/content/Intent;", "onUnbind", "onDestroy", "Companion", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class HostBindingService extends Service {
    private static HostBindingService instance;
    private boolean bound;
    private IBinder client;
    private String clientPackage;
    private ServiceConnection core;
    private boolean coreReady;
    private IBinder.DeathRecipient death;
    private final Messenger messenger;
    private String session;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final HostLeaseGuard lease = new HostLeaseGuard();

    /* JADX INFO: compiled from: HostBindingService.kt */
    @Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0006\u0010\u0006\u001a\u00020\u0007R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\b"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$Companion;", "", "<init>", "()V", "instance", "Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;", "manualStop", "", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final void manualStop() {
            final HostBindingService hostBindingService = HostBindingService.instance;
            if (hostBindingService != null) {
                hostBindingService.main.post(new Runnable() { // from class: com.yefeng.majmax.hookprobe.manager.HostBindingService$Companion$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        HostBindingService.Companion.manualStop$lambda$3$lambda$2(hostBindingService);
                    }
                });
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void manualStop$lambda$3$lambda$2(HostBindingService hostBindingService) {
            Object objM3584constructorimpl;
            IBinder iBinder = hostBindingService.client;
            if (iBinder != null) {
                Companion companion = HostBindingService.INSTANCE;
                try {
                    Result.Companion companion2 = Result.INSTANCE;
                    new Messenger(iBinder).send(Message.obtain((Handler) null, 2));
                    objM3584constructorimpl = Result.m3584constructorimpl(Unit.INSTANCE);
                } catch (Throwable th) {
                    Result.Companion companion3 = Result.INSTANCE;
                    objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
                }
                Result.m3583boximpl(objM3584constructorimpl);
            }
            hostBindingService.release();
        }
    }

    public HostBindingService() {
        final Looper mainLooper = Looper.getMainLooper();
        this.messenger = new Messenger(new Handler(mainLooper) { // from class: com.yefeng.majmax.hookprobe.manager.HostBindingService$messenger$1
            @Override // android.os.Handler
            public void handleMessage(Message msg) {
                Messenger messenger;
                String string;
                Intrinsics.checkNotNullParameter(msg, NotificationCompat.CATEGORY_MESSAGE);
                String strPackageForUid = GameClients.packageForUid(this.this$0, msg.sendingUid);
                if (strPackageForUid == null) {
                    return;
                }
                if (msg.what == 4) {
                    if (Intrinsics.areEqual(strPackageForUid, this.this$0.clientPackage)) {
                        Messenger messenger2 = msg.replyTo;
                        if (Intrinsics.areEqual(messenger2 != null ? messenger2.getBinder() : null, this.this$0.client)) {
                            this.this$0.release();
                            return;
                        }
                        return;
                    }
                    return;
                }
                if (msg.what != 1 || (messenger = msg.replyTo) == null || (string = msg.getData().getString("session")) == null) {
                    return;
                }
                if (new Regex("[a-f0-9-]{36}").matches(string)) {
                    SharedPreferences sharedPreferences = this.this$0.getSharedPreferences("host_binding", 0);
                    if (Intrinsics.areEqual(sharedPreferences.getString("stopped_session", null), string)) {
                        try {
                            Result.Companion companion = Result.INSTANCE;
                            HostBindingService$messenger$1 hostBindingService$messenger$1 = this;
                            messenger.send(Message.obtain((Handler) null, 2));
                            Result.m3584constructorimpl(Unit.INSTANCE);
                            return;
                        } catch (Throwable th) {
                            Result.Companion companion2 = Result.INSTANCE;
                            Result.m3584constructorimpl(ResultKt.createFailure(th));
                            return;
                        }
                    }
                    sharedPreferences.edit().putString("active_session", string).commit();
                    if (!Intrinsics.areEqual(this.this$0.client, messenger.getBinder()) || !Intrinsics.areEqual(this.this$0.clientPackage, strPackageForUid)) {
                        this.this$0.release();
                        this.this$0.session = string;
                        this.this$0.clientPackage = strPackageForUid;
                        HostClients.INSTANCE.bind(this.this$0, strPackageForUid);
                        DiagnosticsAccess.INSTANCE.grantToGame(this.this$0, strPackageForUid);
                        this.this$0.attach(messenger);
                        return;
                    }
                    if (this.this$0.coreReady) {
                        try {
                            Result.Companion companion3 = Result.INSTANCE;
                            HostBindingService$messenger$1 hostBindingService$messenger$2 = this;
                            messenger.send(Message.obtain((Handler) null, 1));
                            Result.m3584constructorimpl(Unit.INSTANCE);
                        } catch (Throwable th2) {
                            Result.Companion companion4 = Result.INSTANCE;
                            Result.m3584constructorimpl(ResultKt.createFailure(th2));
                        }
                    }
                }
            }
        });
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        instance = this;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void lostCore() {
        Object objM3584constructorimpl;
        IBinder iBinder = this.client;
        if (iBinder != null) {
            try {
                Result.Companion companion = Result.INSTANCE;
                HostBindingService hostBindingService = this;
                new Messenger(iBinder).send(Message.obtain((Handler) null, 3));
                objM3584constructorimpl = Result.m3584constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
            }
            Result.m3583boximpl(objM3584constructorimpl);
        }
        release();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void attach(final Messenger reply) {
        Object objM3584constructorimpl;
        final IBinder binder = reply.getBinder();
        final long jReplace = this.lease.replace(binder);
        this.client = binder;
        IBinder.DeathRecipient deathRecipient = new IBinder.DeathRecipient() { // from class: com.yefeng.majmax.hookprobe.manager.HostBindingService$$ExternalSyntheticLambda0
            @Override // android.os.IBinder.DeathRecipient
            public final void binderDied() {
                HostBindingService.attach$lambda$3(this.f$0, binder, jReplace);
            }
        };
        this.death = deathRecipient;
        try {
            binder.linkToDeath(deathRecipient, 0);
            ServiceConnection serviceConnection = new ServiceConnection() { // from class: com.yefeng.majmax.hookprobe.manager.HostBindingService$attach$connection$1
                @Override // android.content.ServiceConnection
                public void onServiceConnected(ComponentName name, IBinder binder2) {
                    Object objM3584constructorimpl2;
                    Intrinsics.checkNotNullParameter(name, "name");
                    Intrinsics.checkNotNullParameter(binder2, "binder");
                    if (this.this$0.lease.matches(binder, jReplace) && this.this$0.core == this) {
                        this.this$0.coreReady = true;
                        Messenger messenger = reply;
                        try {
                            Result.Companion companion = Result.INSTANCE;
                            HostBindingService$attach$connection$1 hostBindingService$attach$connection$1 = this;
                            messenger.send(Message.obtain((Handler) null, 1));
                            objM3584constructorimpl2 = Result.m3584constructorimpl(Unit.INSTANCE);
                        } catch (Throwable th) {
                            Result.Companion companion2 = Result.INSTANCE;
                            objM3584constructorimpl2 = Result.m3584constructorimpl(ResultKt.createFailure(th));
                        }
                        HostBindingService hostBindingService = this.this$0;
                        if (Result.m3587exceptionOrNullimpl(objM3584constructorimpl2) != null) {
                            hostBindingService.release();
                        }
                    }
                }

                private final void lost() {
                    if (this.this$0.lease.matches(binder, jReplace) && this.this$0.core == this) {
                        this.this$0.lostCore();
                    }
                }

                @Override // android.content.ServiceConnection
                public void onServiceDisconnected(ComponentName name) {
                    Intrinsics.checkNotNullParameter(name, "name");
                    lost();
                }

                @Override // android.content.ServiceConnection
                public void onBindingDied(ComponentName name) {
                    Intrinsics.checkNotNullParameter(name, "name");
                    lost();
                }

                @Override // android.content.ServiceConnection
                public void onNullBinding(ComponentName name) {
                    Intrinsics.checkNotNullParameter(name, "name");
                    lost();
                }
            };
            this.core = serviceConnection;
            try {
                Result.Companion companion = Result.INSTANCE;
                HostBindingService hostBindingService = this;
                objM3584constructorimpl = Result.m3584constructorimpl(Boolean.valueOf(bindService(new Intent(this, (Class<?>) AiOverlayService.class), serviceConnection, 1)));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
            }
            if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
                objM3584constructorimpl = false;
            }
            boolean zBooleanValue = ((Boolean) objM3584constructorimpl).booleanValue();
            this.bound = zBooleanValue;
            if (zBooleanValue) {
                return;
            }
            lostCore();
        } catch (RemoteException unused) {
            release();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void attach$lambda$3(final HostBindingService hostBindingService, final IBinder iBinder, final long j) {
        hostBindingService.main.post(new Runnable() { // from class: com.yefeng.majmax.hookprobe.manager.HostBindingService$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                HostBindingService.attach$lambda$3$lambda$2(this.f$0, iBinder, j);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void attach$lambda$3$lambda$2(HostBindingService hostBindingService, IBinder iBinder, long j) {
        if (hostBindingService.lease.matches(iBinder, j)) {
            hostBindingService.release();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void release() {
        HostClients.INSTANCE.release(this.clientPackage);
        this.clientPackage = null;
        this.lease.clear();
        IBinder.DeathRecipient deathRecipient = this.death;
        IBinder iBinder = this.client;
        if (iBinder != null && deathRecipient != null) {
            try {
                Result.Companion companion = Result.INSTANCE;
                HostBindingService hostBindingService = this;
                Result.m3584constructorimpl(Boolean.valueOf(iBinder.unlinkToDeath(deathRecipient, 0)));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m3584constructorimpl(ResultKt.createFailure(th));
            }
        }
        this.death = null;
        this.coreReady = false;
        this.client = null;
        this.session = null;
        ServiceConnection serviceConnection = this.core;
        this.core = null;
        if (this.bound) {
            this.bound = false;
            if (serviceConnection != null) {
                try {
                    Result.Companion companion3 = Result.INSTANCE;
                    HostBindingService hostBindingService2 = this;
                    unbindService(serviceConnection);
                    Result.m3584constructorimpl(Unit.INSTANCE);
                } catch (Throwable th2) {
                    Result.Companion companion4 = Result.INSTANCE;
                    Result.m3584constructorimpl(ResultKt.createFailure(th2));
                }
            }
        }
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        IBinder binder = this.messenger.getBinder();
        Intrinsics.checkNotNullExpressionValue(binder, "getBinder(...)");
        return binder;
    }

    @Override // android.app.Service
    public boolean onUnbind(Intent intent) {
        release();
        return false;
    }

    @Override // android.app.Service
    public void onDestroy() {
        if (instance == this) {
            instance = null;
        }
        release();
        this.main.removeCallbacksAndMessages(null);
        super.onDestroy();
    }
}
