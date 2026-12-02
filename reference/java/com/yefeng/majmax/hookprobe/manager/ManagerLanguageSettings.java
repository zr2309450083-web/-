package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ManagerLanguage.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\nJ\u0016\u0010\u000b\u001a\u00020\f2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\r\u001a\u00020\bR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u000e"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageSettings;", "", "<init>", "()V", "PREFS", "", "KEY_LANGUAGE", "readChoice", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;", "context", "Landroid/content/Context;", "save", "", "choice", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class ManagerLanguageSettings {
    public static final int $stable = 0;
    public static final ManagerLanguageSettings INSTANCE = new ManagerLanguageSettings();
    private static final String KEY_LANGUAGE = "language";
    private static final String PREFS = "manager-language";

    private ManagerLanguageSettings() {
    }

    public final ManagerLanguageChoice readChoice(Context context) {
        Object objM3584constructorimpl;
        Intrinsics.checkNotNullParameter(context, "context");
        try {
            Result.Companion companion = Result.INSTANCE;
            ManagerLanguageSettings managerLanguageSettings = this;
            objM3584constructorimpl = Result.m3584constructorimpl(ManagerLanguageChoice.INSTANCE.fromStored(context.getSharedPreferences(PREFS, 0).getString(KEY_LANGUAGE, null)));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        ManagerLanguageChoice managerLanguageChoice = ManagerLanguageChoice.SYSTEM;
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = managerLanguageChoice;
        }
        return (ManagerLanguageChoice) objM3584constructorimpl;
    }

    public final void save(Context context, ManagerLanguageChoice choice) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(choice, "choice");
        context.getSharedPreferences(PREFS, 0).edit().putString(KEY_LANGUAGE, choice.getTag()).commit();
    }
}
