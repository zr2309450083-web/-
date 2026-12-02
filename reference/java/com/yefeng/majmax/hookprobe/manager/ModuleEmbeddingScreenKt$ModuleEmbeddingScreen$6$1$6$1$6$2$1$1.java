package com.yefeng.majmax.hookprobe.manager;

import android.net.Uri;
import androidx.activity.compose.ManagedActivityResultLauncher;
import androidx.compose.runtime.MutableState;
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
@DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6$2$1$1", f = "ModuleEmbeddingScreen.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
final class ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6$2$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ EmbeddedArtifact $artifact;
    final /* synthetic */ ManagedActivityResultLauncher<String, Uri> $export;
    final /* synthetic */ MutableState<Boolean> $exportLaunchError$delegate;
    final /* synthetic */ MutableState<Boolean> $exportPending$delegate;
    final /* synthetic */ MutableState<String> $pendingFile$delegate;
    final /* synthetic */ EmbeddingTarget $target;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6$2$1$1(ManagedActivityResultLauncher<String, Uri> managedActivityResultLauncher, EmbeddingTarget embeddingTarget, EmbeddedArtifact embeddedArtifact, MutableState<Boolean> mutableState, MutableState<String> mutableState2, MutableState<Boolean> mutableState3, Continuation<? super ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6$2$1$1> continuation) {
        super(2, continuation);
        this.$export = managedActivityResultLauncher;
        this.$target = embeddingTarget;
        this.$artifact = embeddedArtifact;
        this.$exportPending$delegate = mutableState;
        this.$pendingFile$delegate = mutableState2;
        this.$exportLaunchError$delegate = mutableState3;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6$2$1$1(this.$export, this.$target, this.$artifact, this.$exportPending$delegate, this.$pendingFile$delegate, this.$exportLaunchError$delegate, continuation);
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
            this.$export.launch(this.$target.getPackageName() + "-maxhook-" + this.$artifact.getModuleVersion() + "-lspatched.apk");
        } catch (Exception unused) {
            ModuleEmbeddingScreenKt.ModuleEmbeddingScreen$lambda$35(this.$exportPending$delegate, false);
            this.$pendingFile$delegate.setValue(null);
            ModuleEmbeddingScreenKt.ModuleEmbeddingScreen$lambda$42(this.$exportLaunchError$delegate, true);
        }
        return Unit.INSTANCE;
    }
}
