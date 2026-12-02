package com.yefeng.majmax.hookprobe;

import android.app.Activity;
import android.app.ActivityManager;
import android.app.Application;
import android.content.ComponentName;
import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.view.Window;
import com.wind.meditor.utils.NodeValue;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import java.util.WeakHashMap;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes2.dex (local path removed) */
final class TimedGameExit implements Application.ActivityLifecycleCallbacks {
    private static final long FINISH_GRACE_MS = 350;
    private static boolean exitStarted;
    private static TimedGameExit tracker;
    private final Application app;
    private static final Uri ENDPOINT_URI = Uri.parse("content://com.yefeng.majmax.hookprobe.ai/capture");
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final TicketGate GATE = new TicketGate();
    private final Set<Activity> activities = Collections.newSetFromMap(new WeakHashMap());
    private final Set<Activity> finishing = Collections.newSetFromMap(new WeakHashMap());

    @FunctionalInterface
    interface TicketVerifier {
        boolean acknowledge(String str);
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityPaused(Activity activity) {
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivitySaveInstanceState(Activity activity, Bundle bundle) {
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityStopped(Activity activity) {
    }

    private TimedGameExit(Application application) {
        this.app = application;
    }

    static void register(final Application application) {
        if (application == null) {
            return;
        }
        if (Looper.myLooper() == Looper.getMainLooper()) {
            registerOnMain(application);
        } else {
            MAIN.post(new Runnable() { // from class: com.yefeng.majmax.hookprobe.TimedGameExit$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    TimedGameExit.registerOnMain(application);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void registerOnMain(Application application) {
        if (application == null || tracker != null) {
            return;
        }
        TimedGameExit timedGameExit = new TimedGameExit(application);
        tracker = timedGameExit;
        application.registerActivityLifecycleCallbacks(timedGameExit);
        if (exitStarted) {
            tracker.finishOwnTasks();
        }
    }

    static boolean request(final Context context, Bundle bundle, final Runnable runnable) {
        Object obj;
        String str = null;
        if (bundle == null) {
            obj = null;
        } else {
            try {
                obj = bundle.get("timedExitId");
            } catch (RuntimeException unused) {
            }
        }
        if (obj instanceof String) {
            str = (String) obj;
        }
        return GATE.request(str, new TicketVerifier() { // from class: com.yefeng.majmax.hookprobe.TimedGameExit$$ExternalSyntheticLambda0
            @Override // com.yefeng.majmax.hookprobe.TimedGameExit.TicketVerifier
            public final boolean acknowledge(String str2) {
                return TimedGameExit.lambda$request$1(context, str2);
            }
        }, new Runnable() { // from class: com.yefeng.majmax.hookprobe.TimedGameExit$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                TimedGameExit.lambda$request$3(runnable, context);
            }
        });
    }

    static /* synthetic */ boolean lambda$request$1(Context context, String str) {
        Bundle bundle = new Bundle();
        bundle.putString("id", str);
        Bundle bundleCall = context.getContentResolver().call(ENDPOINT_URI, "timedExitAck", (String) null, bundle);
        return bundleCall != null && Boolean.TRUE.equals(bundleCall.get("exit"));
    }

    static /* synthetic */ void lambda$request$3(Runnable runnable, Context context) {
        final Application application = null;
        try {
            runnable.run();
        } finally {
            HostAssistantBinding.stopForTimedExit();
            Context applicationContext = context.getApplicationContext();
            application = applicationContext instanceof Application ? (Application) applicationContext : null;
            MAIN.post(new Runnable() { // from class: com.yefeng.majmax.hookprobe.TimedGameExit$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    TimedGameExit.exitOnMain(application);
                }
            });
        }
    }

    static final class TicketGate {
        private final AtomicInteger state = new AtomicInteger();

        TicketGate() {
        }

        boolean request(String str, TicketVerifier ticketVerifier, Runnable runnable) {
            boolean zAcknowledge;
            if (this.state.get() != 0) {
                return true;
            }
            if (str == null || str.isEmpty()) {
                return false;
            }
            if (!this.state.compareAndSet(0, 1)) {
                return true;
            }
            try {
                zAcknowledge = ticketVerifier.acknowledge(str);
            } catch (RuntimeException unused) {
                zAcknowledge = false;
            }
            if (!zAcknowledge) {
                this.state.set(0);
                return false;
            }
            this.state.set(2);
            runnable.run();
            return true;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void exitOnMain(Application application) {
        registerOnMain(application);
        if (exitStarted) {
            return;
        }
        exitStarted = true;
        MAIN.postDelayed(new Runnable() { // from class: com.yefeng.majmax.hookprobe.TimedGameExit$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                Process.killProcess(Process.myPid());
            }
        }, FINISH_GRACE_MS);
        if (tracker != null) {
            Iterator it = new ArrayList(tracker.activities).iterator();
            while (it.hasNext()) {
                tracker.finishActivity((Activity) it.next());
            }
            tracker.finishOwnTasks();
        }
    }

    private void track(Activity activity) {
        if (this.app.getPackageName().equals(activity.getPackageName())) {
            this.activities.add(activity);
            if (exitStarted) {
                finishActivity(activity);
            }
        }
    }

    private void finishActivity(Activity activity) {
        try {
            Window window = activity.getWindow();
            if (window != null) {
                window.clearFlags(128);
            }
        } catch (RuntimeException unused) {
        }
        try {
            if (activity.isDestroyed() || !this.finishing.add(activity)) {
                return;
            }
            if (activity.isTaskRoot()) {
                activity.finishAndRemoveTask();
            } else {
                activity.finish();
            }
        } catch (RuntimeException unused2) {
        }
    }

    private void finishOwnTasks() {
        List<ActivityManager.AppTask> appTasks;
        try {
            Object systemService = this.app.getSystemService(NodeValue.Application.Activity.TAG_NAME);
            if ((systemService instanceof ActivityManager) && (appTasks = ((ActivityManager) systemService).getAppTasks()) != null) {
                for (ActivityManager.AppTask appTask : appTasks) {
                    try {
                        ActivityManager.RecentTaskInfo taskInfo = appTask.getTaskInfo();
                        ComponentName component = taskInfo == null ? null : taskInfo.baseActivity;
                        if (component == null && taskInfo != null && taskInfo.baseIntent != null) {
                            component = taskInfo.baseIntent.getComponent();
                        }
                        if (component != null && this.app.getPackageName().equals(component.getPackageName())) {
                            appTask.finishAndRemoveTask();
                        }
                    } catch (RuntimeException unused) {
                    }
                }
            }
        } catch (RuntimeException unused2) {
        }
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityCreated(Activity activity, Bundle bundle) {
        track(activity);
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityStarted(Activity activity) {
        track(activity);
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityResumed(Activity activity) {
        track(activity);
    }

    @Override // android.app.Application.ActivityLifecycleCallbacks
    public void onActivityDestroyed(Activity activity) {
        this.activities.remove(activity);
        this.finishing.remove(activity);
    }
}
