package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: FloatingBallVisibility.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\nH\u0007J\u0018\u0010\u000b\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u0007\u001a\u00020\bH\u0007R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000¨\u0006\f"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/FloatingBallVisibility;", "", "<init>", "()V", "PREFS", "", "KEY_HIDDEN", "hidden", "", "context", "Landroid/content/Context;", "save", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class FloatingBallVisibility {
    public static final int $stable = 0;
    public static final FloatingBallVisibility INSTANCE = new FloatingBallVisibility();
    public static final String KEY_HIDDEN = "ball_hidden";
    public static final String PREFS = "ai-window";

    private FloatingBallVisibility() {
    }

    @JvmStatic
    public static final boolean hidden(Context context) {
        Object objM3584constructorimpl;
        Intrinsics.checkNotNullParameter(context, "context");
        try {
            Result.Companion companion = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(Boolean.valueOf(context.getSharedPreferences(PREFS, 0).getBoolean(KEY_HIDDEN, false)));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = false;
        }
        return ((Boolean) objM3584constructorimpl).booleanValue();
    }

    @JvmStatic
    public static final boolean save(Context context, boolean hidden) {
        Intrinsics.checkNotNullParameter(context, "context");
        try {
            Result.Companion companion = Result.INSTANCE;
            context.getSharedPreferences(PREFS, 0).edit().putBoolean(KEY_HIDDEN, hidden).apply();
            Result.m3584constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        return hidden(context);
    }
}
