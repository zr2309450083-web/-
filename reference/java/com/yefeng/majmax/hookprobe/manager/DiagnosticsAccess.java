package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.net.Uri;
import android.os.Binder;
import android.util.Log;
import com.yefeng.majmax.hookprobe.GameClients;
import java.util.Iterator;
import java.util.concurrent.ConcurrentHashMap;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.jvm.internal.ArrayIteratorKt;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AiEndpointProvider.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u001a\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\n\b\u0002\u0010\u0012\u001a\u0004\u0018\u00010\tR\u0018\u0010\u0004\u001a\n \u0006*\u0004\u0018\u00010\u00050\u0005X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0007R\u000e\u0010\b\u001a\u00020\tX\u0082T¢\u0006\u0002\n\u0000RP\u0010\n\u001aB\u0012\f\u0012\n \u0006*\u0004\u0018\u00010\t0\t\u0012\f\u0012\n \u0006*\u0004\u0018\u00010\f0\f \u0006* \u0012\f\u0012\n \u0006*\u0004\u0018\u00010\t0\t\u0012\f\u0012\n \u0006*\u0004\u0018\u00010\f0\f\u0018\u00010\u000b0\u000bX\u0082\u0004¢\u0006\u0004\n\u0002\u0010\r¨\u0006\u0013"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsAccess;", "", "<init>", "()V", "uri", "Landroid/net/Uri;", "kotlin.jvm.PlatformType", "Landroid/net/Uri;", "TAG", "", "loggedGrants", "Ljava/util/concurrent/ConcurrentHashMap$KeySetView;", "", "Ljava/util/concurrent/ConcurrentHashMap$KeySetView;", "grantToGame", "", "context", "Landroid/content/Context;", "packageName", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class DiagnosticsAccess {
    private static final String TAG = "MajsoulHostVisibility";
    public static final DiagnosticsAccess INSTANCE = new DiagnosticsAccess();
    private static final Uri uri = Uri.parse("content://com.yefeng.majmax.hookprobe.diagnostics/diagnostics_share/host-visibility");
    private static final ConcurrentHashMap.KeySetView<String, Boolean> loggedGrants = ConcurrentHashMap.newKeySet();
    public static final int $stable = 8;

    private DiagnosticsAccess() {
    }

    public static /* synthetic */ void grantToGame$default(DiagnosticsAccess diagnosticsAccess, Context context, String str, int i, Object obj) {
        if ((i & 2) != 0) {
            str = null;
        }
        diagnosticsAccess.grantToGame(context, str);
    }

    public final void grantToGame(Context context, String packageName) {
        Object objM3584constructorimpl;
        Object objValueOf;
        Intrinsics.checkNotNullParameter(context, "context");
        long jClearCallingIdentity = Binder.clearCallingIdentity();
        try {
            Iterator it = ArrayIteratorKt.iterator(packageName == null ? GameClients.packages() : new String[]{packageName});
            while (it.hasNext()) {
                String str = (String) it.next();
                if (GameClients.supports(str)) {
                    try {
                        Result.Companion companion = Result.INSTANCE;
                        DiagnosticsAccess diagnosticsAccess = this;
                        int i = context.getPackageManager().getApplicationInfo(str, 0).uid;
                        String[] packagesForUid = context.getPackageManager().getPackagesForUid(i);
                        if (packagesForUid != null && ArraysKt.contains(packagesForUid, str)) {
                            Uri uri2 = uri;
                            context.grantUriPermission(str, uri2, 1);
                            if (loggedGrants.add(str + ":" + i)) {
                                Log.i(TAG, "visibility_granted package=" + str + " uid=" + i + " uri=" + uri2);
                            }
                            objValueOf = Unit.INSTANCE;
                        } else {
                            objValueOf = Integer.valueOf(Log.w(TAG, "visibility_grant_skipped package=" + str + " uid=" + i + " reason=uid_mapping_mismatch"));
                        }
                        objM3584constructorimpl = Result.m3584constructorimpl(objValueOf);
                    } catch (Throwable th) {
                        Result.Companion companion2 = Result.INSTANCE;
                        objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
                    }
                    Throwable thM3587exceptionOrNullimpl = Result.m3587exceptionOrNullimpl(objM3584constructorimpl);
                    if (thM3587exceptionOrNullimpl != null) {
                        Log.w(TAG, "visibility_grant_failed package=" + str + " uri=" + uri, thM3587exceptionOrNullimpl);
                    }
                }
            }
            Binder.restoreCallingIdentity(jClearCallingIdentity);
        } catch (Throwable th2) {
            Binder.restoreCallingIdentity(jClearCallingIdentity);
            throw th2;
        }
    }
}
