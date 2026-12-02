package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.os.SystemClock;
import com.google.common.net.HttpHeaders;
import com.yefeng.majmax.hookprobe.catalog.UnlockCatalogData;
import java.net.ConnectException;
import java.net.SocketTimeoutException;
import java.net.UnknownHostException;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CancellationException;
import javax.net.ssl.SSLException;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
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
import kotlinx.coroutines.sync.Semaphore;
import kotlinx.coroutines.sync.SemaphoreKt;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: GitHubSpeedTests.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000d\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u001b\u0010\r\u001a\b\u0012\u0004\u0012\u00020\u000f0\u000e2\u0006\u0010\u0010\u001a\u00020\u0011H\u0000¢\u0006\u0002\b\u0012JQ\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u000f2\u0006\u0010\u0016\u001a\u00020\u00112\u0006\u0010\u0017\u001a\u00020\u00182\u000e\b\u0002\u0010\u0019\u001a\b\u0012\u0004\u0012\u00020\u001b0\u001a2\u001a\b\u0002\u0010\u001c\u001a\u0014\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\u00110\u001dH\u0000¢\u0006\u0002\b\u001eJ\u001d\u0010\u001f\u001a\u0004\u0018\u00010\u00142\f\u0010 \u001a\b\u0012\u0004\u0012\u00020\u00140\u000eH\u0000¢\u0006\u0002\b!J-\u0010\"\u001a\u0004\u0018\u00010\u00142\u0006\u0010#\u001a\u00020$2\f\u0010 \u001a\b\u0012\u0004\u0012\u00020\u00140\u000e2\u0006\u0010%\u001a\u00020\u0011H\u0000¢\u0006\u0002\b&J\u0016\u0010'\u001a\u00020(2\u0006\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020\u0011R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0017\u0010\t\u001a\b\u0012\u0004\u0012\u00020\b0\n¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\f¨\u0006)"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests;", "", "<init>", "()V", "scope", "Lkotlinx/coroutines/CoroutineScope;", "mutable", "Lkotlinx/coroutines/flow/MutableStateFlow;", "Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedStatus;", "state", "Lkotlinx/coroutines/flow/StateFlow;", "getState", "()Lkotlinx/coroutines/flow/StateFlow;", "candidates", "", "Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;", "customPrefix", "", "candidates$MajsoulHookProbe_arm64Release", "measure", "Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedResult;", "source", HttpHeaders.ReferrerPolicyValues.ORIGIN, "current", "Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;", "clock", "Lkotlin/Function0;", "", "fetch", "Lkotlin/Function2;", "measure$MajsoulHookProbe_arm64Release", "fastest", "results", "fastest$MajsoulHookProbe_arm64Release", "selectFastest", "context", "Landroid/content/Context;", "custom", "selectFastest$MajsoulHookProbe_arm64Release", "start", "", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class GitHubSpeedTests {
    public static final int $stable;
    private static final MutableStateFlow<GitHubSpeedStatus> mutable;
    private static final StateFlow<GitHubSpeedStatus> state;
    public static final GitHubSpeedTests INSTANCE = new GitHubSpeedTests();
    private static final CoroutineScope scope = CoroutineScopeKt.CoroutineScope(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null).plus(Dispatchers.getIO()));

    private GitHubSpeedTests() {
    }

    static {
        MutableStateFlow<GitHubSpeedStatus> MutableStateFlow = StateFlowKt.MutableStateFlow(new GitHubSpeedStatus(false, null, null, false, null, 0L, 0L, 127, null));
        mutable = MutableStateFlow;
        state = FlowKt.asStateFlow(MutableStateFlow);
        $stable = 8;
    }

    public final StateFlow<GitHubSpeedStatus> getState() {
        return state;
    }

    public final List<GitHubConnection.Preset> candidates$MajsoulHookProbe_arm64Release(String customPrefix) {
        Object objM3584constructorimpl;
        Intrinsics.checkNotNullParameter(customPrefix, "customPrefix");
        try {
            Result.Companion companion = Result.INSTANCE;
            GitHubSpeedTests gitHubSpeedTests = this;
            objM3584constructorimpl = Result.m3584constructorimpl(GitHubRoute.INSTANCE.validatePrefix(customPrefix));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
            objM3584constructorimpl = null;
        }
        String str = (String) objM3584constructorimpl;
        List listPlus = CollectionsKt.plus(GitHubConnection.INSTANCE.getPresets(), CollectionsKt.listOfNotNull(str != null ? new GitHubConnection.Preset("自定义地址", str) : null));
        HashSet hashSet = new HashSet();
        ArrayList arrayList = new ArrayList();
        for (Object obj : listPlus) {
            if (hashSet.add(((GitHubConnection.Preset) obj).getPrefix())) {
                arrayList.add(obj);
            }
        }
        return arrayList;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ GitHubSpeedResult measure$MajsoulHookProbe_arm64Release$default(GitHubSpeedTests gitHubSpeedTests, GitHubConnection.Preset preset, String str, UnlockCatalogData.Snapshot snapshot, Function0 function0, Function2 function2, int i, Object obj) {
        if ((i & 8) != 0) {
            function0 = GitHubSpeedTests$measure$1.INSTANCE;
        }
        Function0 function1 = function0;
        if ((i & 16) != 0) {
            function2 = new GitHubSpeedTests$measure$2(GitHubConnection.INSTANCE);
        }
        return gitHubSpeedTests.measure$MajsoulHookProbe_arm64Release(preset, str, snapshot, function1, function2);
    }

    public final GitHubSpeedResult measure$MajsoulHookProbe_arm64Release(GitHubConnection.Preset source, String origin, UnlockCatalogData.Snapshot current, Function0<Long> clock, Function2<? super String, ? super String, String> fetch) {
        String strTake;
        Intrinsics.checkNotNullParameter(source, "source");
        Intrinsics.checkNotNullParameter(origin, HttpHeaders.ReferrerPolicyValues.ORIGIN);
        Intrinsics.checkNotNullParameter(current, "current");
        Intrinsics.checkNotNullParameter(clock, "clock");
        Intrinsics.checkNotNullParameter(fetch, "fetch");
        long jLongValue = ((Number) clock.invoke()).longValue();
        try {
            if (!GitHubConnection.INSTANCE.isOrigin(origin)) {
                throw new IllegalArgumentException("测速文件地址无效".toString());
            }
            String strValidatePrefix = GitHubRoute.INSTANCE.validatePrefix(source.getPrefix());
            JSONObject jSONObjectManifest = UnlockCatalogData.manifest((String) fetch.invoke(strValidatePrefix + origin, strValidatePrefix), 79);
            if (jSONObjectManifest.getLong("version") < current.version) {
                throw new IllegalArgumentException("线路缓存的清单版本过旧".toString());
            }
            if (jSONObjectManifest.getLong("version") == current.version && !Intrinsics.areEqual(jSONObjectManifest.getString("sha256"), current.sha256)) {
                throw new IllegalArgumentException("清单校验值不一致".toString());
            }
            return new GitHubSpeedResult(source, Long.valueOf(RangesKt.coerceAtLeast(((Number) clock.invoke()).longValue() - jLongValue, 1L)), null, 4, null);
        } catch (CancellationException e) {
            throw e;
        } catch (Exception e2) {
            if (e2 instanceof SocketTimeoutException) {
                strTake = "请求超时";
            } else if (e2 instanceof UnknownHostException) {
                strTake = "域名无法解析";
            } else if (e2 instanceof SSLException) {
                strTake = "HTTPS 连接失败";
            } else if (e2 instanceof ConnectException) {
                strTake = "连接失败";
            } else if (e2 instanceof JSONException) {
                strTake = "返回内容不是有效清单";
            } else {
                String message = e2.getMessage();
                if (message == null || (strTake = StringsKt.take(message, 70)) == null) {
                    strTake = "请求失败";
                }
            }
            return new GitHubSpeedResult(source, null, strTake, 2, null);
        }
    }

    public final GitHubSpeedResult fastest$MajsoulHookProbe_arm64Release(List<GitHubSpeedResult> results) {
        Object obj;
        Intrinsics.checkNotNullParameter(results, "results");
        ArrayList arrayList = new ArrayList();
        for (Object obj2 : results) {
            GitHubSpeedResult gitHubSpeedResult = (GitHubSpeedResult) obj2;
            if (gitHubSpeedResult.getError() == null) {
                Long latencyMs = gitHubSpeedResult.getLatencyMs();
                if ((latencyMs != null ? latencyMs.longValue() : 0L) > 0) {
                    arrayList.add(obj2);
                }
            }
        }
        Iterator it = arrayList.iterator();
        if (it.hasNext()) {
            Object next = it.next();
            if (it.hasNext()) {
                Long latencyMs2 = ((GitHubSpeedResult) next).getLatencyMs();
                Intrinsics.checkNotNull(latencyMs2);
                long jLongValue = latencyMs2.longValue();
                do {
                    Object next2 = it.next();
                    Long latencyMs3 = ((GitHubSpeedResult) next2).getLatencyMs();
                    Intrinsics.checkNotNull(latencyMs3);
                    long jLongValue2 = latencyMs3.longValue();
                    if (jLongValue > jLongValue2) {
                        next = next2;
                        jLongValue = jLongValue2;
                    }
                } while (it.hasNext());
            }
            obj = next;
        } else {
            obj = null;
        }
        return (GitHubSpeedResult) obj;
    }

    public final GitHubSpeedResult selectFastest$MajsoulHookProbe_arm64Release(Context context, List<GitHubSpeedResult> results, String custom) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(results, "results");
        Intrinsics.checkNotNullParameter(custom, "custom");
        GitHubSpeedResult gitHubSpeedResultFastest$MajsoulHookProbe_arm64Release = fastest$MajsoulHookProbe_arm64Release(results);
        if (gitHubSpeedResultFastest$MajsoulHookProbe_arm64Release == null) {
            return null;
        }
        GitHubConnection.INSTANCE.save(context, true, gitHubSpeedResultFastest$MajsoulHookProbe_arm64Release.getSource().getPrefix(), custom);
        return gitHubSpeedResultFastest$MajsoulHookProbe_arm64Release;
    }

    public final synchronized void start(Context context, String custom) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(custom, "custom");
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        MutableStateFlow<GitHubSpeedStatus> mutableStateFlow = mutable;
        if (!((GitHubSpeedStatus) mutableStateFlow.getValue()).getTesting() && jElapsedRealtime >= ((GitHubSpeedStatus) mutableStateFlow.getValue()).getCooldownUntil()) {
            Context applicationContext = context.getApplicationContext();
            List<GitHubConnection.Preset> listCandidates$MajsoulHookProbe_arm64Release = candidates$MajsoulHookProbe_arm64Release(custom);
            List<GitHubConnection.Preset> list = listCandidates$MajsoulHookProbe_arm64Release;
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
            Iterator<T> it = list.iterator();
            while (it.hasNext()) {
                arrayList.add(new GitHubSpeedResult((GitHubConnection.Preset) it.next(), null, null, 6, null));
            }
            mutableStateFlow.setValue(new GitHubSpeedStatus(true, arrayList, "正在测试各加速源…", false, null, 0L, jElapsedRealtime + ((long) 30000), 56, null));
            BuildersKt.launch$default(scope, (CoroutineContext) null, (CoroutineStart) null, new AnonymousClass2(applicationContext, custom, listCandidates$MajsoulHookProbe_arm64Release, null), 3, (Object) null);
        }
    }

    /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.GitHubSpeedTests$start$2, reason: invalid class name */
    /* JADX INFO: compiled from: GitHubSpeedTests.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
    @DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.GitHubSpeedTests$start$2", f = "GitHubSpeedTests.kt", i = {0}, l = {93}, m = "invokeSuspend", n = {"$this$launch"}, s = {"L$0"})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Context $app;
        final /* synthetic */ String $custom;
        final /* synthetic */ List<GitHubConnection.Preset> $sources;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(Context context, String str, List<GitHubConnection.Preset> list, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$app = context;
            this.$custom = str;
            this.$sources = list;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            Continuation<Unit> anonymousClass2 = new AnonymousClass2(this.$app, this.$custom, this.$sources, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:24:0x00b3  */
        /* JADX WARN: Code duplicated, block: B:31:0x00ce  */
        /* JADX WARN: Code duplicated, block: B:34:0x00d5  */
        /* JADX WARN: Code duplicated, block: B:35:0x00d7  */
        /* JADX WARN: Code duplicated, block: B:37:0x00da  */
        /* JADX WARN: Code duplicated, block: B:38:0x00dd A[Catch: Exception -> 0x0138, TryCatch #0 {Exception -> 0x0138, blocks: (B:6:0x0013, B:14:0x0077, B:16:0x0090, B:21:0x00aa, B:25:0x00b5, B:26:0x00b9, B:28:0x00c2, B:30:0x00c8, B:32:0x00cf, B:39:0x010c, B:38:0x00dd, B:20:0x00a0, B:11:0x0028, B:17:0x0092), top: B:57:0x000b, inners: #1 }] */
        /* JADX WARN: Code duplicated, block: B:42:0x0134 A[LOOP:0: B:26:0x00b9->B:42:0x0134, LOOP_END] */
        /* JADX WARN: Code duplicated, block: B:61:0x019b A[EDGE_INSN: B:61:0x019b->B:55:0x019b BREAK  A[LOOP:0: B:26:0x00b9->B:42:0x0134], SYNTHETIC] */
        public final Object invokeSuspend(Object obj) throws Throwable {
            Object value;
            GitHubSpeedStatus gitHubSpeedStatus;
            long jCurrentTimeMillis;
            ArrayList arrayList;
            Object objCoroutineScope;
            String str;
            MutableStateFlow mutableStateFlow;
            Object value2;
            GitHubSpeedStatus gitHubSpeedStatus2;
            String prefix;
            long jCurrentTimeMillis2;
            boolean z;
            String str2;
            MutableStateFlow mutableStateFlow2;
            GitHubConnection.Preset source;
            Object objM3584constructorimpl;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            String str3 = null;
            boolean z2 = false;
            try {
                if (i == 0) {
                    ResultKt.throwOnFailure(obj);
                    CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
                    UnlockCatalogStore unlockCatalogStore = UnlockCatalogStore.INSTANCE;
                    Context context = this.$app;
                    Intrinsics.checkNotNull(context);
                    UnlockCatalogData.Snapshot snapshotCurrent = unlockCatalogStore.repo(context).current();
                    String str4 = UnlockCatalogStore.INSTANCE.baseUrl() + "manifest.json?probe=" + System.currentTimeMillis();
                    Semaphore semaphoreSemaphore$default = SemaphoreKt.Semaphore$default(3, 0, 2, (Object) null);
                    this.L$0 = coroutineScope;
                    this.label = 1;
                    objCoroutineScope = CoroutineScopeKt.coroutineScope(new GitHubSpeedTests$start$2$results$1(this.$sources, semaphoreSemaphore$default, str4, snapshotCurrent, null), (Continuation) this);
                    if (objCoroutineScope == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    if (i != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    ResultKt.throwOnFailure(obj);
                    objCoroutineScope = obj;
                }
                List<GitHubSpeedResult> list = (List) objCoroutineScope;
                GitHubSpeedTests gitHubSpeedTests = GitHubSpeedTests.INSTANCE;
                Context context2 = this.$app;
                Intrinsics.checkNotNull(context2);
                GitHubSpeedResult gitHubSpeedResultSelectFastest$MajsoulHookProbe_arm64Release = gitHubSpeedTests.selectFastest$MajsoulHookProbe_arm64Release(context2, list, this.$custom);
                if (!StringsKt.isBlank(this.$custom)) {
                    String str5 = this.$custom;
                    try {
                        Result.Companion companion = Result.INSTANCE;
                        objM3584constructorimpl = Result.m3584constructorimpl(GitHubRoute.INSTANCE.validatePrefix(str5));
                        while (true) {
                            value2 = mutableStateFlow.getValue();
                            gitHubSpeedStatus2 = (GitHubSpeedStatus) value2;
                            if (gitHubSpeedResultSelectFastest$MajsoulHookProbe_arm64Release != null || (source = gitHubSpeedResultSelectFastest$MajsoulHookProbe_arm64Release.getSource()) == null) {
                                prefix = str3;
                            } else {
                                prefix = source.getPrefix();
                            }
                            jCurrentTimeMillis2 = System.currentTimeMillis();
                            if (gitHubSpeedResultSelectFastest$MajsoulHookProbe_arm64Release == null) {
                                z = true;
                            } else {
                                z = z2;
                            }
                            if (gitHubSpeedResultSelectFastest$MajsoulHookProbe_arm64Release == null) {
                                str2 = "全部线路测试失败，已保留原连接设置";
                            } else {
                                str2 = "已自动启用并保存：" + gitHubSpeedResultSelectFastest$MajsoulHookProbe_arm64Release.getSource().getName() + "（" + gitHubSpeedResultSelectFastest$MajsoulHookProbe_arm64Release.getLatencyMs() + " ms）";
                            }
                            mutableStateFlow2 = mutableStateFlow;
                            if (mutableStateFlow2.compareAndSet(value2, gitHubSpeedStatus2.copy((64 & 1) != 0 ? gitHubSpeedStatus2.testing : false, (64 & 2) != 0 ? gitHubSpeedStatus2.results : list, (64 & 4) != 0 ? gitHubSpeedStatus2.message : str2 + str, (64 & 8) != 0 ? gitHubSpeedStatus2.failed : z, (64 & 16) != 0 ? gitHubSpeedStatus2.winner : prefix, (64 & 32) != 0 ? gitHubSpeedStatus2.completedAt : jCurrentTimeMillis2, (64 & 64) != 0 ? gitHubSpeedStatus2.cooldownUntil : 0L))) {
                                break;
                            }
                            mutableStateFlow = mutableStateFlow2;
                            str3 = null;
                            z2 = false;
                        }
                    } catch (Throwable th) {
                        Result.Companion companion2 = Result.INSTANCE;
                        objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
                    }
                    if (Result.m3590isFailureimpl(objM3584constructorimpl)) {
                        str = "；无效自定义地址已跳过";
                    } else {
                        str = "";
                    }
                    mutableStateFlow = GitHubSpeedTests.mutable;
                } else {
                    str = "";
                    mutableStateFlow = GitHubSpeedTests.mutable;
                    while (true) {
                        value2 = mutableStateFlow.getValue();
                        gitHubSpeedStatus2 = (GitHubSpeedStatus) value2;
                        if (gitHubSpeedResultSelectFastest$MajsoulHookProbe_arm64Release != null) {
                            prefix = str3;
                        } else {
                            prefix = str3;
                        }
                        jCurrentTimeMillis2 = System.currentTimeMillis();
                        if (gitHubSpeedResultSelectFastest$MajsoulHookProbe_arm64Release == null) {
                            z = true;
                        } else {
                            z = z2;
                        }
                        if (gitHubSpeedResultSelectFastest$MajsoulHookProbe_arm64Release == null) {
                            str2 = "全部线路测试失败，已保留原连接设置";
                        } else {
                            str2 = "已自动启用并保存：" + gitHubSpeedResultSelectFastest$MajsoulHookProbe_arm64Release.getSource().getName() + "（" + gitHubSpeedResultSelectFastest$MajsoulHookProbe_arm64Release.getLatencyMs() + " ms）";
                        }
                        mutableStateFlow2 = mutableStateFlow;
                        if (mutableStateFlow2.compareAndSet(value2, gitHubSpeedStatus2.copy((64 & 1) != 0 ? gitHubSpeedStatus2.testing : false, (64 & 2) != 0 ? gitHubSpeedStatus2.results : list, (64 & 4) != 0 ? gitHubSpeedStatus2.message : str2 + str, (64 & 8) != 0 ? gitHubSpeedStatus2.failed : z, (64 & 16) != 0 ? gitHubSpeedStatus2.winner : prefix, (64 & 32) != 0 ? gitHubSpeedStatus2.completedAt : jCurrentTimeMillis2, (64 & 64) != 0 ? gitHubSpeedStatus2.cooldownUntil : 0L))) {
                            break;
                            break;
                        }
                        mutableStateFlow = mutableStateFlow2;
                        str3 = null;
                        z2 = false;
                    }
                }
            } catch (Exception unused) {
                MutableStateFlow mutableStateFlow3 = GitHubSpeedTests.mutable;
                do {
                    value = mutableStateFlow3.getValue();
                    gitHubSpeedStatus = (GitHubSpeedStatus) value;
                    jCurrentTimeMillis = System.currentTimeMillis();
                    List<GitHubSpeedResult> results = gitHubSpeedStatus.getResults();
                    arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(results, 10));
                    for (GitHubSpeedResult gitHubSpeedResultCopy$default : results) {
                        if (gitHubSpeedResultCopy$default.getLatencyMs() == null && gitHubSpeedResultCopy$default.getError() == null) {
                            gitHubSpeedResultCopy$default = GitHubSpeedResult.copy$default(gitHubSpeedResultCopy$default, null, null, "测试中断", 3, null);
                        }
                        arrayList.add(gitHubSpeedResultCopy$default);
                    }
                } while (!mutableStateFlow3.compareAndSet(value, gitHubSpeedStatus.copy((64 & 1) != 0 ? gitHubSpeedStatus.testing : false, (64 & 2) != 0 ? gitHubSpeedStatus.results : arrayList, (64 & 4) != 0 ? gitHubSpeedStatus.message : "测速未完成，已保留原连接设置", (64 & 8) != 0 ? gitHubSpeedStatus.failed : true, (64 & 16) != 0 ? gitHubSpeedStatus.winner : null, (64 & 32) != 0 ? gitHubSpeedStatus.completedAt : jCurrentTimeMillis, (64 & 64) != 0 ? gitHubSpeedStatus.cooldownUntil : 0L)));
            }
            return Unit.INSTANCE;
        }
    }
}
