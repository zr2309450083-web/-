package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.State;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: CatalogSettings.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
@DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.CatalogSettingsKt$GitHubConnectionCard$2$1", f = "CatalogSettings.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
final class CatalogSettingsKt$GitHubConnectionCard$2$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Context $context;
    final /* synthetic */ MutableState<Boolean> $enabled$delegate;
    final /* synthetic */ MutableState<String> $prefix$delegate;
    final /* synthetic */ MutableState<GitHubRoute> $saved$delegate;
    final /* synthetic */ MutableState<String> $source$delegate;
    final /* synthetic */ State<GitHubSpeedStatus> $speed$delegate;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    CatalogSettingsKt$GitHubConnectionCard$2$1(Context context, State<GitHubSpeedStatus> state, MutableState<GitHubRoute> mutableState, MutableState<Boolean> mutableState2, MutableState<String> mutableState3, MutableState<String> mutableState4, Continuation<? super CatalogSettingsKt$GitHubConnectionCard$2$1> continuation) {
        super(2, continuation);
        this.$context = context;
        this.$speed$delegate = state;
        this.$saved$delegate = mutableState;
        this.$enabled$delegate = mutableState2;
        this.$source$delegate = mutableState3;
        this.$prefix$delegate = mutableState4;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new CatalogSettingsKt$GitHubConnectionCard$2$1(this.$context, this.$speed$delegate, this.$saved$delegate, this.$enabled$delegate, this.$source$delegate, this.$prefix$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) throws Throwable {
        Object next;
        String prefix;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label == 0) {
            ResultKt.throwOnFailure(obj);
            if (CatalogSettingsKt.GitHubConnectionCard$lambda$2(this.$speed$delegate).getCompletedAt() > 0 && CatalogSettingsKt.GitHubConnectionCard$lambda$2(this.$speed$delegate).getWinner() != null) {
                CatalogSettingsKt.GitHubConnectionCard$lambda$5(this.$saved$delegate, GitHubConnection.INSTANCE.settings(this.$context));
                CatalogSettingsKt.GitHubConnectionCard$lambda$8(this.$enabled$delegate, CatalogSettingsKt.GitHubConnectionCard$lambda$4(this.$saved$delegate).getAccelerated());
                MutableState<String> mutableState = this.$source$delegate;
                List<GitHubConnection.Preset> presets = GitHubConnection.INSTANCE.getPresets();
                MutableState<GitHubRoute> mutableState2 = this.$saved$delegate;
                Iterator<T> it = presets.iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                } while (!Intrinsics.areEqual(((GitHubConnection.Preset) next).getPrefix(), CatalogSettingsKt.GitHubConnectionCard$lambda$4(mutableState2).getPrefix()));
                GitHubConnection.Preset preset = (GitHubConnection.Preset) next;
                if (preset == null || (prefix = preset.getPrefix()) == null) {
                    prefix = "";
                }
                mutableState.setValue(prefix);
                CatalogSettingsKt.GitHubConnectionCard$lambda$15(this.$prefix$delegate, GitHubConnection.INSTANCE.customPrefix(this.$context));
            }
            return Unit.INSTANCE;
        }
        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
    }
}
