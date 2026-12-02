package com.yefeng.majmax.hookprobe.manager;

import com.yefeng.majmax.hookprobe.catalog.UnlockCatalogData;
import java.util.ArrayList;
import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.sync.Semaphore;

/* JADX INFO: compiled from: GitHubSpeedTests.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedResult;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
@DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.GitHubSpeedTests$start$2$results$1$1$1", f = "GitHubSpeedTests.kt", i = {0}, l = {171}, m = "invokeSuspend", n = {"$this$withPermit$iv"}, s = {"L$0"})
final class GitHubSpeedTests$start$2$results$1$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super GitHubSpeedResult>, Object> {
    final /* synthetic */ UnlockCatalogData.Snapshot $current;
    final /* synthetic */ String $origin;
    final /* synthetic */ Semaphore $semaphore;
    final /* synthetic */ GitHubConnection.Preset $source;
    Object L$0;
    Object L$1;
    Object L$2;
    Object L$3;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    GitHubSpeedTests$start$2$results$1$1$1(Semaphore semaphore, GitHubConnection.Preset preset, String str, UnlockCatalogData.Snapshot snapshot, Continuation<? super GitHubSpeedTests$start$2$results$1$1$1> continuation) {
        super(2, continuation);
        this.$semaphore = semaphore;
        this.$source = preset;
        this.$origin = str;
        this.$current = snapshot;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new GitHubSpeedTests$start$2$results$1$1$1(this.$semaphore, this.$source, this.$origin, this.$current, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super GitHubSpeedResult> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) throws Throwable {
        Semaphore semaphore;
        String str;
        UnlockCatalogData.Snapshot snapshot;
        GitHubConnection.Preset preset;
        Object value;
        GitHubSpeedStatus gitHubSpeedStatus;
        ArrayList arrayList;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            semaphore = this.$semaphore;
            GitHubConnection.Preset preset2 = this.$source;
            str = this.$origin;
            snapshot = this.$current;
            this.L$0 = semaphore;
            this.L$1 = preset2;
            this.L$2 = str;
            this.L$3 = snapshot;
            this.label = 1;
            if (semaphore.acquire((Continuation) this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            preset = preset2;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            UnlockCatalogData.Snapshot snapshot2 = (UnlockCatalogData.Snapshot) this.L$3;
            String str2 = (String) this.L$2;
            GitHubConnection.Preset preset3 = (GitHubConnection.Preset) this.L$1;
            Semaphore semaphore2 = (Semaphore) this.L$0;
            ResultKt.throwOnFailure(obj);
            snapshot = snapshot2;
            str = str2;
            semaphore = semaphore2;
            preset = preset3;
        }
        try {
            GitHubSpeedResult gitHubSpeedResultMeasure$MajsoulHookProbe_arm64Release$default = GitHubSpeedTests.measure$MajsoulHookProbe_arm64Release$default(GitHubSpeedTests.INSTANCE, preset, str, snapshot, null, null, 24, null);
            MutableStateFlow mutableStateFlow = GitHubSpeedTests.mutable;
            do {
                value = mutableStateFlow.getValue();
                gitHubSpeedStatus = (GitHubSpeedStatus) value;
                List<GitHubSpeedResult> results = gitHubSpeedStatus.getResults();
                arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(results, 10));
                for (GitHubSpeedResult gitHubSpeedResult : results) {
                    if (Intrinsics.areEqual(gitHubSpeedResult.getSource().getPrefix(), preset.getPrefix())) {
                        gitHubSpeedResult = gitHubSpeedResultMeasure$MajsoulHookProbe_arm64Release$default;
                    }
                    arrayList.add(gitHubSpeedResult);
                }
            } while (!mutableStateFlow.compareAndSet(value, gitHubSpeedStatus.copy((64 & 1) != 0 ? gitHubSpeedStatus.testing : false, (64 & 2) != 0 ? gitHubSpeedStatus.results : arrayList, (64 & 4) != 0 ? gitHubSpeedStatus.message : null, (64 & 8) != 0 ? gitHubSpeedStatus.failed : false, (64 & 16) != 0 ? gitHubSpeedStatus.winner : null, (64 & 32) != 0 ? gitHubSpeedStatus.completedAt : 0L, (64 & 64) != 0 ? gitHubSpeedStatus.cooldownUntil : 0L)));
            return gitHubSpeedResultMeasure$MajsoulHookProbe_arm64Release$default;
        } finally {
            semaphore.release();
        }
    }
}
