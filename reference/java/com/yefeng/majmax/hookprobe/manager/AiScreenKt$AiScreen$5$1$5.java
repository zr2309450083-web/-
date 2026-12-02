package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.net.Uri;
import androidx.activity.compose.ManagedActivityResultLauncher;
import androidx.compose.foundation.interaction.MutableInteractionSource;
import androidx.compose.foundation.layout.ColumnScope;
import androidx.compose.material3.TabKt;
import androidx.compose.material3.TextKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.MutableIntState;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.text.TextStyle;
import androidx.compose.ui.text.font.FontFamily;
import androidx.compose.ui.text.font.FontStyle;
import androidx.compose.ui.text.font.FontWeight;
import androidx.compose.ui.text.style.TextAlign;
import androidx.compose.ui.text.style.TextDecoration;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlinx.coroutines.CoroutineScope;
import org.json.JSONException;

/* JADX INFO: compiled from: AiScreen.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
final class AiScreenKt$AiScreen$5$1$5 implements Function3<ColumnScope, Composer, Integer, Unit> {
    final /* synthetic */ Context $context;
    final /* synthetic */ MutableState<Integer> $deleteModel$delegate;
    final /* synthetic */ MutableState<Boolean> $fourCustom$delegate;
    final /* synthetic */ MutableState<ImportedPolicy> $fourModel$delegate;
    final /* synthetic */ ManagerLanguage $language;
    final /* synthetic */ MutableState<Boolean> $modelBusy$delegate;
    final /* synthetic */ MutableState<String> $modelMessage$delegate;
    final /* synthetic */ ManagedActivityResultLauncher<String[], Uri> $modelPicker;
    final /* synthetic */ MutableIntState $modelRefresh$delegate;
    final /* synthetic */ MutableIntState $modelTab$delegate;
    final /* synthetic */ MutableState<Boolean> $modelsLoading$delegate;
    final /* synthetic */ ManagedActivityResultLauncher<String, Boolean> $notificationPermission;
    final /* synthetic */ CoroutineScope $scope;
    final /* synthetic */ MutableState<Boolean> $threeCustom$delegate;
    final /* synthetic */ MutableState<ImportedPolicy> $threeModel$delegate;

    AiScreenKt$AiScreen$5$1$5(ManagedActivityResultLauncher<String[], Uri> managedActivityResultLauncher, CoroutineScope coroutineScope, Context context, ManagerLanguage managerLanguage, ManagedActivityResultLauncher<String, Boolean> managedActivityResultLauncher2, MutableIntState mutableIntState, MutableState<Boolean> mutableState, MutableState<Boolean> mutableState2, MutableState<ImportedPolicy> mutableState3, MutableState<Boolean> mutableState4, MutableState<String> mutableState5, MutableIntState mutableIntState2, MutableState<Integer> mutableState6, MutableState<ImportedPolicy> mutableState7, MutableState<Boolean> mutableState8) {
        this.$modelPicker = managedActivityResultLauncher;
        this.$scope = coroutineScope;
        this.$context = context;
        this.$language = managerLanguage;
        this.$notificationPermission = managedActivityResultLauncher2;
        this.$modelTab$delegate = mutableIntState;
        this.$modelsLoading$delegate = mutableState;
        this.$modelBusy$delegate = mutableState2;
        this.$fourModel$delegate = mutableState3;
        this.$fourCustom$delegate = mutableState4;
        this.$modelMessage$delegate = mutableState5;
        this.$modelRefresh$delegate = mutableIntState2;
        this.$deleteModel$delegate = mutableState6;
        this.$threeModel$delegate = mutableState7;
        this.$threeCustom$delegate = mutableState8;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
        invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
        return Unit.INSTANCE;
    }

    /*  JADX ERROR: JadxRuntimeException in pass: ConstructorVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r1v94 ??, still in use, count: 1, list:
          (r1v94 ?? I:java.lang.Object) from 0x032a: INVOKE (r32v0 ?? I:androidx.compose.runtime.Composer), (r1v94 ?? I:java.lang.Object) INTERFACE call: androidx.compose.runtime.Composer.updateRememberedValue(java.lang.Object):void (LINE:760)
        	at jadx.core.utils.InsnRemover.removeSsaVar(InsnRemover.java:164)
        	at jadx.core.utils.InsnRemover.unbindResult(InsnRemover.java:129)
        	at jadx.core.utils.InsnRemover.lambda$unbindInsns$1(InsnRemover.java:101)
        	at java.base/java.util.ArrayList.forEach(Unknown Source)
        	at jadx.core.utils.InsnRemover.unbindInsns(InsnRemover.java:100)
        	at jadx.core.utils.InsnRemover.perform(InsnRemover.java:75)
        	at jadx.core.dex.visitors.ConstructorVisitor.replaceInvoke(ConstructorVisitor.java:59)
        	at jadx.core.dex.visitors.ConstructorVisitor.visit(ConstructorVisitor.java:42)
        */
    public final void invoke(
    /*  JADX ERROR: JadxRuntimeException in pass: ConstructorVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r1v94 ??, still in use, count: 1, list:
          (r1v94 ?? I:java.lang.Object) from 0x032a: INVOKE (r32v0 ?? I:androidx.compose.runtime.Composer), (r1v94 ?? I:java.lang.Object) INTERFACE call: androidx.compose.runtime.Composer.updateRememberedValue(java.lang.Object):void (LINE:760)
        	at jadx.core.utils.InsnRemover.removeSsaVar(InsnRemover.java:164)
        	at jadx.core.utils.InsnRemover.unbindResult(InsnRemover.java:129)
        	at jadx.core.utils.InsnRemover.lambda$unbindInsns$1(InsnRemover.java:101)
        	at java.base/java.util.ArrayList.forEach(Unknown Source)
        	at jadx.core.utils.InsnRemover.unbindInsns(InsnRemover.java:100)
        	at jadx.core.utils.InsnRemover.perform(InsnRemover.java:75)
        	at jadx.core.dex.visitors.ConstructorVisitor.replaceInvoke(ConstructorVisitor.java:59)
        */
    /*  JADX ERROR: Method generation error
        jadx.core.utils.exceptions.JadxRuntimeException: Code variable not set in r31v0 ??
        	at jadx.core.dex.instructions.args.SSAVar.getCodeVar(SSAVar.java:236)
        	at jadx.core.codegen.MethodGen.addMethodArguments(MethodGen.java:215)
        	at jadx.core.codegen.MethodGen.addDefinition(MethodGen.java:150)
        	at jadx.core.codegen.ClassGen.addMethodCode(ClassGen.java:415)
        	at jadx.core.codegen.ClassGen.addMethod(ClassGen.java:345)
        	at jadx.core.codegen.ClassGen.lambda$addInnerClsAndMethods$3(ClassGen.java:299)
        	at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(Unknown Source)
        	at java.base/java.util.ArrayList.forEach(Unknown Source)
        	at java.base/java.util.stream.SortedOps$RefSortingSink.end(Unknown Source)
        	at java.base/java.util.stream.Sink$ChainedReference.end(Unknown Source)
        */

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$2$lambda$1$lambda$0(Context context, ManagedActivityResultLauncher managedActivityResultLauncher) {
        AiScreenKt.AiScreen$start(context, managedActivityResultLauncher, true);
        return Unit.INSTANCE;
    }

    /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$5$2, reason: invalid class name */
    /* JADX INFO: compiled from: AiScreen.kt */
    @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
    static final class AnonymousClass2 implements Function2<Composer, Integer, Unit> {
        final /* synthetic */ ManagerLanguage $language;
        final /* synthetic */ MutableIntState $modelTab$delegate;

        AnonymousClass2(ManagerLanguage managerLanguage, MutableIntState mutableIntState) {
            this.$language = managerLanguage;
            this.$modelTab$delegate = mutableIntState;
        }

        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
            invoke((Composer) obj, ((Number) obj2).intValue());
            return Unit.INSTANCE;
        }

        public final void invoke(Composer composer, int i) {
            if ((i & 3) != 2 || !composer.getSkipping()) {
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(-797562912, i, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:421)");
                }
                boolean z = true;
                List listListOf = CollectionsKt.listOf(new String[]{ManagerLanguageKt.tr(this.$language, "四麻", "Four-player", "四人打ち"), ManagerLanguageKt.tr(this.$language, "三麻", "Three-player", "三人打ち")});
                final MutableIntState mutableIntState = this.$modelTab$delegate;
                final int i2 = 0;
                for (Object obj : listListOf) {
                    int i3 = i2 + 1;
                    if (i2 < 0) {
                        CollectionsKt.throwIndexOverflow();
                    }
                    final String str = (String) obj;
                    boolean z2 = AiScreenKt.AiScreen$lambda$17(mutableIntState) == i2 ? z : false;
                    composer.startReplaceGroup(-1347282712);
                    boolean zChanged = composer.changed(mutableIntState) | composer.changed(i2);
                    Object objRememberedValue = composer.rememberedValue();
                    if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                        objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$5$2$$ExternalSyntheticLambda0
                            public final Object invoke() {
                                return AiScreenKt$AiScreen$5$1$5.AnonymousClass2.invoke$lambda$2$lambda$1$lambda$0(i2, mutableIntState);
                            }
                        };
                        composer.updateRememberedValue(objRememberedValue);
                    }
                    composer.endReplaceGroup();
                    TabKt.Tab-wqdebIU(z2, (Function0) objRememberedValue, (Modifier) null, false, ComposableLambdaKt.rememberComposableLambda(-1283211476, z, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$5$2$1$2
                        public /* bridge */ /* synthetic */ Object invoke(Object obj2, Object obj3) {
                            invoke((Composer) obj2, ((Number) obj3).intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(Composer composer2, int i4) {
                            if ((i4 & 3) == 2 && composer2.getSkipping()) {
                                composer2.skipToGroupEnd();
                                return;
                            }
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(-1283211476, i4, -1, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:422)");
                            }
                            TextKt.Text--4IGK_g(str, (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer2, 0, 0, 131070);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                        }
                    }, composer, 54), (Function2) null, 0L, 0L, (MutableInteractionSource) null, composer, 24576, 492);
                    i2 = i3;
                    z = z;
                    mutableIntState = mutableIntState;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                    return;
                }
                return;
            }
            composer.skipToGroupEnd();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$2$lambda$1$lambda$0(int i, MutableIntState mutableIntState) {
            mutableIntState.setIntValue(i);
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$4$lambda$3(ManagedActivityResultLauncher managedActivityResultLauncher) {
        managedActivityResultLauncher.launch(new String[]{"*/*"});
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$7$lambda$6(final Context context, CoroutineScope coroutineScope, MutableState mutableState, MutableState mutableState2, MutableIntState mutableIntState) {
        AiScreenKt.AiScreen$changeModel(coroutineScope, mutableState, context, mutableState2, mutableIntState, "四麻已选择内置策略；当前牌局保持原模型，下一次完整牌局同步时生效。", (64 & 64) != 0 ? false : false, new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$5$$ExternalSyntheticLambda0
            public final Object invoke() {
                return AiScreenKt$AiScreen$5$1$5.invoke$lambda$7$lambda$6$lambda$5(context);
            }
        });
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$7$lambda$6$lambda$5(Context context) throws JSONException {
        OnnxModelStore.INSTANCE.selectBuiltIn(context, 4);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$10$lambda$9(final Context context, CoroutineScope coroutineScope, MutableState mutableState, MutableState mutableState2, MutableIntState mutableIntState) {
        AiScreenKt.AiScreen$changeModel(coroutineScope, mutableState, context, mutableState2, mutableIntState, "四麻自定义策略将在下一次完整牌局同步时生效。", true, new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$5$$ExternalSyntheticLambda5
            public final Object invoke() {
                return AiScreenKt$AiScreen$5$1$5.invoke$lambda$10$lambda$9$lambda$8(context);
            }
        });
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$10$lambda$9$lambda$8(Context context) throws JSONException {
        OnnxModelStore.INSTANCE.selectCustom(context, 4);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$12$lambda$11(MutableState mutableState) {
        mutableState.setValue(4);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$14$lambda$13(CoroutineScope coroutineScope, MutableState mutableState, MutableState mutableState2, Context context, MutableState mutableState3) {
        AiScreenKt.AiScreen$selfTestModel(coroutineScope, mutableState, mutableState2, context, mutableState3, 4);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$16$lambda$15(ManagedActivityResultLauncher managedActivityResultLauncher) {
        managedActivityResultLauncher.launch(new String[]{"*/*"});
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$19$lambda$18(final Context context, CoroutineScope coroutineScope, MutableState mutableState, MutableState mutableState2, MutableIntState mutableIntState) {
        AiScreenKt.AiScreen$changeModel(coroutineScope, mutableState, context, mutableState2, mutableIntState, "三麻已选择内置策略；当前牌局保持原模型，下一次完整牌局同步时生效。", (64 & 64) != 0 ? false : false, new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$5$$ExternalSyntheticLambda4
            public final Object invoke() {
                return AiScreenKt$AiScreen$5$1$5.invoke$lambda$19$lambda$18$lambda$17(context);
            }
        });
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$19$lambda$18$lambda$17(Context context) throws JSONException {
        OnnxModelStore.INSTANCE.selectBuiltIn(context, 3);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$22$lambda$21(final Context context, CoroutineScope coroutineScope, MutableState mutableState, MutableState mutableState2, MutableIntState mutableIntState) {
        AiScreenKt.AiScreen$changeModel(coroutineScope, mutableState, context, mutableState2, mutableIntState, "三麻自定义策略将在下一次完整牌局同步时生效。", true, new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$5$1$5$$ExternalSyntheticLambda6
            public final Object invoke() {
                return AiScreenKt$AiScreen$5$1$5.invoke$lambda$22$lambda$21$lambda$20(context);
            }
        });
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$22$lambda$21$lambda$20(Context context) throws JSONException {
        OnnxModelStore.INSTANCE.selectCustom(context, 3);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$24$lambda$23(MutableState mutableState) {
        mutableState.setValue(3);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$26$lambda$25(CoroutineScope coroutineScope, MutableState mutableState, MutableState mutableState2, Context context, MutableState mutableState3) {
        AiScreenKt.AiScreen$selfTestModel(coroutineScope, mutableState, mutableState2, context, mutableState3, 3);
        return Unit.INSTANCE;
    }
}
