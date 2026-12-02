package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.content.res.Configuration;
import android.os.Bundle;
import androidx.activity.ComponentActivity;
import androidx.activity.compose.ComponentActivityKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionContext;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import java.util.concurrent.CancellationException;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.CoroutineStart;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0007\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0012\u0010\b\u001a\u00020\t2\b\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0014J\b\u0010\f\u001a\u00020\tH\u0014J\u0010\u0010\r\u001a\u00020\t2\u0006\u0010\u000e\u001a\u00020\u000fH\u0016J\b\u0010\u0010\u001a\u00020\tH\u0014R\u0014\u0010\u0004\u001a\u00020\u0005X\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/MainActivity;", "Landroidx/activity/ComponentActivity;", "<init>", "()V", "exportScope", "Lkotlinx/coroutines/CoroutineScope;", "getExportScope$MajsoulHookProbe_arm64Release", "()Lkotlinx/coroutines/CoroutineScope;", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "onResume", "onConfigurationChanged", "newConfig", "Landroid/content/res/Configuration;", "onDestroy", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class MainActivity extends ComponentActivity {
    public static final int $stable = 8;
    private final CoroutineScope exportScope = MainActivityKt.newExportScope();

    /* JADX INFO: renamed from: getExportScope$MajsoulHookProbe_arm64Release, reason: from getter */
    public final CoroutineScope getExportScope() {
        return this.exportScope;
    }

    /* JADX WARN: Multi-variable type inference failed */
    protected void onCreate(Bundle savedInstanceState) {
        Context context = (Context) this;
        ManagerThemeState.INSTANCE.load(context);
        ManagerThemeChoice managerThemeChoice = (ManagerThemeChoice) ManagerThemeState.INSTANCE.getChoice().getValue();
        MainActivity mainActivity = this;
        Configuration configuration = getResources().getConfiguration();
        Intrinsics.checkNotNullExpressionValue(configuration, "getConfiguration(...)");
        ManagerThemeKt.applyManagerWindow(mainActivity, managerThemeChoice, managerThemeChoice.dark(ManagerThemeKt.managerSystemDark(configuration)));
        super.onCreate(savedInstanceState);
        ManagerLanguageState.INSTANCE.load(context);
        ManagerLanguageState.syncSystemLanguage$default(ManagerLanguageState.INSTANCE, null, 1, null);
        ComponentActivityKt.setContent$default(mainActivity, (CompositionContext) null, ComposableLambdaKt.composableLambdaInstance(-2131776145, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.MainActivity.onCreate.1
            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                invoke((Composer) obj, ((Number) obj2).intValue());
                return Unit.INSTANCE;
            }

            public final void invoke(Composer composer, int i) {
                if ((i & 3) == 2 && composer.getSkipping()) {
                    composer.skipToGroupEnd();
                    return;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(-2131776145, i, -1, "com.yefeng.majmax.hookprobe.manager.MainActivity.onCreate.<anonymous> (MainActivity.kt:118)");
                }
                MainActivityKt.HookManagerApp(MainActivity.this.getExportScope(), composer, 0);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
            }
        }), 1, (Object) null);
        BuildersKt.launch$default(this.exportScope, Dispatchers.getIO(), (CoroutineStart) null, new AnonymousClass2(getApplicationContext(), null), 2, (Object) null);
    }

    /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.MainActivity$onCreate$2, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivity.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 0, 0}, xi = 48)
    @DebugMetadata(c = "com.yefeng.majmax.hookprobe.manager.MainActivity$onCreate$2", f = "MainActivity.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Context $app;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(Context context, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$app = context;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$app, continuation);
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
            DiagnosticsAccess diagnosticsAccess = DiagnosticsAccess.INSTANCE;
            Context context = this.$app;
            Intrinsics.checkNotNull(context);
            DiagnosticsAccess.grantToGame$default(diagnosticsAccess, context, null, 2, null);
            DiagnosticsStore diagnosticsStore = DiagnosticsStore.INSTANCE;
            Context context2 = this.$app;
            Intrinsics.checkNotNull(context2);
            diagnosticsStore.cleanExpiredExports(context2);
            CatalogUpdates catalogUpdates = CatalogUpdates.INSTANCE;
            Context context3 = this.$app;
            Intrinsics.checkNotNull(context3);
            catalogUpdates.check(context3);
            return Unit.INSTANCE;
        }
    }

    protected void onResume() {
        super.onResume();
        ManagerLanguageState.syncSystemLanguage$default(ManagerLanguageState.INSTANCE, null, 1, null);
        ManagerThemeChoice managerThemeChoice = (ManagerThemeChoice) ManagerThemeState.INSTANCE.getChoice().getValue();
        MainActivity mainActivity = this;
        Configuration configuration = getResources().getConfiguration();
        Intrinsics.checkNotNullExpressionValue(configuration, "getConfiguration(...)");
        ManagerThemeKt.applyManagerWindow(mainActivity, managerThemeChoice, managerThemeChoice.dark(ManagerThemeKt.managerSystemDark(configuration)));
    }

    public void onConfigurationChanged(Configuration newConfig) {
        Intrinsics.checkNotNullParameter(newConfig, "newConfig");
        super.onConfigurationChanged(newConfig);
        ManagerLanguageState.INSTANCE.syncSystemLanguage(ManagerSystemLanguage.INSTANCE.resolve(newConfig.getLocales().size() > 0 ? newConfig.getLocales().get(0) : null));
        ManagerThemeChoice managerThemeChoice = (ManagerThemeChoice) ManagerThemeState.INSTANCE.getChoice().getValue();
        ManagerThemeKt.applyManagerWindow(this, managerThemeChoice, managerThemeChoice.dark(ManagerThemeKt.managerSystemDark(newConfig)));
    }

    protected void onDestroy() {
        super.onDestroy();
        CoroutineScopeKt.cancel$default(this.exportScope, (CancellationException) null, 1, (Object) null);
    }
}
