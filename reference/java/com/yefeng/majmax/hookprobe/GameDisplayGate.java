package com.yefeng.majmax.hookprobe;

import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import com.yefeng.majmax.hookprobe.manager.AutoDiscardController;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes2.dex (local path removed) */
final class GameDisplayGate {
    private static final Uri ENDPOINT = Uri.parse("content://com.yefeng.majmax.hookprobe.ai/capture");
    static final long[] RETRY_DELAYS_MS = {500, 1000, AutoDiscardController.REJECT_DEDUPE_MS, 4000};
    static final int SOURCE_SELECTION = 2;
    static final int SOURCE_SERVICE = 1;
    static final int SOURCE_UNKNOWN = 0;
    private int attempt;
    private boolean decided;
    private boolean handedOver;
    private volatile Context lastContext;
    private final Listener listener;
    private boolean retryArmed;
    private final AtomicBoolean querying = new AtomicBoolean();
    private final Object lock = new Object();
    private Mode mode = Mode.UNKNOWN;
    private int source = 0;
    private String nonce = "";
    private String overlayError = "";
    private final Runnable retryTick = new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameDisplayGate.1
        @Override // java.lang.Runnable
        public void run() {
            synchronized (GameDisplayGate.this.lock) {
                GameDisplayGate.this.retryArmed = false;
            }
            Context context = GameDisplayGate.this.lastContext;
            if (context != null) {
                GameDisplayGate.this.requestMode(context);
            }
        }
    };
    private final Handler main = new Handler(Looper.getMainLooper());

    interface Listener {
        void onHookModeConfirmed();
    }

    enum Mode {
        UNKNOWN,
        HOOK,
        OVERLAY
    }

    GameDisplayGate(Listener listener) {
        this.listener = listener;
    }

    static GameDisplayGate forHook(final Runnable runnable) {
        return new GameDisplayGate(new Listener() { // from class: com.yefeng.majmax.hookprobe.GameDisplayGate$$ExternalSyntheticLambda0
            @Override // com.yefeng.majmax.hookprobe.GameDisplayGate.Listener
            public final void onHookModeConfirmed() {
                runnable.run();
            }
        });
    }

    Mode getMode() {
        Mode mode;
        synchronized (this.lock) {
            mode = this.mode;
        }
        return mode;
    }

    int getSource() {
        int i;
        synchronized (this.lock) {
            i = this.source;
        }
        return i;
    }

    String getOverlayError() {
        String str;
        synchronized (this.lock) {
            str = this.overlayError;
        }
        return str;
    }

    boolean isDecided() {
        boolean z;
        synchronized (this.lock) {
            z = this.decided;
        }
        return z;
    }

    boolean hookSelected() {
        boolean z;
        synchronized (this.lock) {
            z = this.decided && this.mode == Mode.HOOK;
        }
        return z;
    }

    boolean overlaySelected() {
        boolean z;
        synchronized (this.lock) {
            z = this.decided && this.mode == Mode.OVERLAY;
        }
        return z;
    }

    void requestMode(Context context) {
        boolean z;
        if (context == null) {
            return;
        }
        this.lastContext = context.getApplicationContext();
        synchronized (this.lock) {
            z = this.decided;
        }
        if (z) {
            maybeHandOver();
        } else if (this.querying.compareAndSet(false, true)) {
            final Context context2 = this.lastContext;
            Thread thread = new Thread(new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameDisplayGate$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$requestMode$2(context2);
                }
            }, "majmax-display-mode");
            thread.setDaemon(true);
            thread.start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$requestMode$2(Context context) {
        final Bundle bundleCall = null;
        try {
            bundleCall = context.getContentResolver().call(ENDPOINT, "displayMode", (String) null, new Bundle());
        } catch (Error | RuntimeException unused) {
        }
        this.main.post(new Runnable() { // from class: com.yefeng.majmax.hookprobe.GameDisplayGate$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$requestMode$1(bundleCall);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$requestMode$1(Bundle bundle) {
        this.querying.set(false);
        if (bundle != null && apply(bundle)) {
            maybeHandOver();
        } else {
            scheduleRetry();
        }
    }

    boolean apply(Bundle bundle) {
        Mode mode;
        if (bundle == null) {
            return isDecided();
        }
        if ("unreachable".equals(bundle.getString("state", ""))) {
            return isDecided();
        }
        String string = bundle.getString("mode");
        if (string == null) {
            string = bundle.getString("displayMode");
        }
        if (string == null) {
            return isDecided();
        }
        if ("overlay".equals(string)) {
            mode = Mode.OVERLAY;
        } else {
            if (!"hook".equals(string)) {
                return isDecided();
            }
            mode = Mode.HOOK;
        }
        boolean zContainsKey = bundle.containsKey("displaySource");
        int i = zContainsKey ? bundle.getInt("displaySource", 0) : -1;
        if (zContainsKey && i == 0) {
            return isDecided();
        }
        String string2 = bundle.getString("displayNonce", "");
        if (string2 == null) {
            string2 = "";
        }
        synchronized (this.lock) {
            if (this.decided) {
                updateOverlayErrorLocked(bundle);
                return true;
            }
            HookDiagnostics.event("INFO", "hook.display", "DISPLAY_DECIDED", HookDiagnostics.fields("reason", "mode=" + string + " source=" + i));
            this.mode = mode;
            this.nonce = string2;
            if (!zContainsKey) {
                i = 0;
            }
            this.source = i;
            updateOverlayErrorLocked(bundle);
            this.decided = true;
            HostAssistantBinding.managerAvailable();
            this.attempt = 0;
            return true;
        }
    }

    private void updateOverlayErrorLocked(Bundle bundle) {
        String string = bundle.getString("overlayError", "");
        this.overlayError = string != null ? string : "";
    }

    private void scheduleRetry() {
        synchronized (this.lock) {
            if (!this.decided && !this.retryArmed && this.lastContext != null) {
                this.retryArmed = true;
                int i = this.attempt;
                long[] jArr = RETRY_DELAYS_MS;
                long j = jArr[Math.min(i, jArr.length - 1)];
                int i2 = this.attempt;
                if (i2 < jArr.length) {
                    this.attempt = i2 + 1;
                }
                this.main.removeCallbacks(this.retryTick);
                this.main.postDelayed(this.retryTick, j);
            }
        }
    }

    private void maybeHandOver() {
        synchronized (this.lock) {
            if (!this.handedOver && this.decided && this.mode == Mode.HOOK) {
                this.handedOver = true;
                this.listener.onHookModeConfirmed();
            }
        }
    }

    String describe() {
        String string;
        synchronized (this.lock) {
            StringBuilder sb = new StringBuilder("mode=");
            sb.append(this.mode.name().toLowerCase(Locale.ROOT));
            sb.append(";source=").append(this.source);
            sb.append(";decided=").append(this.decided);
            if (!this.overlayError.isEmpty()) {
                sb.append(";error=").append(this.overlayError);
            }
            string = sb.toString();
        }
        return string;
    }
}
