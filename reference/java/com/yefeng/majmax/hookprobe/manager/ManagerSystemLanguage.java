package com.yefeng.majmax.hookprobe.manager;

import android.content.res.Resources;
import android.os.LocaleList;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ManagerLanguage.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\b\u0005\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007J\u0014\u0010\u0004\u001a\u00020\u00052\f\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00070\tJ\u0006\u0010\n\u001a\u00020\u0005J\b\u0010\u000b\u001a\u00020\u0005H\u0002J\r\u0010\f\u001a\u00020\u0005H\u0000¢\u0006\u0002\b\r¨\u0006\u000e"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;", "", "<init>", "()V", "resolve", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "locale", "Ljava/util/Locale;", "locales", "", "current", "fromConfiguration", "sync", "sync$MajsoulHookProbe_arm64Release", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class ManagerSystemLanguage {
    public static final int $stable = 0;
    public static final ManagerSystemLanguage INSTANCE = new ManagerSystemLanguage();

    private ManagerSystemLanguage() {
    }

    public final ManagerLanguage resolve(Locale locale) {
        String lowerCase;
        if (locale == null) {
            return ManagerLanguage.ENGLISH;
        }
        String language = locale.getLanguage();
        if (language != null) {
            lowerCase = language.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        } else {
            lowerCase = null;
        }
        if (Intrinsics.areEqual(lowerCase, "ja")) {
            return ManagerLanguage.JAPANESE;
        }
        if (!Intrinsics.areEqual(lowerCase, "zh")) {
            return ManagerLanguage.ENGLISH;
        }
        ManagerLanguage managerLanguageExplicitOrNull = ManagerLanguageChoice.INSTANCE.fromTag(locale.toLanguageTag()).explicitOrNull();
        return managerLanguageExplicitOrNull == null ? ManagerLanguage.SIMPLIFIED : managerLanguageExplicitOrNull;
    }

    public final ManagerLanguage resolve(List<Locale> locales) {
        Intrinsics.checkNotNullParameter(locales, "locales");
        return resolve((Locale) CollectionsKt.firstOrNull(locales));
    }

    public final ManagerLanguage current() {
        return fromConfiguration();
    }

    private final ManagerLanguage fromConfiguration() {
        Object objM3584constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            ManagerSystemLanguage managerSystemLanguage = this;
            LocaleList locales = Resources.getSystem().getConfiguration().getLocales();
            if (!Boolean.valueOf(locales.size() > 0).booleanValue()) {
                locales = null;
            }
            objM3584constructorimpl = Result.m3584constructorimpl(resolve(locales != null ? locales.get(0) : null));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        ManagerLanguage managerLanguage = ManagerLanguage.SIMPLIFIED;
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = managerLanguage;
        }
        return (ManagerLanguage) objM3584constructorimpl;
    }

    public final ManagerLanguage sync$MajsoulHookProbe_arm64Release() {
        ManagerLanguage managerLanguageCurrent = current();
        ManagerLanguageState.INSTANCE.applySystem$MajsoulHookProbe_arm64Release(managerLanguageCurrent);
        return managerLanguageCurrent;
    }
}
