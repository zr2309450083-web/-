package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.provider.DocumentsContract;
import android.util.AtomicFile;
import com.yefeng.majmax.hookprobe.BuildConfig;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.Reader;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import java.util.UUID;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.ByteStreamsKt;
import kotlin.io.CloseableKt;
import kotlin.io.FilesKt;
import kotlin.io.TextStreamsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Charsets;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.CoroutineStart;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import org.json.JSONObject;

/* JADX INFO: compiled from: ModuleEmbedding.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000l\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0007\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0016\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0014J \u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00142\b\b\u0002\u0010\u0017\u001a\u00020\u0018J\u001e\u0010\u0019\u001a\u00020\u00162\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u001dJ\u0018\u0010\u001a\u001a\u0004\u0018\u00010\u001b2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0014J\u0015\u0010\u001e\u001a\u00020\u001f2\u0006\u0010\u0011\u001a\u00020\u0012H\u0000¢\u0006\u0002\b J\u001d\u0010!\u001a\u00020\u00162\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\"\u001a\u00020\u001bH\u0000¢\u0006\u0002\b#J\u0010\u0010$\u001a\u00020\u00162\u0006\u0010%\u001a\u00020&H\u0002J\u0015\u0010'\u001a\u00020(2\u0006\u0010\u001a\u001a\u00020\u001bH\u0000¢\u0006\u0002\b)J)\u0010*\u001a\u00020\u00162\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010+\u001a\u00020(2\n\b\u0002\u0010,\u001a\u0004\u0018\u00010\u000eH\u0000¢\u0006\u0002\b-J\u0018\u0010.\u001a\u00020\u00162\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u001e\u001a\u00020\u001fH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0017\u0010\t\u001a\b\u0012\u0004\u0012\u00020\b0\n¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u000e\u0010\r\u001a\u00020\u000eX\u0082T¢\u0006\u0002\n\u0000¨\u0006/"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbedding;", "", "<init>", "()V", "scope", "Lkotlinx/coroutines/CoroutineScope;", "mutable", "Lkotlinx/coroutines/flow/MutableStateFlow;", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;", "state", "Lkotlinx/coroutines/flow/StateFlow;", "getState", "()Lkotlinx/coroutines/flow/StateFlow;", "OUTPUT_FOLDER", "", "inspect", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;", "context", "Landroid/content/Context;", "target", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;", "build", "", "mode", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingMode;", "export", "artifact", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;", "uri", "Landroid/net/Uri;", "root", "Ljava/io/File;", "root$MajsoulHookProbe_arm64Release", "saveMetadata", "result", "saveMetadata$MajsoulHookProbe_arm64Release", "phase", "value", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;", "beginInstallation", "", "beginInstallation$MajsoulHookProbe_arm64Release", "installationFinished", "success", "error", "installationFinished$MajsoulHookProbe_arm64Release", "cleanInterruptedWork", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class ModuleEmbedding {
    public static final int $stable;
    private static final String OUTPUT_FOLDER = "module-embedding";
    private static final MutableStateFlow<EmbeddingWork> mutable;
    private static final StateFlow<EmbeddingWork> state;
    public static final ModuleEmbedding INSTANCE = new ModuleEmbedding();
    private static final CoroutineScope scope = CoroutineScopeKt.CoroutineScope(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null).plus(Dispatchers.getIO()));

    private ModuleEmbedding() {
    }

    static {
        MutableStateFlow<EmbeddingWork> MutableStateFlow = StateFlowKt.MutableStateFlow(new EmbeddingWork(false, null, null, null, null, false, false, 127, null));
        mutable = MutableStateFlow;
        state = FlowKt.asStateFlow(MutableStateFlow);
        $stable = 8;
    }

    public final StateFlow<EmbeddingWork> getState() {
        return state;
    }

    public final EmbeddingInspection inspect(Context context, EmbeddingTarget target) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(target, "target");
        try {
            boolean z = false;
            PackageInfo packageInfo = context.getPackageManager().getPackageInfo(target.getPackageName(), 0);
            try {
                ApplicationInfo applicationInfo = packageInfo.applicationInfo;
                if (applicationInfo == null) {
                    throw new IllegalStateException("Required value was null.".toString());
                }
                EmbeddingInspection embeddingInspectionInspect = LspatchEmbeddingEngine.INSTANCE.inspect(new File(applicationInfo.sourceDir));
                String str = packageInfo.versionName;
                String str2 = str == null ? "" : str;
                String[] strArr = applicationInfo.splitSourceDirs;
                if (strArr != null && strArr.length != 0) {
                    z = true;
                }
                return EmbeddingInspection.copy$default(embeddingInspectionInspect, null, str2, null, z, null, null, 53, null);
            } catch (Exception e) {
                EmbeddedStatus embeddedStatus = EmbeddedStatus.UNREADABLE;
                String str3 = packageInfo.versionName;
                return new EmbeddingInspection(embeddedStatus, str3 == null ? "" : str3, null, false, e.getClass().getSimpleName(), null, 44, null);
            }
        } catch (PackageManager.NameNotFoundException unused) {
            return new EmbeddingInspection(EmbeddedStatus.NOT_INSTALLED, null, null, false, null, null, 62, null);
        } catch (Exception e2) {
            return new EmbeddingInspection(EmbeddedStatus.UNREADABLE, null, null, false, e2.getClass().getSimpleName(), null, 46, null);
        }
    }

    public static /* synthetic */ void build$default(ModuleEmbedding moduleEmbedding, Context context, EmbeddingTarget embeddingTarget, EmbeddingMode embeddingMode, int i, Object obj) {
        if ((i & 4) != 0) {
            embeddingMode = EmbeddingMode.EMBED;
        }
        moduleEmbedding.build(context, embeddingTarget, embeddingMode);
    }

    public final synchronized void build(Context context, EmbeddingTarget target, EmbeddingMode mode) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(target, "target");
        Intrinsics.checkNotNullParameter(mode, "mode");
        MutableStateFlow<EmbeddingWork> mutableStateFlow = mutable;
        if (!((EmbeddingWork) mutableStateFlow.getValue()).getBusy() && !EmbeddingInstaller.INSTANCE.hasPending(context)) {
            if (!EmbeddingTargets.INSTANCE.getAll().contains(target)) {
                throw new IllegalArgumentException("Failed requirement.".toString());
            }
            Context applicationContext = context.getApplicationContext();
            String packageName = target.getPackageName();
            EmbeddingPhase embeddingPhase = EmbeddingPhase.CHECKING;
            Intrinsics.checkNotNull(applicationContext);
            mutableStateFlow.setValue(new EmbeddingWork(true, packageName, embeddingPhase, artifact(applicationContext, target), null, false, false, 112, null));
            BuildersKt.launch$default(scope, (CoroutineContext) null, (CoroutineStart) null, new AnonymousClass1(applicationContext, target, mode, null), 3, (Object) null);
        }
    }

    /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.ModuleEmbedding$build$1, reason: invalid class name */
    /* JADX INFO: compiled from: ModuleEmbedding.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
    @DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.ModuleEmbedding$build$1", f = "ModuleEmbedding.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Context $app;
        final /* synthetic */ EmbeddingMode $mode;
        final /* synthetic */ EmbeddingTarget $target;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(Context context, EmbeddingTarget embeddingTarget, EmbeddingMode embeddingMode, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$app = context;
            this.$target = embeddingTarget;
            this.$mode = embeddingMode;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$app, this.$target, this.$mode, continuation);
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object obj) throws Throwable {
            String code;
            String simpleName;
            File filePatch;
            File[] fileArr;
            EmbeddingTarget embeddingTarget;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            File file = new File(this.$app.getFilesDir(), ModuleEmbedding.OUTPUT_FOLDER);
            File file2 = new File(file, "work-" + UUID.randomUUID());
            try {
                ModuleEmbedding moduleEmbedding = ModuleEmbedding.INSTANCE;
                Context context = this.$app;
                Intrinsics.checkNotNull(context);
                moduleEmbedding.root$MajsoulHookProbe_arm64Release(context);
                ModuleEmbedding moduleEmbedding2 = ModuleEmbedding.INSTANCE;
                Context context2 = this.$app;
                Intrinsics.checkNotNull(context2);
                moduleEmbedding2.cleanInterruptedWork(context2, file);
                if (!file2.mkdirs()) {
                    throw new IllegalStateException("Cannot create patch workspace".toString());
                }
                LspatchEmbeddingEngine lspatchEmbeddingEngine = LspatchEmbeddingEngine.INSTANCE;
                Context context3 = this.$app;
                Intrinsics.checkNotNull(context3);
                if (!lspatchEmbeddingEngine.readiness(context3).getReady()) {
                    throw new EmbeddingFailure("engine", null, 2, null);
                }
                ModuleEmbedding moduleEmbedding3 = ModuleEmbedding.INSTANCE;
                Context context4 = this.$app;
                Intrinsics.checkNotNull(context4);
                EmbeddingInspection embeddingInspectionInspect = moduleEmbedding3.inspect(context4, this.$target);
                if (embeddingInspectionInspect.getStatus() == EmbeddedStatus.NOT_INSTALLED) {
                    throw new EmbeddingFailure("not_installed", null, 2, null);
                }
                if (embeddingInspectionInspect.getStatus() == EmbeddedStatus.UNREADABLE) {
                    throw new EmbeddingFailure("unreadable", null, 2, null);
                }
                if (embeddingInspectionInspect.getSplit()) {
                    throw new EmbeddingFailure("split", null, 2, null);
                }
                if (this.$mode == EmbeddingMode.UPDATE_MODULE && embeddingInspectionInspect.getStatus() != EmbeddedStatus.CURRENT_MODULE) {
                    throw new EmbeddingFailure("not_embedded", null, 2, null);
                }
                ApplicationInfo applicationInfo = this.$app.getPackageManager().getApplicationInfo(this.$target.getPackageName(), 0);
                Intrinsics.checkNotNullExpressionValue(applicationInfo, "getApplicationInfo(...)");
                File file3 = new File(applicationInfo.sourceDir);
                File file4 = new File(this.$app.getApplicationInfo().sourceDir);
                long j = 2;
                if (file.getUsableSpace() < (file3.length() * j) + (file4.length() * j) + 67108864) {
                    throw new EmbeddingFailure("space", null, 2, null);
                }
                if (this.$mode != EmbeddingMode.UPDATE_MODULE) {
                    ModuleEmbedding.INSTANCE.phase(EmbeddingPhase.EXTRACTING);
                    LspatchEmbeddingEngine.Inputs inputsPrepareInputs = LspatchEmbeddingEngine.INSTANCE.prepareInputs(file3, file4, file2);
                    LspatchEmbeddingEngine.INSTANCE.checkAbi(inputsPrepareInputs.getOriginal(), file4);
                    filePatch = LspatchEmbeddingEngine.INSTANCE.patch(inputsPrepareInputs.getOriginal(), inputsPrepareInputs.getModules(), new File(file2, "patched"), this.$target.getPackageName(), new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.ModuleEmbedding$build$1$$ExternalSyntheticLambda1
                        public final Object invoke(Object obj2) {
                            return ModuleEmbedding.AnonymousClass1.invokeSuspend$lambda$2((EmbeddingPhase) obj2);
                        }
                    });
                } else {
                    LspatchEmbeddingEngine.INSTANCE.checkAbi(file3, file4);
                    filePatch = EmbeddedModuleUpdater.INSTANCE.update(file3, file4, file2, this.$target.getPackageName(), new Function1() { // from class: com.yefeng.majmax.hookprobe.manager.ModuleEmbedding$build$1$$ExternalSyntheticLambda0
                        public final Object invoke(Object obj2) {
                            return ModuleEmbedding.AnonymousClass1.invokeSuspend$lambda$1((EmbeddingPhase) obj2);
                        }
                    });
                }
                String strSha256 = LspatchEmbeddingEngine.INSTANCE.sha256(new FileInputStream(filePatch));
                File file5 = new File(file, this.$target.getPackageName() + "-" + UUID.randomUUID() + "-lspatched.apk");
                if (!filePatch.renameTo(file5)) {
                    throw new EmbeddingFailure("storage", null, 2, null);
                }
                EmbeddedArtifact embeddedArtifact = new EmbeddedArtifact(this.$target.getPackageName(), file5, file5.length(), strSha256, BuildConfig.VERSION_NAME, this.$mode);
                try {
                    ModuleEmbedding moduleEmbedding4 = ModuleEmbedding.INSTANCE;
                    Context context5 = this.$app;
                    Intrinsics.checkNotNull(context5);
                    moduleEmbedding4.saveMetadata$MajsoulHookProbe_arm64Release(context5, embeddedArtifact);
                    ModuleEmbedding.mutable.setValue(new EmbeddingWork(false, this.$target.getPackageName(), EmbeddingPhase.DONE, embeddedArtifact, null, false, false, 113, null));
                    File[] fileArrListFiles = file.listFiles();
                    if (fileArrListFiles != null) {
                        EmbeddingTarget embeddingTarget2 = this.$target;
                        ArrayList arrayList = new ArrayList();
                        int length = fileArrListFiles.length;
                        int i = 0;
                        while (i < length) {
                            File file6 = fileArrListFiles[i];
                            if (Intrinsics.areEqual(file6, file5)) {
                                fileArr = fileArrListFiles;
                                embeddingTarget = embeddingTarget2;
                            } else {
                                String name = file6.getName();
                                Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
                                fileArr = fileArrListFiles;
                                embeddingTarget = embeddingTarget2;
                                if (StringsKt.startsWith$default(name, embeddingTarget2.getPackageName() + "-", false, 2, (Object) null)) {
                                    Intrinsics.checkNotNull(file6);
                                    if (Intrinsics.areEqual(FilesKt.getExtension(file6), "apk")) {
                                        arrayList.add(file6);
                                    }
                                }
                            }
                            i++;
                            fileArrListFiles = fileArr;
                            embeddingTarget2 = embeddingTarget;
                        }
                        Iterator it = arrayList.iterator();
                        while (it.hasNext()) {
                            ((File) it.next()).delete();
                        }
                    }
                    if (Intrinsics.areEqual(file2.getCanonicalFile().getParentFile(), file.getCanonicalFile())) {
                        String name2 = file2.getName();
                        Intrinsics.checkNotNullExpressionValue(name2, "getName(...)");
                        if (StringsKt.startsWith$default(name2, "work-", false, 2, (Object) null)) {
                        }
                    }
                    return Unit.INSTANCE;
                } catch (Exception e) {
                    file5.delete();
                    throw e;
                }
            } catch (Throwable th) {
                try {
                    EmbeddingPhase phase = ((EmbeddingWork) ModuleEmbedding.mutable.getValue()).getPhase();
                    MutableStateFlow mutableStateFlow = ModuleEmbedding.mutable;
                    EmbeddingWork embeddingWork = (EmbeddingWork) ModuleEmbedding.mutable.getValue();
                    EmbeddingPhase embeddingPhase = EmbeddingPhase.IDLE;
                    EmbeddingFailure embeddingFailure = th instanceof EmbeddingFailure ? th : null;
                    if (embeddingFailure == null || (code = embeddingFailure.getCode()) == null) {
                        code = "patch";
                    }
                    mutableStateFlow.setValue(EmbeddingWork.copy$default(embeddingWork, false, null, embeddingPhase, null, code, false, false, 106, null));
                    DiagnosticsStore diagnosticsStore = DiagnosticsStore.INSTANCE;
                    Context context6 = this.$app;
                    Intrinsics.checkNotNull(context6);
                    JSONObject jSONObject = new JSONObject();
                    EmbeddingFailure embeddingFailure2 = th instanceof EmbeddingFailure ? th : null;
                    if (embeddingFailure2 == null || (simpleName = embeddingFailure2.getCode()) == null) {
                        simpleName = th.getClass().getSimpleName();
                    }
                    JSONObject jSONObjectPut = jSONObject.put("reason", simpleName).put("stage", phase.name());
                    Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
                    diagnosticsStore.appendAssistant(context6, "error", "embedding", "EMBEDDING_FAILED", jSONObjectPut);
                } finally {
                    if (Intrinsics.areEqual(file2.getCanonicalFile().getParentFile(), file.getCanonicalFile())) {
                        String name3 = file2.getName();
                        Intrinsics.checkNotNullExpressionValue(name3, "getName(...)");
                        if (StringsKt.startsWith$default(name3, "work-", false, 2, (Object) null)) {
                            FilesKt.deleteRecursively(file2);
                        }
                    }
                }
            }
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invokeSuspend$lambda$1(EmbeddingPhase embeddingPhase) {
            ModuleEmbedding.INSTANCE.phase(embeddingPhase);
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invokeSuspend$lambda$2(EmbeddingPhase embeddingPhase) {
            ModuleEmbedding.INSTANCE.phase(embeddingPhase);
            return Unit.INSTANCE;
        }
    }

    public final synchronized void export(Context context, EmbeddedArtifact artifact, Uri uri) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(artifact, "artifact");
        Intrinsics.checkNotNullParameter(uri, "uri");
        MutableStateFlow<EmbeddingWork> mutableStateFlow = mutable;
        if (!((EmbeddingWork) mutableStateFlow.getValue()).getBusy() && !EmbeddingInstaller.INSTANCE.hasPending(context)) {
            Context applicationContext = context.getApplicationContext();
            mutableStateFlow.setValue(new EmbeddingWork(true, artifact.getPackageName(), EmbeddingPhase.SAVING, artifact, null, false, false, 112, null));
            BuildersKt.launch$default(scope, (CoroutineContext) null, (CoroutineStart) null, new C01161(artifact, applicationContext, uri, null), 3, (Object) null);
        }
    }

    /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.ModuleEmbedding$export$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: ModuleEmbedding.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
    @DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.ModuleEmbedding$export$1", f = "ModuleEmbedding.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class C01161 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Context $app;
        final /* synthetic */ EmbeddedArtifact $artifact;
        final /* synthetic */ Uri $uri;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C01161(EmbeddedArtifact embeddedArtifact, Context context, Uri uri, Continuation<? super C01161> continuation) {
            super(2, continuation);
            this.$artifact = embeddedArtifact;
            this.$app = context;
            this.$uri = uri;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            Continuation<Unit> c01161 = new C01161(this.$artifact, this.$app, this.$uri, continuation);
            c01161.L$0 = obj;
            return c01161;
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object obj) throws Throwable {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            try {
                if (!this.$artifact.getFile().isFile() || this.$artifact.getFile().length() != this.$artifact.getBytes() || !Intrinsics.areEqual(LspatchEmbeddingEngine.INSTANCE.sha256(new FileInputStream(this.$artifact.getFile())), this.$artifact.getSha256())) {
                    throw new EmbeddingFailure("artifact", null, 2, null);
                }
                OutputStream outputStreamOpenOutputStream = this.$app.getContentResolver().openOutputStream(this.$uri, "wt");
                if (outputStreamOpenOutputStream == null) {
                    throw new EmbeddingFailure("export", null, 2, null);
                }
                OutputStream outputStream = outputStreamOpenOutputStream;
                EmbeddedArtifact embeddedArtifact = this.$artifact;
                try {
                    OutputStream outputStream2 = outputStream;
                    FileInputStream fileInputStream = new FileInputStream(embeddedArtifact.getFile());
                    try {
                        if (ByteStreamsKt.copyTo(fileInputStream, outputStream2, 1048576) != embeddedArtifact.getBytes()) {
                            throw new EmbeddingFailure("export", null, 2, null);
                        }
                        Unit unit = Unit.INSTANCE;
                        CloseableKt.closeFinally(fileInputStream, (Throwable) null);
                        Unit unit2 = Unit.INSTANCE;
                        CloseableKt.closeFinally(outputStream, (Throwable) null);
                        ModuleEmbedding.mutable.setValue(new EmbeddingWork(false, this.$artifact.getPackageName(), EmbeddingPhase.DONE, this.$artifact, null, true, false, 81, null));
                    } catch (Throwable th) {
                        try {
                            throw th;
                        } catch (Throwable th2) {
                            CloseableKt.closeFinally(fileInputStream, th);
                            throw th2;
                        }
                    }
                } catch (Throwable th3) {
                    try {
                        throw th3;
                    } catch (Throwable th4) {
                        CloseableKt.closeFinally(outputStream, th3);
                        throw th4;
                    }
                }
            } catch (Throwable unused) {
                Context context = this.$app;
                Uri uri = this.$uri;
                try {
                    Result.Companion companion = Result.INSTANCE;
                    Result.m3584constructorimpl(Boxing.boxBoolean(DocumentsContract.deleteDocument(context.getContentResolver(), uri)));
                } catch (Throwable th5) {
                    Result.Companion companion2 = Result.INSTANCE;
                    Result.m3584constructorimpl(ResultKt.createFailure(th5));
                }
                ModuleEmbedding.mutable.setValue(EmbeddingWork.copy$default((EmbeddingWork) ModuleEmbedding.mutable.getValue(), false, null, EmbeddingPhase.IDLE, null, "export", false, false, 106, null));
            }
            return Unit.INSTANCE;
        }
    }

    public final EmbeddedArtifact artifact(Context context, EmbeddingTarget target) {
        Object objM3584constructorimpl;
        Object objM3584constructorimpl2;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(target, "target");
        try {
            Result.Companion companion = Result.INSTANCE;
            ModuleEmbedding moduleEmbedding = this;
            File fileRoot$MajsoulHookProbe_arm64Release = root$MajsoulHookProbe_arm64Release(context);
            FileInputStream fileInputStreamOpenRead = new AtomicFile(new File(fileRoot$MajsoulHookProbe_arm64Release, target.getPackageName() + ".json")).openRead();
            Intrinsics.checkNotNullExpressionValue(fileInputStreamOpenRead, "openRead(...)");
            Reader inputStreamReader = new InputStreamReader(fileInputStreamOpenRead, Charsets.UTF_8);
            BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
            try {
                String text = TextStreamsKt.readText(bufferedReader);
                CloseableKt.closeFinally(bufferedReader, (Throwable) null);
                JSONObject jSONObject = new JSONObject(text);
                String string = jSONObject.getString("file");
                Intrinsics.checkNotNull(string);
                if (!StringsKt.startsWith$default(string, target.getPackageName() + "-", false, 2, (Object) null) || !StringsKt.endsWith$default(string, "-lspatched.apk", false, 2, (Object) null)) {
                    throw new IllegalArgumentException("Failed requirement.".toString());
                }
                File canonicalFile = new File(fileRoot$MajsoulHookProbe_arm64Release, string).getCanonicalFile();
                if (!Intrinsics.areEqual(canonicalFile.getParentFile(), fileRoot$MajsoulHookProbe_arm64Release.getCanonicalFile()) || !canonicalFile.isFile() || canonicalFile.length() != jSONObject.getLong("bytes")) {
                    throw new IllegalArgumentException("Failed requirement.".toString());
                }
                String packageName = target.getPackageName();
                Intrinsics.checkNotNull(canonicalFile);
                long length = canonicalFile.length();
                String string2 = jSONObject.getString("sha256");
                Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
                String string3 = jSONObject.getString("moduleVersion");
                Intrinsics.checkNotNullExpressionValue(string3, "getString(...)");
                try {
                    Result.Companion companion2 = Result.INSTANCE;
                    String strOptString = jSONObject.optString("mode", "EMBED");
                    Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
                    objM3584constructorimpl2 = Result.m3584constructorimpl(EmbeddingMode.valueOf(strOptString));
                } catch (Throwable th) {
                    Result.Companion companion3 = Result.INSTANCE;
                    objM3584constructorimpl2 = Result.m3584constructorimpl(ResultKt.createFailure(th));
                }
                EmbeddingMode embeddingMode = EmbeddingMode.EMBED;
                if (Result.m3590isFailureimpl(objM3584constructorimpl2)) {
                    objM3584constructorimpl2 = embeddingMode;
                }
                objM3584constructorimpl = Result.m3584constructorimpl(new EmbeddedArtifact(packageName, canonicalFile, length, string2, string3, (EmbeddingMode) objM3584constructorimpl2));
                return (EmbeddedArtifact) (Result.m3590isFailureimpl(objM3584constructorimpl) ? null : objM3584constructorimpl);
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    CloseableKt.closeFinally(bufferedReader, th2);
                    throw th3;
                }
            }
        } catch (Throwable th4) {
            Result.Companion companion4 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th4));
        }
    }

    public final File root$MajsoulHookProbe_arm64Release(Context context) throws EmbeddingFailure {
        Intrinsics.checkNotNullParameter(context, "context");
        File file = new File(context.getFilesDir(), OUTPUT_FOLDER);
        if (file.isDirectory() || file.mkdirs()) {
            return file;
        }
        throw new EmbeddingFailure("storage", null, 2, null);
    }

    public final void saveMetadata$MajsoulHookProbe_arm64Release(Context context, EmbeddedArtifact result) throws Exception {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(result, "result");
        AtomicFile atomicFile = new AtomicFile(new File(root$MajsoulHookProbe_arm64Release(context), result.getPackageName() + ".json"));
        String string = new JSONObject().put("file", result.getFile().getName()).put("bytes", result.getBytes()).put("sha256", result.getSha256()).put("moduleVersion", result.getModuleVersion()).put("mode", result.getMode().name()).toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        byte[] bytes = string.getBytes(Charsets.UTF_8);
        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
        FileOutputStream fileOutputStreamStartWrite = atomicFile.startWrite();
        try {
            fileOutputStreamStartWrite.write(bytes);
            atomicFile.finishWrite(fileOutputStreamStartWrite);
        } catch (Exception e) {
            atomicFile.failWrite(fileOutputStreamStartWrite);
            throw e;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void phase(EmbeddingPhase value) {
        MutableStateFlow<EmbeddingWork> mutableStateFlow = mutable;
        mutableStateFlow.setValue(EmbeddingWork.copy$default((EmbeddingWork) mutableStateFlow.getValue(), false, null, value, null, null, false, false, 123, null));
    }

    public final synchronized boolean beginInstallation$MajsoulHookProbe_arm64Release(EmbeddedArtifact artifact) {
        Intrinsics.checkNotNullParameter(artifact, "artifact");
        MutableStateFlow<EmbeddingWork> mutableStateFlow = mutable;
        if (((EmbeddingWork) mutableStateFlow.getValue()).getBusy()) {
            return false;
        }
        mutableStateFlow.setValue(new EmbeddingWork(true, artifact.getPackageName(), EmbeddingPhase.INSTALLING, artifact, null, false, false, 112, null));
        return true;
    }

    public static /* synthetic */ void installationFinished$MajsoulHookProbe_arm64Release$default(ModuleEmbedding moduleEmbedding, EmbeddedArtifact embeddedArtifact, boolean z, String str, int i, Object obj) {
        if ((i & 4) != 0) {
            str = null;
        }
        moduleEmbedding.installationFinished$MajsoulHookProbe_arm64Release(embeddedArtifact, z, str);
    }

    public final synchronized void installationFinished$MajsoulHookProbe_arm64Release(EmbeddedArtifact artifact, boolean success, String error) {
        Intrinsics.checkNotNullParameter(artifact, "artifact");
        MutableStateFlow<EmbeddingWork> mutableStateFlow = mutable;
        if (!((EmbeddingWork) mutableStateFlow.getValue()).getBusy() || Intrinsics.areEqual(((EmbeddingWork) mutableStateFlow.getValue()).getPackageName(), artifact.getPackageName())) {
            String packageName = artifact.getPackageName();
            EmbeddingPhase embeddingPhase = EmbeddingPhase.DONE;
            if (success) {
                artifact = null;
            }
            mutableStateFlow.setValue(new EmbeddingWork(false, packageName, embeddingPhase, artifact, error, false, success, 33, null));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:24:0x0084  */
    public final void cleanInterruptedWork(Context context, File root) {
        File file;
        List<EmbeddingTarget> all = EmbeddingTargets.INSTANCE.getAll();
        ArrayList arrayList = new ArrayList();
        Iterator<T> it = all.iterator();
        while (it.hasNext()) {
            EmbeddedArtifact embeddedArtifactArtifact = INSTANCE.artifact(context, (EmbeddingTarget) it.next());
            File canonicalFile = (embeddedArtifactArtifact == null || (file = embeddedArtifactArtifact.getFile()) == null) ? null : file.getCanonicalFile();
            if (canonicalFile != null) {
                arrayList.add(canonicalFile);
            }
        }
        Set set = CollectionsKt.toSet(arrayList);
        Regex regex = new Regex("work-[0-9a-f-]{36}");
        File[] fileArrListFiles = root.listFiles();
        if (fileArrListFiles != null) {
            for (File file2 : fileArrListFiles) {
                if (Intrinsics.areEqual(file2.getCanonicalFile().getParentFile(), root.getCanonicalFile())) {
                    if (file2.isDirectory()) {
                        String name = file2.getName();
                        Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
                        if (regex.matches(name)) {
                            Intrinsics.checkNotNull(file2);
                            FilesKt.deleteRecursively(file2);
                        } else if (!file2.isFile() && !set.contains(file2.getCanonicalFile())) {
                            List<EmbeddingTarget> all2 = EmbeddingTargets.INSTANCE.getAll();
                            if (!(all2 instanceof Collection) || !all2.isEmpty()) {
                                Iterator<T> it2 = all2.iterator();
                                while (it2.hasNext()) {
                                    Regex regex2 = new Regex(Regex.Companion.escape(((EmbeddingTarget) it2.next()).getPackageName()) + "-[0-9a-f-]{36}-lspatched\\.apk");
                                    String name2 = file2.getName();
                                    Intrinsics.checkNotNullExpressionValue(name2, "getName(...)");
                                    if (regex2.matches(name2)) {
                                        file2.delete();
                                        break;
                                    }
                                }
                            }
                        }
                    } else if (!file2.isFile()) {
                    }
                }
            }
        }
    }
}
