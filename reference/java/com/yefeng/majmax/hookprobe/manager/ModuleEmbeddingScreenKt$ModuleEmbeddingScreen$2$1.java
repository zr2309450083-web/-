package com.yefeng.majmax.hookprobe.manager;

import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.State;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: ModuleEmbeddingScreen.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
@DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1", f = "ModuleEmbeddingScreen.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
final class ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ EmbeddedArtifact $artifact;
    final /* synthetic */ EmbeddingInstallState $currentInstallation;
    final /* synthetic */ EmbeddingWork $currentWork;
    final /* synthetic */ boolean $installedNow;
    final /* synthetic */ Function1<String, Unit> $onMessage;
    final /* synthetic */ MutableState<String> $reportedSuccess$delegate;
    final /* synthetic */ EmbeddingTarget $target;
    final /* synthetic */ State<EmbeddingWork> $work$delegate;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1(boolean z, EmbeddingInstallState embeddingInstallState, EmbeddingTarget embeddingTarget, EmbeddingWork embeddingWork, EmbeddedArtifact embeddedArtifact, Function1<? super String, Unit> function1, State<EmbeddingWork> state, MutableState<String> mutableState, Continuation<? super ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1> continuation) {
        super(2, continuation);
        this.$installedNow = z;
        this.$currentInstallation = embeddingInstallState;
        this.$target = embeddingTarget;
        this.$currentWork = embeddingWork;
        this.$artifact = embeddedArtifact;
        this.$onMessage = function1;
        this.$work$delegate = state;
        this.$reportedSuccess$delegate = mutableState;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$2$1(this.$installedNow, this.$currentInstallation, this.$target, this.$currentWork, this.$artifact, this.$onMessage, this.$work$delegate, this.$reportedSuccess$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Code duplicated, block: B:15:0x003f  */
    /* JADX WARN: Code duplicated, block: B:6:0x0017  */
    public final Object invokeSuspend(Object obj) throws Throwable {
        EmbeddingWork embeddingWork;
        String str;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label == 0) {
            ResultKt.throwOnFailure(obj);
            if (ModuleEmbeddingScreenKt.ModuleEmbeddingScreen$lambda$2(this.$work$delegate).getBusy()) {
                str = null;
            } else if (this.$installedNow) {
                EmbeddingInstallState embeddingInstallState = this.$currentInstallation;
                if ((embeddingInstallState != null ? embeddingInstallState.getError() : null) == null) {
                    str = "installed:" + this.$target.getPackageName();
                } else {
                    embeddingWork = this.$currentWork;
                    if (embeddingWork == null) {
                        str = null;
                    } else {
                        str = null;
                    }
                }
            } else {
                embeddingWork = this.$currentWork;
                if (embeddingWork == null && embeddingWork.getSaved()) {
                    EmbeddedArtifact embeddedArtifact = this.$artifact;
                    str = "saved:" + (embeddedArtifact != null ? embeddedArtifact.getSha256() : null);
                } else {
                    str = null;
                }
            }
            if (str != null && !Intrinsics.areEqual(ModuleEmbeddingScreenKt.ModuleEmbeddingScreen$lambda$54(this.$reportedSuccess$delegate), str)) {
                this.$onMessage.invoke(StringsKt.startsWith$default(str, "installed", false, 2, (Object) null) ? "安装成功，生成的安装包已自动清理。" : "APK 已导出到所选位置。");
            }
            this.$reportedSuccess$delegate.setValue(str);
            return Unit.INSTANCE;
        }
        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
    }
}
