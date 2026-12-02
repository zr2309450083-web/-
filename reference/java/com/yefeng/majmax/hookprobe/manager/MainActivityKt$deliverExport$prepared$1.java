package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.content.Intent;
import java.io.File;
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

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "Lkotlin/Result;", "Landroid/content/Intent;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
@DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.MainActivityKt$deliverExport$prepared$1", f = "MainActivity.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
final class MainActivityKt$deliverExport$prepared$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Result<? extends Intent>>, Object> {
    final /* synthetic */ Context $appContext;
    final /* synthetic */ File $file;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    MainActivityKt$deliverExport$prepared$1(Context context, File file, Continuation<? super MainActivityKt$deliverExport$prepared$1> continuation) {
        super(2, continuation);
        this.$appContext = context;
        this.$file = file;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        Continuation<Unit> mainActivityKt$deliverExport$prepared$1 = new MainActivityKt$deliverExport$prepared$1(this.$appContext, this.$file, continuation);
        mainActivityKt$deliverExport$prepared$1.L$0 = obj;
        return mainActivityKt$deliverExport$prepared$1;
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Result<? extends Intent>> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) throws Throwable {
        Object objM3584constructorimpl;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        Context context = this.$appContext;
        File file = this.$file;
        try {
            Result.Companion companion = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(DiagnosticsStore.INSTANCE.shareIntent(context, file));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        return Result.m3583boximpl(objM3584constructorimpl);
    }
}
