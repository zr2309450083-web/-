package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.MutableIntState;
import androidx.compose.runtime.MutableState;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;
import org.json.JSONException;

/* JADX INFO: compiled from: AiScreen.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
final class AiScreenKt$AiScreen$11$2 implements Function2<Composer, Integer, Unit> {
    final /* synthetic */ Context $context;
    final /* synthetic */ MutableState<Integer> $deleteModel$delegate;
    final /* synthetic */ ManagerLanguage $language;
    final /* synthetic */ MutableState<Boolean> $modelBusy$delegate;
    final /* synthetic */ MutableState<String> $modelMessage$delegate;
    final /* synthetic */ MutableIntState $modelRefresh$delegate;
    final /* synthetic */ int $players;
    final /* synthetic */ CoroutineScope $scope;

    AiScreenKt$AiScreen$11$2(CoroutineScope coroutineScope, Context context, int i, MutableState<Integer> mutableState, MutableState<Boolean> mutableState2, MutableState<String> mutableState3, MutableIntState mutableIntState, ManagerLanguage managerLanguage) {
        this.$scope = coroutineScope;
        this.$context = context;
        this.$players = i;
        this.$deleteModel$delegate = mutableState;
        this.$modelBusy$delegate = mutableState2;
        this.$modelMessage$delegate = mutableState3;
        this.$modelRefresh$delegate = mutableIntState;
        this.$language = managerLanguage;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
        invoke((Composer) obj, ((Number) obj2).intValue());
        return Unit.INSTANCE;
    }

    /*  JADX ERROR: JadxRuntimeException in pass: ConstructorVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r1v6 ??, still in use, count: 1, list:
          (r1v6 ?? I:java.lang.Object) from 0x0060: INVOKE (r15v0 ?? I:androidx.compose.runtime.Composer), (r1v6 ?? I:java.lang.Object) INTERFACE call: androidx.compose.runtime.Composer.updateRememberedValue(java.lang.Object):void (LINE:690)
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
        jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r1v6 ??, still in use, count: 1, list:
          (r1v6 ?? I:java.lang.Object) from 0x0060: INVOKE (r15v0 ?? I:androidx.compose.runtime.Composer), (r1v6 ?? I:java.lang.Object) INTERFACE call: androidx.compose.runtime.Composer.updateRememberedValue(java.lang.Object):void (LINE:690)
        	at jadx.core.utils.InsnRemover.removeSsaVar(InsnRemover.java:164)
        	at jadx.core.utils.InsnRemover.unbindResult(InsnRemover.java:129)
        	at jadx.core.utils.InsnRemover.lambda$unbindInsns$1(InsnRemover.java:101)
        	at java.base/java.util.ArrayList.forEach(Unknown Source)
        	at jadx.core.utils.InsnRemover.unbindInsns(InsnRemover.java:100)
        	at jadx.core.utils.InsnRemover.perform(InsnRemover.java:75)
        	at jadx.core.dex.visitors.ConstructorVisitor.replaceInvoke(ConstructorVisitor.java:59)
        */
    /*  JADX ERROR: Method generation error
        jadx.core.utils.exceptions.JadxRuntimeException: Code variable not set in r15v0 ??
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
    public static final Unit invoke$lambda$2$lambda$1(final int i, MutableState mutableState, final Context context, CoroutineScope coroutineScope, MutableState mutableState2, MutableState mutableState3, MutableIntState mutableIntState) {
        mutableState.setValue(null);
        AiScreenKt.AiScreen$changeModel(coroutineScope, mutableState2, context, mutableState3, mutableIntState, i == 4 ? "四麻自定义模型已从可选槽位移除。" : "三麻自定义模型已从可选槽位移除。", (64 & 64) != 0 ? false : false, new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.AiScreenKt$AiScreen$11$2$$ExternalSyntheticLambda0
            public final Object invoke() {
                return AiScreenKt$AiScreen$11$2.invoke$lambda$2$lambda$1$lambda$0(context, i);
            }
        });
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$2$lambda$1$lambda$0(Context context, int i) throws JSONException {
        OnnxModelStore.INSTANCE.delete(context, i);
        return Unit.INSTANCE;
    }
}
