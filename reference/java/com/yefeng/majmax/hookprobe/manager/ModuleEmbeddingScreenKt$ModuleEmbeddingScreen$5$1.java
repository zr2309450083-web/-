package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import androidx.compose.runtime.MutableState;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Triple;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: compiled from: ModuleEmbeddingScreen.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
@DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$5$1", f = "ModuleEmbeddingScreen.kt", i = {}, l = {149}, m = "invokeSuspend", n = {}, s = {})
final class ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$5$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ MutableState<Boolean> $checking$delegate;
    final /* synthetic */ Context $context;
    final /* synthetic */ MutableState<EmbeddingEngineStatus> $engine$delegate;
    final /* synthetic */ MutableState<EmbeddingInspection> $inspection$delegate;
    final /* synthetic */ MutableState<EmbeddedArtifact> $storedArtifact$delegate;
    final /* synthetic */ EmbeddingTarget $target;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$5$1(MutableState<Boolean> mutableState, Context context, EmbeddingTarget embeddingTarget, MutableState<EmbeddingEngineStatus> mutableState2, MutableState<EmbeddingInspection> mutableState3, MutableState<EmbeddedArtifact> mutableState4, Continuation<? super ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$5$1> continuation) {
        super(2, continuation);
        this.$checking$delegate = mutableState;
        this.$context = context;
        this.$target = embeddingTarget;
        this.$engine$delegate = mutableState2;
        this.$inspection$delegate = mutableState3;
        this.$storedArtifact$delegate = mutableState4;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$5$1(this.$checking$delegate, this.$context, this.$target, this.$engine$delegate, this.$inspection$delegate, this.$storedArtifact$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) throws Throwable {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                ModuleEmbeddingScreenKt.ModuleEmbeddingScreen$lambda$24(this.$checking$delegate, true);
                this.label = 1;
                obj = BuildersKt.withContext(Dispatchers.getIO(), new ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$5$1$status$1(this.$context, this.$target, null), (Continuation) this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            Triple triple = (Triple) obj;
            this.$engine$delegate.setValue((EmbeddingEngineStatus) triple.getFirst());
            this.$inspection$delegate.setValue((EmbeddingInspection) triple.getSecond());
            this.$storedArtifact$delegate.setValue((EmbeddedArtifact) triple.getThird());
            ModuleEmbeddingScreenKt.ModuleEmbeddingScreen$lambda$24(this.$checking$delegate, false);
            return Unit.INSTANCE;
        } catch (Throwable th) {
            ModuleEmbeddingScreenKt.ModuleEmbeddingScreen$lambda$24(this.$checking$delegate, false);
            throw th;
        }
    }
}
