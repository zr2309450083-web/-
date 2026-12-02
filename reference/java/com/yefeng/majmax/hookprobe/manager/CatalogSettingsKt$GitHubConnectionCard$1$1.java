package com.yefeng.majmax.hookprobe.manager;

import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.State;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: CatalogSettings.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
@DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt$GitHubConnectionCard$1$1", f = "CatalogSettings.kt", i = {}, l = {94}, m = "invokeSuspend", n = {}, s = {})
final class CatalogSettingsKt$GitHubConnectionCard$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ MutableState<Long> $clock$delegate;
    final /* synthetic */ State<GitHubSpeedStatus> $speed$delegate;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    CatalogSettingsKt$GitHubConnectionCard$1$1(MutableState<Long> mutableState, State<GitHubSpeedStatus> state, Continuation<? super CatalogSettingsKt$GitHubConnectionCard$1$1> continuation) {
        super(2, continuation);
        this.$clock$delegate = mutableState;
        this.$speed$delegate = state;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new CatalogSettingsKt$GitHubConnectionCard$1$1(this.$clock$delegate, this.$speed$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0037  */
    /* JADX WARN: Code duplicated, block: B:13:0x0044 A[RETURN] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:12:0x0042 -> B:14:0x0045). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object invokeSuspend(java.lang.Object r8) {
        /*
            r7 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r7.label
            r2 = 1
            if (r1 == 0) goto L17
            if (r1 != r2) goto Lf
            kotlin.ResultKt.throwOnFailure(r8)
            goto L45
        Lf:
            java.lang.IllegalStateException r7 = new java.lang.IllegalStateException
            java.lang.String r8 = "call to 'resume' before 'invoke' with coroutine"
            r7.<init>(r8)
            throw r7
        L17:
            kotlin.ResultKt.throwOnFailure(r8)
            androidx.compose.runtime.MutableState<java.lang.Long> r8 = r7.$clock$delegate
            long r3 = android.os.SystemClock.elapsedRealtime()
            com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt.access$GitHubConnectionCard$lambda$27(r8, r3)
        L23:
            androidx.compose.runtime.MutableState<java.lang.Long> r8 = r7.$clock$delegate
            long r3 = com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt.access$GitHubConnectionCard$lambda$26(r8)
            androidx.compose.runtime.State<com.yefeng.majmax.hookprobe.manager.GitHubSpeedStatus> r8 = r7.$speed$delegate
            com.yefeng.majmax.hookprobe.manager.GitHubSpeedStatus r8 = com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt.access$GitHubConnectionCard$lambda$2(r8)
            long r5 = r8.getCooldownUntil()
            int r8 = (r3 > r5 ? 1 : (r3 == r5 ? 0 : -1))
            if (r8 >= 0) goto L4f
            r8 = r7
            kotlin.coroutines.Continuation r8 = (kotlin.coroutines.Continuation) r8
            r7.label = r2
            r3 = 1000(0x3e8, double:4.94E-321)
            java.lang.Object r8 = kotlinx.coroutines.DelayKt.delay(r3, r8)
            if (r8 != r0) goto L45
            return r0
        L45:
            androidx.compose.runtime.MutableState<java.lang.Long> r8 = r7.$clock$delegate
            long r3 = android.os.SystemClock.elapsedRealtime()
            com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt.access$GitHubConnectionCard$lambda$27(r8, r3)
            goto L23
        L4f:
            kotlin.Unit r7 = kotlin.Unit.INSTANCE
            return r7
        */
        throw new UnsupportedOperationException("Method not decompiled: com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt$GitHubConnectionCard$1$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
