package com.yefeng.majmax.hookprobe.manager;

import androidx.core.location.LocationRequestCompat;
import com.yefeng.majmax.hookprobe.catalog.UnlockCatalogData;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.AwaitKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineStart;
import kotlinx.coroutines.sync.Semaphore;

/* JADX INFO: compiled from: GitHubSpeedTests.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedResult;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
@DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.GitHubSpeedTests$start$2$results$1", f = "GitHubSpeedTests.kt", i = {}, l = {LocationRequestCompat.QUALITY_BALANCED_POWER_ACCURACY}, m = "invokeSuspend", n = {}, s = {})
final class GitHubSpeedTests$start$2$results$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends GitHubSpeedResult>>, Object> {
    final /* synthetic */ UnlockCatalogData.Snapshot $current;
    final /* synthetic */ String $origin;
    final /* synthetic */ Semaphore $semaphore;
    final /* synthetic */ List<GitHubConnection.Preset> $sources;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    GitHubSpeedTests$start$2$results$1(List<GitHubConnection.Preset> list, Semaphore semaphore, String str, UnlockCatalogData.Snapshot snapshot, Continuation<? super GitHubSpeedTests$start$2$results$1> continuation) {
        super(2, continuation);
        this.$sources = list;
        this.$semaphore = semaphore;
        this.$origin = str;
        this.$current = snapshot;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        Continuation<Unit> gitHubSpeedTests$start$2$results$1 = new GitHubSpeedTests$start$2$results$1(this.$sources, this.$semaphore, this.$origin, this.$current, continuation);
        gitHubSpeedTests$start$2$results$1.L$0 = obj;
        return gitHubSpeedTests$start$2$results$1;
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super List<GitHubSpeedResult>> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) throws Throwable {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            List<GitHubConnection.Preset> list = this.$sources;
            Semaphore semaphore = this.$semaphore;
            String str = this.$origin;
            UnlockCatalogData.Snapshot snapshot = this.$current;
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
            Iterator<T> it = list.iterator();
            while (it.hasNext()) {
                arrayList.add(BuildersKt.async$default(coroutineScope, (CoroutineContext) null, (CoroutineStart) null, new GitHubSpeedTests$start$2$results$1$1$1(semaphore, (GitHubConnection.Preset) it.next(), str, snapshot, null), 3, (Object) null));
            }
            this.label = 1;
            obj = AwaitKt.awaitAll(arrayList, (Continuation) this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
        }
        return obj;
    }
}
