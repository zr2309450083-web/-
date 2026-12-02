package com.yefeng.majmax.hookprobe.manager;

import android.content.Intent;
import androidx.activity.compose.ManagedActivityResultLauncher;
import androidx.activity.result.ActivityResult;
import androidx.compose.runtime.State;
import androidx.lifecycle.Lifecycle;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: ModuleEmbeddingScreen.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
@DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$4$1", f = "ModuleEmbeddingScreen.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
final class ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$4$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ ManagedActivityResultLauncher<Intent, ActivityResult> $confirmation;
    final /* synthetic */ State<EmbeddingInstallState> $installation$delegate;
    final /* synthetic */ State<Lifecycle.State> $lifecycleState$delegate;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$4$1(ManagedActivityResultLauncher<Intent, ActivityResult> managedActivityResultLauncher, State<EmbeddingInstallState> state, State<? extends Lifecycle.State> state2, Continuation<? super ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$4$1> continuation) {
        super(2, continuation);
        this.$confirmation = managedActivityResultLauncher;
        this.$installation$delegate = state;
        this.$lifecycleState$delegate = state2;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$4$1(this.$confirmation, this.$installation$delegate, this.$lifecycleState$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) throws Throwable {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label == 0) {
            ResultKt.throwOnFailure(obj);
            Intent confirmation = ModuleEmbeddingScreenKt.ModuleEmbeddingScreen$lambda$3(this.$installation$delegate).getConfirmation();
            if (confirmation != null && ModuleEmbeddingScreenKt.ModuleEmbeddingScreen$lambda$4(this.$lifecycleState$delegate).isAtLeast(Lifecycle.State.RESUMED)) {
                EmbeddingInstaller.INSTANCE.confirmationLaunched();
                try {
                    this.$confirmation.launch(confirmation);
                } catch (Exception unused) {
                    EmbeddingInstaller.INSTANCE.confirmationFailed();
                }
            }
            return Unit.INSTANCE;
        }
        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
    }
}
