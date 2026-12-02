package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AutoRematchSettings.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0005\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\nJ\u0016\u0010\u000b\u001a\u00020\f2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\r\u001a\u00020\bJ\u000e\u0010\u000e\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\nJ\u0016\u0010\u000f\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u0010\u001a\u00020\bR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u0011"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/AutoRematchSettings;", "", "<init>", "()V", "PREFS", "", "KEY_ENABLED", "read", "", "context", "Landroid/content/Context;", "save", "", "enabled", "publish", "active", "demo", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class AutoRematchSettings {
    public static final int $stable = 0;
    public static final AutoRematchSettings INSTANCE = new AutoRematchSettings();
    private static final String KEY_ENABLED = "enabled";
    private static final String PREFS = "auto-rematch";

    private AutoRematchSettings() {
    }

    public final boolean read(Context context) {
        Object objM3584constructorimpl;
        Intrinsics.checkNotNullParameter(context, "context");
        try {
            Result.Companion companion = Result.INSTANCE;
            AutoRematchSettings autoRematchSettings = this;
            objM3584constructorimpl = Result.m3584constructorimpl(Boolean.valueOf(context.getSharedPreferences(PREFS, 0).getBoolean("enabled", false)));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = false;
        }
        return ((Boolean) objM3584constructorimpl).booleanValue();
    }

    public final void save(Context context, boolean enabled) {
        Intrinsics.checkNotNullParameter(context, "context");
        try {
            Result.Companion companion = Result.INSTANCE;
            AutoRematchSettings autoRematchSettings = this;
            context.getSharedPreferences(PREFS, 0).edit().putBoolean("enabled", enabled).apply();
            Result.m3584constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        AutoRematchState.INSTANCE.getMutable$MajsoulHookProbe_arm64Release().setValue(Boolean.valueOf(read(context)));
    }

    public final boolean publish(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        boolean z = read(context);
        AutoRematchState.INSTANCE.getMutable$MajsoulHookProbe_arm64Release().setValue(Boolean.valueOf(z));
        return z;
    }

    public final boolean active(Context context, boolean demo) {
        Intrinsics.checkNotNullParameter(context, "context");
        return !demo && read(context);
    }
}
