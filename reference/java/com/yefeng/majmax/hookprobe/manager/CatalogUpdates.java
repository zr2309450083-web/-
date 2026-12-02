package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.content.SharedPreferences;
import com.wind.meditor.utils.NodeValue;
import com.yefeng.majmax.hookprobe.catalog.UnlockCatalogData;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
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

/* JADX INFO: compiled from: UnlockCatalogStore.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000P\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\t\n\u0002\b\u0002\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012J2\u0010\u0013\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u000e2\u0006\u0010\u0017\u001a\u00020\u00182\b\b\u0002\u0010\u0019\u001a\u00020\u000eH\u0002J\u001e\u0010\u001a\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u0018R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0017\u0010\t\u001a\b\u0012\u0004\u0012\u00020\b0\n¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u000e\u0010\r\u001a\u00020\u000eX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u001e"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;", "", "<init>", "()V", "scope", "Lkotlinx/coroutines/CoroutineScope;", "mutable", "Lkotlinx/coroutines/flow/MutableStateFlow;", "Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdateStatus;", "state", "Lkotlinx/coroutines/flow/StateFlow;", "getState", "()Lkotlinx/coroutines/flow/StateFlow;", AssistLaunch.RUNNING, "", "check", "", "context", "Landroid/content/Context;", "publish", "snapshot", "Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;", "checking", "message", "", "error", "applied", "version", "", "hash", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class CatalogUpdates {
    public static final int $stable;
    private static final MutableStateFlow<CatalogUpdateStatus> mutable;
    private static boolean running;
    private static final StateFlow<CatalogUpdateStatus> state;
    public static final CatalogUpdates INSTANCE = new CatalogUpdates();
    private static final CoroutineScope scope = CoroutineScopeKt.CoroutineScope(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null).plus(Dispatchers.getIO()));

    private CatalogUpdates() {
    }

    static {
        MutableStateFlow<CatalogUpdateStatus> MutableStateFlow = StateFlowKt.MutableStateFlow(new CatalogUpdateStatus(false, null, 0, 0L, false, null, false, 127, null));
        mutable = MutableStateFlow;
        state = FlowKt.asStateFlow(MutableStateFlow);
        $stable = 8;
    }

    public final StateFlow<CatalogUpdateStatus> getState() {
        return state;
    }

    public final synchronized void check(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        if (running) {
            return;
        }
        running = true;
        Context applicationContext = context.getApplicationContext();
        MutableStateFlow<CatalogUpdateStatus> mutableStateFlow = mutable;
        CatalogUpdateStatus catalogUpdateStatus = (CatalogUpdateStatus) mutableStateFlow.getValue();
        mutableStateFlow.setValue(catalogUpdateStatus.copy((30 & 1) != 0 ? catalogUpdateStatus.checking : true, (30 & 2) != 0 ? catalogUpdateStatus.version : null, (30 & 4) != 0 ? catalogUpdateStatus.skins : 0, (30 & 8) != 0 ? catalogUpdateStatus.checkedAt : 0L, (30 & 16) != 0 ? catalogUpdateStatus.restartRequired : false, (30 & 32) != 0 ? catalogUpdateStatus.message : "正在检查仓库解锁清单…", (30 & 64) != 0 ? catalogUpdateStatus.error : false));
        BuildersKt.launch$default(scope, (CoroutineContext) null, (CoroutineStart) null, new AnonymousClass1(applicationContext, null), 3, (Object) null);
    }

    /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.CatalogUpdates$check$1, reason: invalid class name */
    /* JADX INFO: compiled from: UnlockCatalogStore.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
    @DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.CatalogUpdates$check$1", f = "UnlockCatalogStore.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Context $app;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(Context context, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$app = context;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            Continuation<Unit> anonymousClass1 = new AnonymousClass1(this.$app, continuation);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object obj) throws Throwable {
            Object objM3584constructorimpl;
            CatalogUpdates catalogUpdates;
            String strTake;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            try {
                try {
                    this.$app.getSharedPreferences("unlock-catalog", 0).edit().putLong("checkedAt", System.currentTimeMillis()).apply();
                    UnlockCatalogStore unlockCatalogStore = UnlockCatalogStore.INSTANCE;
                    Context context = this.$app;
                    Intrinsics.checkNotNull(context);
                    CatalogRepository catalogRepositoryRepo = unlockCatalogStore.repo(context);
                    CatalogUpdates catalogUpdates2 = CatalogUpdates.INSTANCE;
                    Context context2 = this.$app;
                    Intrinsics.checkNotNull(context2);
                    CatalogUpdates.publish$default(catalogUpdates2, context2, catalogRepositoryRepo.current(), true, "正在检查仓库解锁清单…", false, 16, null);
                    final Context context3 = this.$app;
                    boolean zUpdate = catalogRepositoryRepo.update(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.CatalogUpdates$check$1$$ExternalSyntheticLambda0
                        public final Object invoke(Object obj2, Object obj3) {
                            return CatalogUpdates.AnonymousClass1.invokeSuspend$lambda$0(context3, (String) obj2, ((Integer) obj3).intValue());
                        }
                    });
                    this.$app.getSharedPreferences("unlock-catalog", 0).edit().putLong("checkedAt", System.currentTimeMillis()).apply();
                    CatalogUpdates catalogUpdates3 = CatalogUpdates.INSTANCE;
                    Context context4 = this.$app;
                    Intrinsics.checkNotNull(context4);
                    CatalogUpdates.publish$default(catalogUpdates3, context4, catalogRepositoryRepo.current(), false, zUpdate ? "解锁清单已更新，完全重启游戏后生效" : "已检查，当前清单无需更新", false, 16, null);
                    DiagnosticsStore diagnosticsStore = DiagnosticsStore.INSTANCE;
                    Context context5 = this.$app;
                    Intrinsics.checkNotNull(context5);
                    DiagnosticsStore.appendAssistant$default(diagnosticsStore, context5, "INFO", "catalog.update", zUpdate ? "CATALOG_UPDATED" : "CATALOG_CURRENT", null, 16, null);
                    catalogUpdates = CatalogUpdates.INSTANCE;
                    synchronized (catalogUpdates) {
                        CatalogUpdates catalogUpdates4 = CatalogUpdates.INSTANCE;
                        CatalogUpdates.running = false;
                        Unit unit = Unit.INSTANCE;
                        return Unit.INSTANCE;
                    }
                } catch (Exception e) {
                    Context context6 = this.$app;
                    try {
                        Result.Companion companion = Result.INSTANCE;
                        UnlockCatalogStore unlockCatalogStore2 = UnlockCatalogStore.INSTANCE;
                        Intrinsics.checkNotNull(context6);
                        objM3584constructorimpl = Result.m3584constructorimpl(unlockCatalogStore2.repo(context6).current());
                    } catch (Throwable th) {
                        Result.Companion companion2 = Result.INSTANCE;
                        objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
                    }
                    if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
                        objM3584constructorimpl = null;
                    }
                    UnlockCatalogData.Snapshot snapshot = (UnlockCatalogData.Snapshot) objM3584constructorimpl;
                    if (snapshot == null) {
                        MutableStateFlow mutableStateFlow = CatalogUpdates.mutable;
                        CatalogUpdateStatus catalogUpdateStatus = (CatalogUpdateStatus) CatalogUpdates.mutable.getValue();
                        mutableStateFlow.setValue(catalogUpdateStatus.copy((30 & 1) != 0 ? catalogUpdateStatus.checking : false, (30 & 2) != 0 ? catalogUpdateStatus.version : null, (30 & 4) != 0 ? catalogUpdateStatus.skins : 0, (30 & 8) != 0 ? catalogUpdateStatus.checkedAt : 0L, (30 & 16) != 0 ? catalogUpdateStatus.restartRequired : false, (30 & 32) != 0 ? catalogUpdateStatus.message : "无法读取解锁清单", (30 & 64) != 0 ? catalogUpdateStatus.error : true));
                    } else {
                        CatalogUpdates catalogUpdates5 = CatalogUpdates.INSTANCE;
                        Context context7 = this.$app;
                        Intrinsics.checkNotNull(context7);
                        String message = e.getMessage();
                        if (message == null || (strTake = StringsKt.take(message, 100)) == null) {
                            strTake = "网络不可用";
                        }
                        catalogUpdates5.publish(context7, snapshot, false, "检查失败，继续使用本地清单：" + strTake, true);
                    }
                    DiagnosticsStore diagnosticsStore2 = DiagnosticsStore.INSTANCE;
                    Context context8 = this.$app;
                    Intrinsics.checkNotNull(context8);
                    DiagnosticsStore.appendAssistant$default(diagnosticsStore2, context8, "WARN", "catalog.update", "CATALOG_UPDATE_FAILED", null, 16, null);
                    catalogUpdates = CatalogUpdates.INSTANCE;
                    synchronized (catalogUpdates) {
                        CatalogUpdates catalogUpdates6 = CatalogUpdates.INSTANCE;
                        CatalogUpdates.running = false;
                        Unit unit2 = Unit.INSTANCE;
                    }
                }
            } catch (Throwable th2) {
                synchronized (CatalogUpdates.INSTANCE) {
                    CatalogUpdates catalogUpdates7 = CatalogUpdates.INSTANCE;
                    CatalogUpdates.running = false;
                    Unit unit3 = Unit.INSTANCE;
                    throw th2;
                }
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final String invokeSuspend$lambda$0(Context context, String str, int i) {
            if (Intrinsics.areEqual(str, "manifest.json")) {
                str = str + "?check=" + System.currentTimeMillis();
            }
            GitHubConnection gitHubConnection = GitHubConnection.INSTANCE;
            Intrinsics.checkNotNull(context);
            return GitHubConnection.requestJson$default(gitHubConnection, context, UnlockCatalogStore.INSTANCE.baseUrl() + str, null, i, 4, null);
        }
    }

    static /* synthetic */ void publish$default(CatalogUpdates catalogUpdates, Context context, UnlockCatalogData.Snapshot snapshot, boolean z, String str, boolean z2, int i, Object obj) {
        if ((i & 16) != 0) {
            z2 = false;
        }
        catalogUpdates.publish(context, snapshot, z, str, z2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void publish(Context context, UnlockCatalogData.Snapshot snapshot, boolean checking, String message, boolean error) {
        SharedPreferences sharedPreferences = context.getSharedPreferences("unlock-catalog", 0);
        MutableStateFlow<CatalogUpdateStatus> mutableStateFlow = mutable;
        String str = snapshot.versionName;
        Intrinsics.checkNotNullExpressionValue(str, NodeValue.Manifest.VERSION_NAME);
        mutableStateFlow.setValue(new CatalogUpdateStatus(checking, str, snapshot.skinCount, sharedPreferences.getLong("checkedAt", 0L), (sharedPreferences.getLong("appliedVersion", 0L) == snapshot.version && Intrinsics.areEqual(sharedPreferences.getString("appliedHash", ""), snapshot.yamlSha256)) ? false : true, message, error));
    }

    public final void applied(Context context, long version, String hash) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(hash, "hash");
        UnlockCatalogData.Snapshot snapshotCurrent = UnlockCatalogStore.INSTANCE.repo(context).current();
        if (version == snapshotCurrent.version && Intrinsics.areEqual(hash, snapshotCurrent.yamlSha256)) {
            context.getSharedPreferences("unlock-catalog", 0).edit().putLong("appliedVersion", version).putString("appliedHash", hash).apply();
            MutableStateFlow<CatalogUpdateStatus> mutableStateFlow = mutable;
            CatalogUpdateStatus catalogUpdateStatus = (CatalogUpdateStatus) mutableStateFlow.getValue();
            mutableStateFlow.setValue(catalogUpdateStatus.copy((30 & 1) != 0 ? catalogUpdateStatus.checking : false, (30 & 2) != 0 ? catalogUpdateStatus.version : null, (30 & 4) != 0 ? catalogUpdateStatus.skins : 0, (30 & 8) != 0 ? catalogUpdateStatus.checkedAt : 0L, (30 & 16) != 0 ? catalogUpdateStatus.restartRequired : false, (30 & 32) != 0 ? catalogUpdateStatus.message : null, (30 & 64) != 0 ? catalogUpdateStatus.error : false));
        }
    }
}
