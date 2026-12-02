package com.yefeng.majmax.hookprobe;

import android.app.Activity;
import android.app.Application;
import android.content.ComponentName;
import android.content.Intent;
import android.content.ServiceConnection;
import android.content.pm.PackageManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.Message;
import android.os.Messenger;
import android.os.RemoteException;
import java.util.Collections;
import java.util.IdentityHashMap;
import java.util.Objects;
import java.util.Set;
import java.util.UUID;

/* JADX INFO: loaded from: classes2.dex (local path removed) */
final class HostAssistantBinding implements Application.ActivityLifecycleCallbacks {
    private static final String MANAGER = "com.yefeng.majmax.hookprobe";
    private static volatile HostAssistantBinding instance;
    private static volatile boolean timedExitStopped;
    private final Application app;
    private boolean backgroundReleased;
    private boolean bridgeAttempted;
    private ServiceConnection connection;
    private int failures;
    private Messenger remote;
    private Messenger replies;
    private Activity resumed;
    private boolean stopped;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final String session = UUID.randomUUID().toString();
    private final Set<Activity> visible = Collections.newSetFromMap(new IdentityHashMap());
    private final Runnable retry = new Runnable() { // from class: com.yefeng.majmax.hookprobe.HostAssistantBinding$$ExternalSyntheticLambda0
        @Override // java.lang.Runnable
        public final void run() {
            this.f$0.bind();
        }
    };
    private final Runnable timeout = new Runnable() { // from class: com.yefeng.majmax.hookprobe.HostAssistantBinding$$ExternalSyntheticLambda1
        @Override // java.lang.Runnable
        public final void run() {
            this.f$0.failed();
        }
    };
    private final Runnable release = new Runnable() { // from class: com.yefeng.majmax.hookprobe.HostAssistantBinding$$ExternalSyntheticLambda2
        @Override // java.lang.Runnable
        public final void run() {
            this.f$0.lambda$new$1();
        }
    };
    private final Runnable bridge = new Runnable() { // from class: com.yefeng.majmax.hookprobe.HostAssistantBinding$$ExternalSyntheticLambda3
        @Override // java.lang.Runnable
        public final void run() {
            this.f$0.lambda$new$2();
        }
    };

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityCreated(Activity activity, Bundle bundle) {
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivitySaveInstanceState(Activity activity, Bundle bundle) {
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityStarted(Activity activity) {
    }

    static void register(Application application) {
        if (timedExitStopped || instance != null) {
            return;
        }
        application.registerActivityLifecycleCallbacks(new HostAssistantBinding(application));
    }

    static void stopForTimedExit() {
        timedExitStopped = true;
        final HostAssistantBinding hostAssistantBinding = instance;
        if (hostAssistantBinding == null) {
            return;
        }
        if (Looper.myLooper() == Looper.getMainLooper()) {
            hostAssistantBinding.stopOnMain();
            return;
        }
        Handler handler = hostAssistantBinding.main;
        Objects.requireNonNull(hostAssistantBinding);
        handler.post(new Runnable() { // from class: com.yefeng.majmax.hookprobe.HostAssistantBinding$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.stopOnMain();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void stopOnMain() {
        this.stopped = true;
        this.main.removeCallbacks(this.release);
        unbind();
        this.visible.clear();
        this.resumed = null;
        this.app.unregisterActivityLifecycleCallbacks(this);
        if (instance == this) {
            instance = null;
        }
    }

    static void managerAvailable() {
        final HostAssistantBinding hostAssistantBinding = instance;
        if (hostAssistantBinding == null) {
            return;
        }
        hostAssistantBinding.main.post(new Runnable() { // from class: com.yefeng.majmax.hookprobe.HostAssistantBinding$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                HostAssistantBinding.lambda$managerAvailable$0(this.f$0);
            }
        });
    }

    static /* synthetic */ void lambda$managerAvailable$0(HostAssistantBinding hostAssistantBinding) {
        if (timedExitStopped || hostAssistantBinding.stopped || hostAssistantBinding.failures < 5) {
            return;
        }
        hostAssistantBinding.failures = 0;
        hostAssistantBinding.trace("HOST_BIND_RECOVERED", "provider_became_available");
        hostAssistantBinding.bind();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$new$1() {
        this.backgroundReleased = true;
        unbind();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$new$2() {
        Activity activity = this.resumed;
        if (timedExitStopped || this.stopped || this.bridgeAttempted || this.failures < 2 || activity == null || activity.isFinishing() || activity.isDestroyed()) {
            return;
        }
        this.bridgeAttempted = true;
        try {
            activity.startActivityForResult(new Intent().setComponent(new ComponentName("com.yefeng.majmax.hookprobe", "com.yefeng.majmax.hookprobe.manager.HostWakeActivity")), 19784);
            trace("HOST_WAKE_REQUESTED", "foreground_bind_failed");
        } catch (RuntimeException e) {
            trace("HOST_WAKE_FAILED", e.toString());
        }
    }

    HostAssistantBinding(Application application) {
        this.app = application;
        instance = this;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void trace(String str, String str2) {
        HookDiagnostics.event("INFO", "hook.binding", str, HookDiagnostics.fields("reason", str2));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void bind() {
        if (timedExitStopped || this.stopped || this.visible.isEmpty() || this.connection != null || this.failures >= 5) {
            return;
        }
        trace("HOST_BIND_ATTEMPT", "attempt=" + (this.failures + 1));
        final ServiceConnection serviceConnection = new ServiceConnection() { // from class: com.yefeng.majmax.hookprobe.HostAssistantBinding.1
            @Override // android.content.ServiceConnection
            public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
                if (HostAssistantBinding.timedExitStopped || HostAssistantBinding.this.stopped || HostAssistantBinding.this.connection != this) {
                    return;
                }
                HostAssistantBinding.this.trace("HOST_BIND_CONNECTED", componentName.flattenToShortString());
                Message messageObtain = Message.obtain((Handler) null, 1);
                messageObtain.replyTo = HostAssistantBinding.this.replies;
                Bundle bundle = new Bundle();
                bundle.putString("session", HostAssistantBinding.this.session);
                messageObtain.setData(bundle);
                try {
                    HostAssistantBinding.this.remote = new Messenger(iBinder);
                    HostAssistantBinding.this.remote.send(messageObtain);
                } catch (RemoteException unused) {
                    HostAssistantBinding.this.failed();
                }
            }

            @Override // android.content.ServiceConnection
            public void onServiceDisconnected(ComponentName componentName) {
                if (HostAssistantBinding.this.connection == this) {
                    HostAssistantBinding.this.failed();
                }
            }

            @Override // android.content.ServiceConnection
            public void onBindingDied(ComponentName componentName) {
                if (HostAssistantBinding.this.connection == this) {
                    HostAssistantBinding.this.failed();
                }
            }

            @Override // android.content.ServiceConnection
            public void onNullBinding(ComponentName componentName) {
                if (HostAssistantBinding.this.connection == this) {
                    HostAssistantBinding.this.failed();
                }
            }
        };
        this.connection = serviceConnection;
        this.replies = new Messenger(new Handler(Looper.getMainLooper(), new Handler.Callback() { // from class: com.yefeng.majmax.hookprobe.HostAssistantBinding$$ExternalSyntheticLambda6
            @Override // android.os.Handler.Callback
            public final boolean handleMessage(Message message) {
                return this.f$0.lambda$bind$3(serviceConnection, message);
            }
        }));
        try {
            boolean zBindService = this.app.bindService(new Intent().setComponent(new ComponentName("com.yefeng.majmax.hookprobe", "com.yefeng.majmax.hookprobe.manager.HostBindingService")), serviceConnection, 1);
            trace("HOST_BIND_ACCEPTED", String.valueOf(zBindService));
            if (!zBindService) {
                failed();
            } else {
                this.main.postDelayed(this.timeout, 10000L);
            }
        } catch (RuntimeException e) {
            trace("HOST_BIND_FAILED", e.toString());
            failed();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean lambda$bind$3(ServiceConnection serviceConnection, Message message) {
        if (!timedExitStopped && !this.stopped && this.connection == serviceConnection) {
            try {
                if (message.sendingUid != this.app.getPackageManager().getApplicationInfo("com.yefeng.majmax.hookprobe", 0).uid) {
                    return true;
                }
                if (message.what == 1) {
                    trace("HOST_BIND_ACK", "ready");
                    this.main.removeCallbacks(this.timeout);
                    this.failures = 0;
                } else if (message.what == 2) {
                    this.stopped = true;
                    unbind();
                } else if (message.what == 3) {
                    failed();
                }
            } catch (PackageManager.NameNotFoundException unused) {
            }
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void failed() {
        int i;
        if (timedExitStopped) {
            return;
        }
        trace("HOST_BIND_FAILED", "timeout_or_disconnect attempt=" + (this.failures + 1));
        unbind();
        int i2 = this.failures + 1;
        this.failures = i2;
        if (!this.stopped && i2 >= 2 && !this.bridgeAttempted) {
            this.main.postDelayed(this.bridge, 250L);
        }
        if (this.stopped || this.visible.isEmpty() || (i = this.failures) >= 5) {
            return;
        }
        this.main.postDelayed(this.retry, Math.min(8000L, 500 << (i - 1)));
    }

    private void unbind() {
        this.main.removeCallbacks(this.retry);
        this.main.removeCallbacks(this.timeout);
        this.main.removeCallbacks(this.bridge);
        if (this.remote != null) {
            Message messageObtain = Message.obtain((Handler) null, 4);
            messageObtain.replyTo = this.replies;
            try {
                this.remote.send(messageObtain);
            } catch (RemoteException unused) {
            }
            this.remote = null;
        }
        ServiceConnection serviceConnection = this.connection;
        this.connection = null;
        if (serviceConnection != null) {
            try {
                this.app.unbindService(serviceConnection);
            } catch (RuntimeException unused2) {
            }
        }
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityResumed(Activity activity) {
        if (timedExitStopped) {
            return;
        }
        if (this.backgroundReleased) {
            this.failures = 0;
            this.backgroundReleased = false;
        }
        this.resumed = activity;
        this.visible.add(activity);
        this.main.removeCallbacks(this.release);
        bind();
        if (this.stopped || this.failures < 2 || this.bridgeAttempted) {
            return;
        }
        this.main.postDelayed(this.bridge, 250L);
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityStopped(Activity activity) {
        if (timedExitStopped) {
            return;
        }
        if (this.resumed == activity) {
            this.resumed = null;
        }
        this.visible.remove(activity);
        if (this.visible.isEmpty()) {
            this.main.removeCallbacks(this.retry);
            this.main.postDelayed(this.release, 5000L);
        }
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityDestroyed(Activity activity) {
        onActivityStopped(activity);
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityPaused(Activity activity) {
        if (this.resumed == activity) {
            this.resumed = null;
        }
        this.main.removeCallbacks(this.bridge);
    }
}
