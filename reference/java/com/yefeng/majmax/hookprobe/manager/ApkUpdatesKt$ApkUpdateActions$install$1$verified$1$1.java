package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import java.io.File;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: ApkUpdates.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
@DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.ApkUpdatesKt$ApkUpdateActions$install$1$verified$1$1", f = "ApkUpdates.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
final class ApkUpdatesKt$ApkUpdateActions$install$1$verified$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Context $context;
    final /* synthetic */ File $file;
    final /* synthetic */ ApkRelease $release;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    ApkUpdatesKt$ApkUpdateActions$install$1$verified$1$1(Context context, File file, ApkRelease apkRelease, Continuation<? super ApkUpdatesKt$ApkUpdateActions$install$1$verified$1$1> continuation) {
        super(2, continuation);
        this.$context = context;
        this.$file = file;
        this.$release = apkRelease;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new ApkUpdatesKt$ApkUpdateActions$install$1$verified$1$1(this.$context, this.$file, this.$release, continuation);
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
        ApkUpdates.INSTANCE.verify$MajsoulHookProbe_arm64Release(this.$context, this.$file, this.$release);
        return Unit.INSTANCE;
    }
}
