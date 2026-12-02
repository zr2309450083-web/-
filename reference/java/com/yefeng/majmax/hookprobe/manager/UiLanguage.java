package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: UiLanguage.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J \u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u00052\u0006\u0010\b\u001a\u00020\u0005H\u0007J\u0010\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0005H\u0007J\b\u0010\f\u001a\u00020\u0005H\u0007J\u0010\u0010\r\u001a\u00020\n2\u0006\u0010\u000e\u001a\u00020\u000fH\u0007J\u0010\u0010\u0010\u001a\u00020\u00052\u0006\u0010\u0011\u001a\u00020\u0005H\u0007J\u0012\u0010\u0012\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u000b\u001a\u00020\u0005H\u0007J\b\u0010\u0013\u001a\u00020\u0014H\u0007J\u0014\u0010\u0015\u001a\u0004\u0018\u00010\u00162\b\u0010\u000b\u001a\u0004\u0018\u00010\u0005H\u0002¨\u0006\u0017"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/UiLanguage;", "", "<init>", "()V", "text", "", "zh", "en", "ja", "applyTag", "", "tag", "currentTag", "refresh", "context", "Landroid/content/Context;", "localizeKnown", "raw", "resolveTag", "followsSystem", "", "explicitLanguageOf", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class UiLanguage {
    public static final int $stable = 0;
    public static final UiLanguage INSTANCE = new UiLanguage();

    private UiLanguage() {
    }

    @JvmStatic
    public static final String text(String zh, String en, String ja) {
        Intrinsics.checkNotNullParameter(zh, "zh");
        Intrinsics.checkNotNullParameter(en, "en");
        Intrinsics.checkNotNullParameter(ja, "ja");
        return ManagerLanguageKt.tr(ManagerLanguageState.INSTANCE.getCurrent(), zh, en, ja);
    }

    @JvmStatic
    public static final void applyTag(String tag) {
        Intrinsics.checkNotNullParameter(tag, "tag");
        ManagerLanguage managerLanguageExplicitLanguageOf = INSTANCE.explicitLanguageOf(tag);
        if (managerLanguageExplicitLanguageOf == null) {
            return;
        }
        ManagerLanguageState.INSTANCE.applySystemLanguageOverride$MajsoulHookProbe_arm64Release(managerLanguageExplicitLanguageOf);
    }

    @JvmStatic
    public static final String currentTag() {
        Object objM3584constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ManagerLanguageState.INSTANCE.getCurrent().getTag());
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        String tag = ManagerLanguage.SIMPLIFIED.getTag();
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = tag;
        }
        return (String) objM3584constructorimpl;
    }

    @JvmStatic
    public static final void refresh(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        try {
            Result.Companion companion = Result.INSTANCE;
            ManagerLanguageState.INSTANCE.load(context);
            Result.m3584constructorimpl(ManagerLanguageState.syncSystemLanguage$default(ManagerLanguageState.INSTANCE, null, 1, null));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
    }

    @JvmStatic
    public static final String localizeKnown(String raw) {
        Intrinsics.checkNotNullParameter(raw, "raw");
        return ManagerLanguageText.INSTANCE.trim(raw, ManagerLanguageState.INSTANCE.getCurrent());
    }

    @JvmStatic
    public static final String resolveTag(String tag) {
        Intrinsics.checkNotNullParameter(tag, "tag");
        ManagerLanguage managerLanguageExplicitLanguageOf = INSTANCE.explicitLanguageOf(tag);
        if (managerLanguageExplicitLanguageOf != null) {
            return managerLanguageExplicitLanguageOf.getTag();
        }
        return null;
    }

    @JvmStatic
    public static final boolean followsSystem() {
        return ManagerLanguageState.INSTANCE.getFollowsSystem();
    }

    private final ManagerLanguage explicitLanguageOf(String tag) {
        return ManagerLanguageChoice.INSTANCE.fromTag(tag).explicitOrNull();
    }
}
