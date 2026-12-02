package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.content.SharedPreferences;
import com.yefeng.majmax.hookprobe.BuildConfig;
import com.yefeng.majmax.hookprobe.GameClients;
import java.util.ArrayList;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: HostClients.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0016\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0005J\u0010\u0010\f\u001a\u00020\b2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0005J\u0016\u0010\r\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0005JA\u0010\u000e\u001a\u0004\u0018\u0001H\u000f\"\u0004\b\u0000\u0010\u000f2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00052\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00112\f\u0010\u0013\u001a\b\u0012\u0004\u0012\u0002H\u000f0\u0014¢\u0006\u0002\u0010\u0015J\u0018\u0010\u0016\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0005H\u0002J\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u00052\u0006\u0010\t\u001a\u00020\nR\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0018"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/HostClients;", "", "<init>", "()V", "boundPackage", "", "ownerPackage", "bind", "", "context", "Landroid/content/Context;", "packageName", BuildConfig.BUILD_TYPE, "noteAuthenticated", "withOwner", "T", "claim", "", "explicit", "action", "Lkotlin/Function0;", "(Landroid/content/Context;Ljava/lang/String;ZZLkotlin/jvm/functions/Function0;)Ljava/lang/Object;", "select", "active", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class HostClients {
    private static volatile String boundPackage;
    private static volatile String ownerPackage;
    public static final HostClients INSTANCE = new HostClients();
    public static final int $stable = 8;

    private HostClients() {
    }

    public final synchronized void bind(Context context, String packageName) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(packageName, "packageName");
        if (!GameClients.supports(packageName)) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
        boundPackage = packageName;
        select(context, packageName);
    }

    public final synchronized void release(String packageName) {
        if (Intrinsics.areEqual(boundPackage, packageName)) {
            boundPackage = null;
        }
    }

    public final synchronized void noteAuthenticated(Context context, String packageName) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(packageName, "packageName");
        if (!GameClients.supports(packageName)) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
    }

    public final synchronized <T> T withOwner(Context context, String packageName, boolean claim, boolean explicit, Function0<? extends T> action) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(packageName, "packageName");
        Intrinsics.checkNotNullParameter(action, "action");
        if (!GameClients.supports(packageName)) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
        String str = boundPackage;
        if (str != null && !Intrinsics.areEqual(str, packageName)) {
            return null;
        }
        String strActive = ownerPackage;
        if (strActive == null) {
            strActive = active(context);
        }
        if (strActive != null && !Intrinsics.areEqual(strActive, packageName) && (!claim || !explicit || str != null)) {
            return null;
        }
        if (ownerPackage == null || !Intrinsics.areEqual(ownerPackage, packageName)) {
            if (!claim) {
                return null;
            }
            select(context, packageName);
        }
        return (T) action.invoke();
    }

    private final void select(Context context, String packageName) {
        boolean zAreEqual = Intrinsics.areEqual(ownerPackage, packageName);
        ownerPackage = packageName;
        SharedPreferences sharedPreferences = context.getSharedPreferences("host_binding", 0);
        if (!Intrinsics.areEqual(sharedPreferences.getString("active_package", null), packageName)) {
            sharedPreferences.edit().putString("active_package", packageName).commit();
        }
        if (zAreEqual) {
            return;
        }
        AiOverlayService.INSTANCE.hostChanged();
    }

    public final String active(Context context) {
        Object objM3584constructorimpl;
        Intrinsics.checkNotNullParameter(context, "context");
        String string = boundPackage;
        if (string == null && (string = ownerPackage) == null) {
            string = context.getSharedPreferences("host_binding", 0).getString("active_package", null);
        }
        if (GameClients.supports(string)) {
            return string;
        }
        String[] strArrPackages = GameClients.packages();
        Intrinsics.checkNotNullExpressionValue(strArrPackages, "packages(...)");
        ArrayList arrayList = new ArrayList();
        for (String str : strArrPackages) {
            String str2 = str;
            try {
                Result.Companion companion = Result.INSTANCE;
                objM3584constructorimpl = Result.m3584constructorimpl(context.getPackageManager().getApplicationInfo(str2, 0));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
            }
            if (Result.m3591isSuccessimpl(objM3584constructorimpl)) {
                arrayList.add(str);
            }
        }
        return (String) CollectionsKt.singleOrNull(arrayList);
    }
}
