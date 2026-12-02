package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Triple;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: ModuleEmbeddingScreen.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\u0016\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0016\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u0003\u0012\u0006\u0012\u0004\u0018\u00010\u00040\u0001*\u00020\u0005H\n"}, d2 = {"<anonymous>", "Lkotlin/Triple;", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingEngineStatus;", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
@DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$5$1$status$1", f = "ModuleEmbeddingScreen.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
final class ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$5$1$status$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Triple<? extends EmbeddingEngineStatus, ? extends EmbeddingInspection, ? extends EmbeddedArtifact>>, Object> {
    final /* synthetic */ Context $context;
    final /* synthetic */ EmbeddingTarget $target;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$5$1$status$1(Context context, EmbeddingTarget embeddingTarget, Continuation<? super ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$5$1$status$1> continuation) {
        super(2, continuation);
        this.$context = context;
        this.$target = embeddingTarget;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$5$1$status$1(this.$context, this.$target, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Triple<EmbeddingEngineStatus, EmbeddingInspection, EmbeddedArtifact>> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) throws Throwable {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        EmbeddingInstaller.INSTANCE.restore(this.$context);
        return new Triple(LspatchEmbeddingEngine.INSTANCE.readiness(this.$context), ModuleEmbedding.INSTANCE.inspect(this.$context, this.$target), ModuleEmbedding.INSTANCE.artifact(this.$context, this.$target));
    }
}
