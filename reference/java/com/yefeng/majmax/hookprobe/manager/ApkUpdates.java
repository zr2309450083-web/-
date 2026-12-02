package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.ProviderInfo;
import android.content.pm.Signature;
import android.content.pm.SigningInfo;
import android.net.Uri;
import android.os.Build;
import android.os.SystemClock;
import androidx.core.content.FileProvider;
import com.yefeng.majmax.hookprobe.BuildConfig;
import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.Set;
import java.util.concurrent.CancellationException;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.SetsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.io.FilesKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.CoroutineStart;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.JobKt;
import kotlinx.coroutines.SupervisorKt;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;

/* JADX INFO: compiled from: ApkUpdates.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000f\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0016\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0014J\u0006\u0010\u0015\u001a\u00020\u0010J\u000e\u0010\u0016\u001a\u00020\u00102\u0006\u0010\u0013\u001a\u00020\u0014J%\u0010\u0017\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u0013\u001a\u00020\u0014H\u0000¢\u0006\u0002\b\u001aJ-\u0010\u001b\u001a\u00020\u00102\u0006\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020!2\u0006\u0010\"\u001a\u00020#H\u0000¢\u0006\u0002\b$J\u0016\u0010%\u001a\u00020&2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0018\u001a\u00020\u0019R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0017\u0010\t\u001a\b\u0012\u0004\u0012\u00020\b0\n¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006'"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates;", "", "<init>", "()V", "scope", "Lkotlinx/coroutines/CoroutineScope;", "mutableState", "Lkotlinx/coroutines/flow/MutableStateFlow;", "Lcom/yefeng/majmax/hookprobe/manager/ApkTransfer;", "state", "Lkotlinx/coroutines/flow/StateFlow;", "getState", "()Lkotlinx/coroutines/flow/StateFlow;", "job", "Lkotlinx/coroutines/Job;", "download", "", "context", "Landroid/content/Context;", BuildConfig.BUILD_TYPE, "Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;", "cancel", "discardInvalid", "verify", "file", "Ljava/io/File;", "verify$MajsoulHookProbe_arm64Release", "validateIdentity", "packageName", "", "currentVersion", "", "archive", "Landroid/content/pm/PackageInfo;", "expectedVersion", "", "validateIdentity$MajsoulHookProbe_arm64Release", "installIntent", "Landroid/content/Intent;", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class ApkUpdates {
    public static final int $stable;
    private static Job job;
    private static final MutableStateFlow<ApkTransfer> mutableState;
    private static final StateFlow<ApkTransfer> state;
    public static final ApkUpdates INSTANCE = new ApkUpdates();
    private static final CoroutineScope scope = CoroutineScopeKt.CoroutineScope(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null).plus(Dispatchers.getIO()));

    private ApkUpdates() {
    }

    static {
        MutableStateFlow<ApkTransfer> MutableStateFlow = StateFlowKt.MutableStateFlow(new ApkTransfer(null, false, 0L, 0L, null, null, 63, null));
        mutableState = MutableStateFlow;
        state = FlowKt.asStateFlow(MutableStateFlow);
        $stable = 8;
    }

    public final StateFlow<ApkTransfer> getState() {
        return state;
    }

    public final synchronized void download(Context context, ApkRelease release) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(release, BuildConfig.BUILD_TYPE);
        Job job2 = job;
        if (job2 == null || !job2.isActive()) {
            Context applicationContext = context.getApplicationContext();
            mutableState.setValue(new ApkTransfer(release, true, 0L, 0L, null, null, 60, null));
            job = BuildersKt.launch$default(scope, (CoroutineContext) null, (CoroutineStart) null, new AnonymousClass1(applicationContext, release, null), 3, (Object) null);
        }
    }

    /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.ApkUpdates$download$1, reason: invalid class name */
    /* JADX INFO: compiled from: ApkUpdates.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
    @DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.ApkUpdates$download$1", f = "ApkUpdates.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Context $app;
        final /* synthetic */ ApkRelease $release;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(Context context, ApkRelease apkRelease, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$app = context;
            this.$release = apkRelease;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            Continuation<Unit> anonymousClass1 = new AnonymousClass1(this.$app, this.$release, continuation);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:25:0x00a6 A[Catch: all -> 0x0183, Exception -> 0x0185, CancellationException -> 0x01c1, TryCatch #4 {CancellationException -> 0x01c1, Exception -> 0x0185, blocks: (B:5:0x0042, B:7:0x0053, B:9:0x0061, B:11:0x0067, B:14:0x006e, B:15:0x0079, B:16:0x007a, B:18:0x0080, B:23:0x00a0, B:34:0x00f2, B:36:0x00ff, B:38:0x010a, B:40:0x0112, B:42:0x0121, B:44:0x0130, B:45:0x0133, B:46:0x0136, B:47:0x013e, B:49:0x0144, B:50:0x014e, B:22:0x0096, B:25:0x00a6, B:27:0x00d9, B:30:0x00e0, B:31:0x00eb, B:32:0x00ec, B:51:0x016b, B:52:0x0176, B:53:0x0177, B:54:0x0182), top: B:77:0x0042, outer: #1 }] */
        /* JADX WARN: Code duplicated, block: B:51:0x016b A[Catch: all -> 0x0183, Exception -> 0x0185, CancellationException -> 0x01c1, TryCatch #4 {CancellationException -> 0x01c1, Exception -> 0x0185, blocks: (B:5:0x0042, B:7:0x0053, B:9:0x0061, B:11:0x0067, B:14:0x006e, B:15:0x0079, B:16:0x007a, B:18:0x0080, B:23:0x00a0, B:34:0x00f2, B:36:0x00ff, B:38:0x010a, B:40:0x0112, B:42:0x0121, B:44:0x0130, B:45:0x0133, B:46:0x0136, B:47:0x013e, B:49:0x0144, B:50:0x014e, B:22:0x0096, B:25:0x00a6, B:27:0x00d9, B:30:0x00e0, B:31:0x00eb, B:32:0x00ec, B:51:0x016b, B:52:0x0176, B:53:0x0177, B:54:0x0182), top: B:77:0x0042, outer: #1 }] */
        public final Object invokeSuspend(Object obj) throws Throwable {
            String message;
            String strTake;
            Object objM3584constructorimpl;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            final CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            File file = new File(this.$app.getCacheDir(), "updates");
            File file2 = new File(file, "update.part");
            File file3 = new File(file, "update-" + this.$release.getVersionCode() + ".apk");
            try {
                try {
                    if (!StringsKt.startsWith$default(this.$release.getUrl(), "https://github.com/YeFeng233/lsp-majsoul-unlock/releases/download/", false, 2, (Object) null) || !GitHubConnection.INSTANCE.isOrigin(this.$release.getUrl())) {
                        throw new IllegalArgumentException("安装包必须来自当前仓库的发布附件".toString());
                    }
                    if (!file.isDirectory() && !file.mkdirs()) {
                        throw new IllegalStateException("无法创建更新目录".toString());
                    }
                    if (file3.isFile()) {
                        Context context = this.$app;
                        ApkRelease apkRelease = this.$release;
                        try {
                            Result.Companion companion = Result.INSTANCE;
                            ApkUpdates apkUpdates = ApkUpdates.INSTANCE;
                            Intrinsics.checkNotNull(context);
                            apkUpdates.verify$MajsoulHookProbe_arm64Release(context, file3, apkRelease);
                            objM3584constructorimpl = Result.m3584constructorimpl(Unit.INSTANCE);
                        } catch (Throwable th) {
                            Result.Companion companion2 = Result.INSTANCE;
                            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
                        }
                        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
                            final Ref.LongRef longRef = new Ref.LongRef();
                            GitHubConnection gitHubConnection = GitHubConnection.INSTANCE;
                            Context context2 = this.$app;
                            Intrinsics.checkNotNull(context2);
                            String url = this.$release.getUrl();
                            final ApkRelease apkRelease2 = this.$release;
                            Function2<? super Long, ? super Long, Unit> function2 = new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ApkUpdates$download$1$$ExternalSyntheticLambda0
                                public final Object invoke(Object obj2, Object obj3) {
                                    return ApkUpdates.AnonymousClass1.invokeSuspend$lambda$4(coroutineScope, longRef, apkRelease2, ((Long) obj2).longValue(), ((Long) obj3).longValue());
                                }
                            };
                            final Context context3 = this.$app;
                            final ApkRelease apkRelease3 = this.$release;
                            gitHubConnection.downloadApk(context2, url, file2, function2, new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.ApkUpdates$download$1$$ExternalSyntheticLambda1
                                public final Object invoke(Object obj2) {
                                    return ApkUpdates.AnonymousClass1.invokeSuspend$lambda$5(context3, apkRelease3, (File) obj2);
                                }
                            });
                            JobKt.ensureActive(coroutineScope.getCoroutineContext());
                            if (file3.exists() && !file3.delete()) {
                                throw new IllegalStateException("无法替换安装包".toString());
                            }
                            if (!file2.renameTo(file3)) {
                                throw new IllegalStateException("无法保存安装包".toString());
                            }
                        }
                    } else {
                        final Ref.LongRef longRef2 = new Ref.LongRef();
                        GitHubConnection gitHubConnection2 = GitHubConnection.INSTANCE;
                        Context context4 = this.$app;
                        Intrinsics.checkNotNull(context4);
                        String url2 = this.$release.getUrl();
                        final ApkRelease apkRelease4 = this.$release;
                        Function2<? super Long, ? super Long, Unit> function3 = new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ApkUpdates$download$1$$ExternalSyntheticLambda0
                            public final Object invoke(Object obj2, Object obj3) {
                                return ApkUpdates.AnonymousClass1.invokeSuspend$lambda$4(coroutineScope, longRef2, apkRelease4, ((Long) obj2).longValue(), ((Long) obj3).longValue());
                            }
                        };
                        final Context context5 = this.$app;
                        final ApkRelease apkRelease5 = this.$release;
                        gitHubConnection2.downloadApk(context4, url2, file2, function3, new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.ApkUpdates$download$1$$ExternalSyntheticLambda1
                            public final Object invoke(Object obj2) {
                                return ApkUpdates.AnonymousClass1.invokeSuspend$lambda$5(context5, apkRelease5, (File) obj2);
                            }
                        });
                        JobKt.ensureActive(coroutineScope.getCoroutineContext());
                        if (file3.exists()) {
                            throw new IllegalStateException("无法替换安装包".toString());
                        }
                        if (!file2.renameTo(file3)) {
                            throw new IllegalStateException("无法保存安装包".toString());
                        }
                    }
                    JobKt.ensureActive(coroutineScope.getCoroutineContext());
                    File[] fileArrListFiles = file.listFiles();
                    if (fileArrListFiles != null) {
                        ArrayList arrayList = new ArrayList();
                        for (File file4 : fileArrListFiles) {
                            if (!Intrinsics.areEqual(file4, file3)) {
                                String name = file4.getName();
                                Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
                                if (StringsKt.startsWith$default(name, "update-", false, 2, (Object) null)) {
                                    Intrinsics.checkNotNull(file4);
                                    if (Intrinsics.areEqual(FilesKt.getExtension(file4), "apk")) {
                                        arrayList.add(file4);
                                    }
                                }
                            }
                        }
                        Iterator it = arrayList.iterator();
                        while (it.hasNext()) {
                            ((File) it.next()).delete();
                        }
                    }
                    ApkUpdates.mutableState.setValue(new ApkTransfer(this.$release, false, file3.length(), file3.length(), file3, null, 34, null));
                    file2.delete();
                    return Unit.INSTANCE;
                } catch (Throwable th2) {
                    file2.delete();
                    throw th2;
                }
            } catch (CancellationException e) {
                ApkUpdates.mutableState.setValue(new ApkTransfer(this.$release, false, 0L, 0L, null, null, 62, null));
                throw e;
            } catch (Exception e2) {
                MutableStateFlow mutableStateFlow = ApkUpdates.mutableState;
                ApkRelease apkRelease6 = this.$release;
                Throwable cause = e2.getCause();
                if (cause == null || (message = cause.getMessage()) == null) {
                    message = e2.getMessage();
                }
                if (message == null || (strTake = StringsKt.take(message, 180)) == null) {
                    strTake = "下载失败，请重试";
                }
                mutableStateFlow.setValue(new ApkTransfer(apkRelease6, false, 0L, 0L, null, strTake, 30, null));
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invokeSuspend$lambda$4(CoroutineScope coroutineScope, Ref.LongRef longRef, ApkRelease apkRelease, long j, long j2) {
            JobKt.ensureActive(coroutineScope.getCoroutineContext());
            long jElapsedRealtime = SystemClock.elapsedRealtime();
            if (j == 0 || jElapsedRealtime - longRef.element >= 200 || j == j2) {
                MutableStateFlow mutableStateFlow = ApkUpdates.mutableState;
                Long lValueOf = Long.valueOf(j2);
                if (lValueOf.longValue() <= 0) {
                    lValueOf = null;
                }
                mutableStateFlow.setValue(new ApkTransfer(apkRelease, true, j, lValueOf != null ? lValueOf.longValue() : apkRelease.getBytes(), null, null, 48, null));
                longRef.element = jElapsedRealtime;
            }
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invokeSuspend$lambda$5(Context context, ApkRelease apkRelease, File file) throws NoSuchAlgorithmException, PackageManager.NameNotFoundException {
            ApkUpdates apkUpdates = ApkUpdates.INSTANCE;
            Intrinsics.checkNotNull(context);
            apkUpdates.verify$MajsoulHookProbe_arm64Release(context, file, apkRelease);
            return Unit.INSTANCE;
        }
    }

    public final synchronized void cancel() {
        Job job2 = job;
        if (job2 != null) {
            Job.DefaultImpls.cancel$default(job2, (CancellationException) null, 1, (Object) null);
        }
    }

    public final synchronized void discardInvalid(ApkRelease release) {
        Intrinsics.checkNotNullParameter(release, BuildConfig.BUILD_TYPE);
        MutableStateFlow<ApkTransfer> mutableStateFlow = mutableState;
        ApkTransfer apkTransfer = (ApkTransfer) mutableStateFlow.getValue();
        if (Intrinsics.areEqual(apkTransfer.getRelease(), release) && !apkTransfer.getDownloading()) {
            File file = apkTransfer.getFile();
            if (file != null) {
                file.delete();
            }
            mutableStateFlow.setValue(new ApkTransfer(release, false, 0L, 0L, null, "缓存安装包已失效，请重新下载。", 30, null));
        }
    }

    public final void verify$MajsoulHookProbe_arm64Release(Context context, File file, ApkRelease release) throws NoSuchAlgorithmException, PackageManager.NameNotFoundException {
        Set setEmptySet;
        Signature[] apkContentsSigners;
        Signature[] apkContentsSigners2;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(file, "file");
        Intrinsics.checkNotNullParameter(release, BuildConfig.BUILD_TYPE);
        if (file.isFile()) {
            long length = file.length();
            if (1 <= length && length < 536870913) {
                if (release.getBytes() > 0 && file.length() != release.getBytes()) {
                    throw new IllegalStateException("安装包大小与发布记录不一致".toString());
                }
                Set setEmptySet2 = null;
                if (!StringsKt.isBlank(release.getSha256())) {
                    MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
                    InputStream fileInputStream = new FileInputStream(file);
                    BufferedInputStream bufferedInputStream = fileInputStream instanceof BufferedInputStream ? (BufferedInputStream) fileInputStream : new BufferedInputStream(fileInputStream, 8192);
                    try {
                        BufferedInputStream bufferedInputStream2 = bufferedInputStream;
                        byte[] bArr = new byte[65536];
                        while (true) {
                            int i = bufferedInputStream2.read(bArr);
                            if (i < 0) {
                                break;
                            } else {
                                messageDigest.update(bArr, 0, i);
                            }
                        }
                        Unit unit = Unit.INSTANCE;
                        CloseableKt.closeFinally(bufferedInputStream, (Throwable) null);
                        byte[] bArrDigest = messageDigest.digest();
                        Intrinsics.checkNotNullExpressionValue(bArrDigest, "digest(...)");
                        if (!StringsKt.equals(ArraysKt.joinToString$default(bArrDigest, "", (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.ApkUpdates$$ExternalSyntheticLambda0
                            public final Object invoke(Object obj) {
                                return ApkUpdates.verify$lambda$3(((Byte) obj).byteValue());
                            }
                        }, 30, (Object) null), release.getSha256(), true)) {
                            throw new IllegalStateException("安装包校验失败，请重新下载".toString());
                        }
                    } catch (Throwable th) {
                        try {
                            throw th;
                        } catch (Throwable th2) {
                            CloseableKt.closeFinally(bufferedInputStream, th);
                            throw th2;
                        }
                    }
                }
                PackageManager packageManager = context.getPackageManager();
                PackageInfo packageArchiveInfo = packageManager.getPackageArchiveInfo(file.getAbsolutePath(), 134217728);
                if (packageArchiveInfo == null) {
                    throw new IllegalStateException("下载内容不是有效的 APK 安装包".toString());
                }
                PackageInfo packageInfo = packageManager.getPackageInfo(context.getPackageName(), 134217728);
                String packageName = context.getPackageName();
                Intrinsics.checkNotNullExpressionValue(packageName, "getPackageName(...)");
                validateIdentity$MajsoulHookProbe_arm64Release(packageName, packageInfo.getLongVersionCode(), packageArchiveInfo, release.getVersionCode());
                SigningInfo signingInfo = packageInfo.signingInfo;
                if (signingInfo == null || (apkContentsSigners2 = signingInfo.getApkContentsSigners()) == null) {
                    setEmptySet = null;
                } else {
                    ArrayList arrayList = new ArrayList(apkContentsSigners2.length);
                    for (Signature signature : apkContentsSigners2) {
                        arrayList.add(signature.toCharsString());
                    }
                    setEmptySet = CollectionsKt.toSet(arrayList);
                }
                if (setEmptySet == null) {
                    setEmptySet = SetsKt.emptySet();
                }
                SigningInfo signingInfo2 = packageArchiveInfo.signingInfo;
                if (signingInfo2 != null && (apkContentsSigners = signingInfo2.getApkContentsSigners()) != null) {
                    ArrayList arrayList2 = new ArrayList(apkContentsSigners.length);
                    for (Signature signature2 : apkContentsSigners) {
                        arrayList2.add(signature2.toCharsString());
                    }
                    setEmptySet2 = CollectionsKt.toSet(arrayList2);
                }
                if (setEmptySet2 == null) {
                    setEmptySet2 = SetsKt.emptySet();
                }
                if (setEmptySet.isEmpty() || !Intrinsics.areEqual(setEmptySet, setEmptySet2)) {
                    throw new IllegalStateException("安装包签名与当前应用不一致，无法覆盖更新".toString());
                }
                return;
            }
        }
        throw new IllegalStateException("安装包为空或大小无效".toString());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CharSequence verify$lambda$3(byte b) {
        String str = String.format("%02x", Arrays.copyOf(new Object[]{Byte.valueOf(b)}, 1));
        Intrinsics.checkNotNullExpressionValue(str, "format(...)");
        return str;
    }

    public final void validateIdentity$MajsoulHookProbe_arm64Release(String packageName, long currentVersion, PackageInfo archive, int expectedVersion) {
        Intrinsics.checkNotNullParameter(packageName, "packageName");
        Intrinsics.checkNotNullParameter(archive, "archive");
        if (!Intrinsics.areEqual(archive.packageName, packageName)) {
            throw new IllegalStateException("安装包不属于当前应用".toString());
        }
        if (archive.getLongVersionCode() != expectedVersion || archive.getLongVersionCode() <= currentVersion) {
            throw new IllegalStateException("安装包版本与更新信息不一致，或不是更新版本".toString());
        }
        ApplicationInfo applicationInfo = archive.applicationInfo;
        if ((applicationInfo != null ? applicationInfo.minSdkVersion : Integer.MAX_VALUE) > Build.VERSION.SDK_INT) {
            throw new IllegalStateException("当前 Android 版本不支持此更新".toString());
        }
    }

    public final Intent installIntent(Context context, File file) {
        String str;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(file, "file");
        String str2 = context.getPackageName() + ".updates";
        ProviderInfo providerInfoResolveContentProvider = context.getPackageManager().resolveContentProvider(str2, 0);
        if (providerInfoResolveContentProvider == null || !Intrinsics.areEqual(UpdatesFileProvider.class.getName(), providerInfoResolveContentProvider.name)) {
            if (providerInfoResolveContentProvider == null || (str = providerInfoResolveContentProvider.name) == null) {
                str = "missing";
            }
            throw new IllegalStateException(("更新组件未就绪（" + str + "），请重装模块").toString());
        }
        Uri uriForFile = FileProvider.getUriForFile(context, str2, file);
        if (!Intrinsics.areEqual(uriForFile.getAuthority(), str2)) {
            throw new IllegalStateException(("安装包 URI 指向了错误的组件：" + uriForFile.getAuthority()).toString());
        }
        DiagnosticsStore diagnosticsStore = DiagnosticsStore.INSTANCE;
        Intrinsics.checkNotNull(uriForFile);
        diagnosticsStore.verifyReadableArchive$MajsoulHookProbe_arm64Release(context, uriForFile);
        Intent intentAddFlags = new Intent("android.intent.action.VIEW").setDataAndType(uriForFile, "application/vnd.android.package-archive").addFlags(268435457);
        Intrinsics.checkNotNullExpressionValue(intentAddFlags, "addFlags(...)");
        return intentAddFlags;
    }
}
