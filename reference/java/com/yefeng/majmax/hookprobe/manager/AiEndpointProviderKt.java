package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.os.Bundle;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: AiEndpointProvider.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\u0016\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u001a\u0014\u0010\u0004\u001a\u00020\u0005*\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0000\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0080T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0001X\u0080T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0003\u001a\u00020\u0001X\u0080T¢\u0006\u0002\n\u0000¨\u0006\b"}, d2 = {"KEY_UI_LANGUAGE", "", "KEY_NAMING", "DISPLAY_MODE_UNAVAILABLE", "putUiLanguage", "Landroid/os/Bundle;", "context", "Landroid/content/Context;", "MajsoulHookProbe_arm64Release"}, k = 2, mv = {2, 0, 0}, xi = 48)
public final class AiEndpointProviderKt {
    public static final String DISPLAY_MODE_UNAVAILABLE = "display_mode_unavailable";
    public static final String KEY_NAMING = "naming";
    public static final String KEY_UI_LANGUAGE = "uiLanguage";

    public static final Bundle putUiLanguage(Bundle bundle, Context context) {
        Object objM3584constructorimpl;
        Intrinsics.checkNotNullParameter(bundle, "<this>");
        Intrinsics.checkNotNullParameter(context, "context");
        try {
            Result.Companion companion = Result.INSTANCE;
            UiLanguage.refresh(context);
            objM3584constructorimpl = Result.m3584constructorimpl(UiLanguage.currentTag());
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = null;
        }
        String str = (String) objM3584constructorimpl;
        String str2 = str;
        if (str2 != null && !StringsKt.isBlank(str2)) {
            bundle.putString(KEY_UI_LANGUAGE, str);
        }
        bundle.putString("uiLanguageChoice", ManagerLanguageSettings.INSTANCE.readChoice(context).getTag());
        return bundle;
    }
}
