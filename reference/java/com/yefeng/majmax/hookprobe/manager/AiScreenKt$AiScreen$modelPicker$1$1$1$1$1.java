package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.net.Uri;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: AiScreen.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/yefeng/majmax/hookprobe/manager/ImportedPolicy;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
@DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$modelPicker$1$1$1$1$1", f = "AiScreen.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
final class AiScreenKt$AiScreen$modelPicker$1$1$1$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super ImportedPolicy>, Object> {
    final /* synthetic */ Context $context;
    final /* synthetic */ Uri $uri;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    AiScreenKt$AiScreen$modelPicker$1$1$1$1$1(Context context, Uri uri, Continuation<? super AiScreenKt$AiScreen$modelPicker$1$1$1$1$1> continuation) {
        super(2, continuation);
        this.$context = context;
        this.$uri = uri;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        Continuation<Unit> aiScreenKt$AiScreen$modelPicker$1$1$1$1$1 = new AiScreenKt$AiScreen$modelPicker$1$1$1$1$1(this.$context, this.$uri, continuation);
        aiScreenKt$AiScreen$modelPicker$1$1$1$1$1.L$0 = obj;
        return aiScreenKt$AiScreen$modelPicker$1$1$1$1$1;
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super ImportedPolicy> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) throws Throwable {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        ImportedPolicy importedPolicyM3574import = OnnxModelStore.INSTANCE.m3574import(this.$context, this.$uri);
        Context context = this.$context;
        try {
            Result.Companion companion = Result.INSTANCE;
            AiNative.configurePolicy(OnnxModelStore.INSTANCE.enabledMask(context));
            Result.m3584constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        return importedPolicyM3574import;
    }
}
