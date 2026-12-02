package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import androidx.activity.compose.ManagedActivityResultLauncher;
import androidx.activity.result.ActivityResult;
import androidx.compose.foundation.BorderStroke;
import androidx.compose.foundation.interaction.MutableInteractionSource;
import androidx.compose.foundation.layout.Arrangement;
import androidx.compose.foundation.layout.BoxKt;
import androidx.compose.foundation.layout.BoxScope;
import androidx.compose.foundation.layout.BoxScopeInstance;
import androidx.compose.foundation.layout.ColumnScope;
import androidx.compose.foundation.layout.FlowLayoutKt;
import androidx.compose.foundation.layout.FlowRowOverflow;
import androidx.compose.foundation.layout.FlowRowScope;
import androidx.compose.foundation.layout.PaddingValues;
import androidx.compose.foundation.layout.RowKt;
import androidx.compose.foundation.layout.RowScope;
import androidx.compose.foundation.layout.RowScopeInstance;
import androidx.compose.foundation.layout.SizeKt;
import androidx.compose.foundation.lazy.LazyListScope;
import androidx.compose.foundation.text.selection.SelectionContainerKt;
import androidx.compose.material3.ButtonColors;
import androidx.compose.material3.ButtonElevation;
import androidx.compose.material3.ButtonKt;
import androidx.compose.material3.MaterialTheme;
import androidx.compose.material3.TextKt;
import androidx.compose.runtime.Applier;
import androidx.compose.runtime.ComposablesKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionLocalMap;
import androidx.compose.runtime.DisposableEffectResult;
import androidx.compose.runtime.DisposableEffectScope;
import androidx.compose.runtime.IntState;
import androidx.compose.runtime.MutableIntState;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
import androidx.compose.runtime.SnapshotMutationPolicy;
import androidx.compose.runtime.SnapshotStateKt;
import androidx.compose.runtime.State;
import androidx.compose.runtime.Updater;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import androidx.compose.ui.Alignment;
import androidx.compose.ui.ComposedModifierKt;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.graphics.Shape;
import androidx.compose.ui.layout.MeasurePolicy;
import androidx.compose.ui.node.ComposeUiNode;
import androidx.compose.ui.text.TextStyle;
import androidx.compose.ui.text.font.FontFamily;
import androidx.compose.ui.text.font.FontStyle;
import androidx.compose.ui.text.font.FontWeight;
import androidx.compose.ui.text.style.TextAlign;
import androidx.compose.ui.text.style.TextDecoration;
import androidx.compose.ui.unit.Dp;
import androidx.core.app.NotificationCompat;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleEventObserver;
import androidx.lifecycle.LifecycleOwner;
import androidx.profileinstaller.ProfileVerifier;
import com.yefeng.majmax.hookprobe.GameClients;
import java.util.List;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.CoroutineContext;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineStart;

/* JADX INFO: compiled from: ModuleEmbeddingScreen.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000l\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000b\n\u0002\b\b\u001a+\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0014\b\u0002\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00010\u0005H\u0001¢\u0006\u0002\u0010\u0007\u001a\u0018\u0010\b\u001a\u00020\u00062\u0006\u0010\t\u001a\u00020\u00062\u0006\u0010\n\u001a\u00020\u000bH\u0000\u001a\u0014\u0010\f\u001a\u00020\u0006*\u00020\r2\u0006\u0010\n\u001a\u00020\u000bH\u0002\u001a\u001d\u0010\u000e\u001a\u00020\u00012\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\n\u001a\u00020\u000bH\u0003¢\u0006\u0002\u0010\u0011\u001a\u0014\u0010\u0012\u001a\u00020\u0006*\u00020\u00132\u0006\u0010\n\u001a\u00020\u000bH\u0002\u001a\u0014\u0010\u0012\u001a\u00020\u0006*\u00020\u00102\u0006\u0010\n\u001a\u00020\u000bH\u0002\u001a\u0018\u0010\u0014\u001a\u00020\u00062\u0006\u0010\u0015\u001a\u00020\u00062\u0006\u0010\n\u001a\u00020\u000bH\u0002¨\u0006\u0016²\u0006\n\u0010\u0017\u001a\u00020\u0018X\u008a\u0084\u0002²\u0006\n\u0010\u0019\u001a\u00020\u001aX\u008a\u0084\u0002²\u0006\n\u0010\u001b\u001a\u00020\u001cX\u008a\u0084\u0002²\u0006\n\u0010\u001d\u001a\u00020\u0006X\u008a\u008e\u0002²\u0006\f\u0010\u001e\u001a\u0004\u0018\u00010\u001fX\u008a\u008e\u0002²\u0006\f\u0010 \u001a\u0004\u0018\u00010!X\u008a\u008e\u0002²\u0006\f\u0010\"\u001a\u0004\u0018\u00010#X\u008a\u008e\u0002²\u0006\n\u0010$\u001a\u00020%X\u008a\u008e\u0002²\u0006\n\u0010&\u001a\u00020'X\u008a\u008e\u0002²\u0006\n\u0010(\u001a\u00020'X\u008a\u008e\u0002²\u0006\n\u0010)\u001a\u00020'X\u008a\u008e\u0002²\u0006\n\u0010*\u001a\u00020'X\u008a\u008e\u0002²\u0006\f\u0010+\u001a\u0004\u0018\u00010\u0006X\u008a\u008e\u0002²\u0006\n\u0010,\u001a\u00020'X\u008a\u008e\u0002²\u0006\f\u0010-\u001a\u0004\u0018\u00010\u0006X\u008a\u008e\u0002²\u0006\f\u0010.\u001a\u0004\u0018\u00010\u0006X\u008a\u008e\u0002²\u0006\f\u0010/\u001a\u0004\u0018\u00010\u0006X\u008a\u008e\u0002"}, d2 = {"ModuleEmbeddingScreen", "", "padding", "Landroidx/compose/foundation/layout/PaddingValues;", "onMessage", "Lkotlin/Function1;", "", "(Landroidx/compose/foundation/layout/PaddingValues;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V", "embeddingNoticeText", "raw", "language", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "title", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;", "EmbeddingStepIndicator", "phase", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;", "(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Landroidx/compose/runtime/Composer;I)V", "describe", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddedStatus;", "embeddingError", "code", "MajsoulHookProbe_arm64Release", "work", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;", "installation", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInstallState;", "lifecycleState", "Landroidx/lifecycle/Lifecycle$State;", "selected", "inspection", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;", "engine", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingEngineStatus;", "storedArtifact", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;", "refresh", "", "checking", "", "targetsOpen", "licenseOpen", "exportPending", "pendingFile", "exportLaunchError", "requestedInstallFile", "installLaunchError", "reportedSuccess"}, k = 2, mv = {2, 0, 0}, xi = 48)
public final class ModuleEmbeddingScreenKt {

    /* JADX INFO: compiled from: ModuleEmbeddingScreen.kt */
    @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;
        public static final /* synthetic */ int[] $EnumSwitchMapping$1;

        static {
            int[] iArr = new int[EmbeddingPhase.values().length];
            try {
                iArr[EmbeddingPhase.CHECKING.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[EmbeddingPhase.IDLE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[EmbeddingPhase.EXTRACTING.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[EmbeddingPhase.READING.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                iArr[EmbeddingPhase.VERIFYING.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                iArr[EmbeddingPhase.DONE.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                iArr[EmbeddingPhase.SIGNING.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                iArr[EmbeddingPhase.REWRITING.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                iArr[EmbeddingPhase.INJECTING.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                iArr[EmbeddingPhase.EMBEDDING.ordinal()] = 10;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                iArr[EmbeddingPhase.UPDATING.ordinal()] = 11;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                iArr[EmbeddingPhase.WRITING.ordinal()] = 12;
            } catch (NoSuchFieldError unused12) {
            }
            try {
                iArr[EmbeddingPhase.SAVING.ordinal()] = 13;
            } catch (NoSuchFieldError unused13) {
            }
            try {
                iArr[EmbeddingPhase.INSTALLING.ordinal()] = 14;
            } catch (NoSuchFieldError unused14) {
            }
            $EnumSwitchMapping$0 = iArr;
            int[] iArr2 = new int[EmbeddedStatus.values().length];
            try {
                iArr2[EmbeddedStatus.NOT_INSTALLED.ordinal()] = 1;
            } catch (NoSuchFieldError unused15) {
            }
            try {
                iArr2[EmbeddedStatus.NONE.ordinal()] = 2;
            } catch (NoSuchFieldError unused16) {
            }
            try {
                iArr2[EmbeddedStatus.FRAMEWORK_ONLY.ordinal()] = 3;
            } catch (NoSuchFieldError unused17) {
            }
            try {
                iArr2[EmbeddedStatus.OTHER_MODULES.ordinal()] = 4;
            } catch (NoSuchFieldError unused18) {
            }
            try {
                iArr2[EmbeddedStatus.CURRENT_MODULE.ordinal()] = 5;
            } catch (NoSuchFieldError unused19) {
            }
            try {
                iArr2[EmbeddedStatus.UNREADABLE.ordinal()] = 6;
            } catch (NoSuchFieldError unused20) {
            }
            $EnumSwitchMapping$1 = iArr2;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit EmbeddingStepIndicator$lambda$78(EmbeddingPhase embeddingPhase, ManagerLanguage managerLanguage, int i, Composer composer, int i2) {
        EmbeddingStepIndicator(embeddingPhase, managerLanguage, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit ModuleEmbeddingScreen$lambda$77(PaddingValues paddingValues, Function1 function1, int i, int i2, Composer composer, int i3) {
        ModuleEmbeddingScreen(paddingValues, function1, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1), i2);
        return Unit.INSTANCE;
    }

    public static final /* synthetic */ EmbeddingWork access$ModuleEmbeddingScreen$lambda$2(State state) {
        return ModuleEmbeddingScreen$lambda$2(state);
    }

    public static final /* synthetic */ EmbeddingInstallState access$ModuleEmbeddingScreen$lambda$3(State state) {
        return ModuleEmbeddingScreen$lambda$3(state);
    }

    public static final /* synthetic */ boolean access$ModuleEmbeddingScreen$lambda$34(MutableState mutableState) {
        return ModuleEmbeddingScreen$lambda$34(mutableState);
    }

    public static final /* synthetic */ String access$embeddingError(String str, ManagerLanguage managerLanguage) {
        return embeddingError(str, managerLanguage);
    }

    /*  JADX ERROR: JadxRuntimeException in pass: ConstructorVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r1v2 ??, still in use, count: 1, list:
          (r1v2 ?? I:java.lang.Object) from 0x0606: INVOKE (r14v0 ?? I:androidx.compose.runtime.Composer), (r1v2 ?? I:java.lang.Object) INTERFACE call: androidx.compose.runtime.Composer.updateRememberedValue(java.lang.Object):void (LINE:645)
        	at jadx.core.utils.InsnRemover.removeSsaVar(InsnRemover.java:164)
        	at jadx.core.utils.InsnRemover.unbindResult(InsnRemover.java:129)
        	at jadx.core.utils.InsnRemover.lambda$unbindInsns$1(InsnRemover.java:101)
        	at java.base/java.util.ArrayList.forEach(Unknown Source)
        	at jadx.core.utils.InsnRemover.unbindInsns(InsnRemover.java:100)
        	at jadx.core.utils.InsnRemover.perform(InsnRemover.java:75)
        	at jadx.core.dex.visitors.ConstructorVisitor.replaceInvoke(ConstructorVisitor.java:59)
        	at jadx.core.dex.visitors.ConstructorVisitor.visit(ConstructorVisitor.java:42)
        */
    public static final void ModuleEmbeddingScreen(
    /*  JADX ERROR: JadxRuntimeException in pass: ConstructorVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r1v2 ??, still in use, count: 1, list:
          (r1v2 ?? I:java.lang.Object) from 0x0606: INVOKE (r14v0 ?? I:androidx.compose.runtime.Composer), (r1v2 ?? I:java.lang.Object) INTERFACE call: androidx.compose.runtime.Composer.updateRememberedValue(java.lang.Object):void (LINE:645)
        	at jadx.core.utils.InsnRemover.removeSsaVar(InsnRemover.java:164)
        	at jadx.core.utils.InsnRemover.unbindResult(InsnRemover.java:129)
        	at jadx.core.utils.InsnRemover.lambda$unbindInsns$1(InsnRemover.java:101)
        	at java.base/java.util.ArrayList.forEach(Unknown Source)
        	at jadx.core.utils.InsnRemover.unbindInsns(InsnRemover.java:100)
        	at jadx.core.utils.InsnRemover.perform(InsnRemover.java:75)
        	at jadx.core.dex.visitors.ConstructorVisitor.replaceInvoke(ConstructorVisitor.java:59)
        */
    /*  JADX ERROR: Method generation error
        jadx.core.utils.exceptions.JadxRuntimeException: Code variable not set in r64v0 ??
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
    public static final Unit ModuleEmbeddingScreen$lambda$1$lambda$0(String str) {
        Intrinsics.checkNotNullParameter(str, "it");
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MutableState ModuleEmbeddingScreen$lambda$6$lambda$5(Context context) {
        return SnapshotStateKt.mutableStateOf$default(EmbeddingTargets.INSTANCE.selected(context).getPackageName(), (SnapshotMutationPolicy) null, 2, (Object) null);
    }

    private static final String ModuleEmbeddingScreen$lambda$7(MutableState<String> mutableState) {
        return (String) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final EmbeddingInspection ModuleEmbeddingScreen$lambda$11(MutableState<EmbeddingInspection> mutableState) {
        return (EmbeddingInspection) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final EmbeddingEngineStatus ModuleEmbeddingScreen$lambda$14(MutableState<EmbeddingEngineStatus> mutableState) {
        return (EmbeddingEngineStatus) ((State) mutableState).getValue();
    }

    private static final EmbeddedArtifact ModuleEmbeddingScreen$lambda$17(MutableState<EmbeddedArtifact> mutableState) {
        return (EmbeddedArtifact) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int ModuleEmbeddingScreen$lambda$20(MutableIntState mutableIntState) {
        return ((IntState) mutableIntState).getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean ModuleEmbeddingScreen$lambda$23(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void ModuleEmbeddingScreen$lambda$24(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean ModuleEmbeddingScreen$lambda$26(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void ModuleEmbeddingScreen$lambda$27(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MutableState ModuleEmbeddingScreen$lambda$29$lambda$28() {
        return SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
    }

    private static final boolean ModuleEmbeddingScreen$lambda$30(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void ModuleEmbeddingScreen$lambda$31(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MutableState ModuleEmbeddingScreen$lambda$33$lambda$32() {
        return SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean ModuleEmbeddingScreen$lambda$34(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void ModuleEmbeddingScreen$lambda$35(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MutableState ModuleEmbeddingScreen$lambda$37$lambda$36() {
        return SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);
    }

    private static final String ModuleEmbeddingScreen$lambda$38(MutableState<String> mutableState) {
        return (String) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean ModuleEmbeddingScreen$lambda$41(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void ModuleEmbeddingScreen$lambda$42(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MutableState ModuleEmbeddingScreen$lambda$44$lambda$43() {
        return SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);
    }

    private static final String ModuleEmbeddingScreen$lambda$45(MutableState<String> mutableState) {
        return (String) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String ModuleEmbeddingScreen$lambda$48(MutableState<String> mutableState) {
        return (String) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MutableState ModuleEmbeddingScreen$lambda$53$lambda$52() {
        return SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String ModuleEmbeddingScreen$lambda$54(MutableState<String> mutableState) {
        return (String) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:14:0x0039  */
    /* JADX WARN: Code duplicated, block: B:9:0x001e  */
    public static final Unit ModuleEmbeddingScreen$lambda$60$lambda$59(EmbeddedArtifact embeddedArtifact, Context context, EmbeddingTarget embeddingTarget, MutableState mutableState, MutableState mutableState2, ActivityResult activityResult) {
        Intrinsics.checkNotNullParameter(activityResult, "it");
        if (embeddedArtifact != null) {
            if (!Intrinsics.areEqual(embeddedArtifact.getFile().getName(), ModuleEmbeddingScreen$lambda$45(mutableState))) {
                embeddedArtifact = null;
            }
            if (embeddedArtifact == null) {
                embeddedArtifact = ModuleEmbedding.INSTANCE.artifact(context, embeddingTarget);
                if (embeddedArtifact != null) {
                    embeddedArtifact = null;
                } else {
                    embeddedArtifact = null;
                }
            }
        } else {
            embeddedArtifact = ModuleEmbedding.INSTANCE.artifact(context, embeddingTarget);
            if (embeddedArtifact != null || !Intrinsics.areEqual(embeddedArtifact.getFile().getName(), ModuleEmbeddingScreen$lambda$45(mutableState))) {
                embeddedArtifact = null;
            }
        }
        mutableState.setValue(null);
        if (embeddedArtifact != null && context.getPackageManager().canRequestPackageInstalls()) {
            if (EmbeddingInstaller.INSTANCE.hasPending(context)) {
                EmbeddingInstaller.INSTANCE.retry(context, embeddedArtifact);
            } else {
                EmbeddingInstaller.INSTANCE.install(context, embeddedArtifact);
            }
        } else {
            mutableState2.setValue("install_permission");
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit ModuleEmbeddingScreen$lambda$62$lambda$61(MutableIntState mutableIntState, ActivityResult activityResult) {
        Intrinsics.checkNotNullParameter(activityResult, "it");
        mutableIntState.setIntValue(ModuleEmbeddingScreen$lambda$20(mutableIntState) + 1);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:11:0x002f  */
    /* JADX WARN: Code duplicated, block: B:16:0x004a  */
    public static final Unit ModuleEmbeddingScreen$lambda$66$lambda$65(Context context, EmbeddingTarget embeddingTarget, MutableState mutableState, MutableState mutableState2, MutableState mutableState3, Uri uri) {
        ModuleEmbeddingScreen$lambda$35(mutableState, false);
        if (uri != null) {
            EmbeddedArtifact artifact = ((EmbeddingWork) ModuleEmbedding.INSTANCE.getState().getValue()).getArtifact();
            if (artifact == null) {
                artifact = ModuleEmbedding.INSTANCE.artifact(context, embeddingTarget);
                if (artifact != null || !Intrinsics.areEqual(artifact.getFile().getName(), ModuleEmbeddingScreen$lambda$38(mutableState2))) {
                    artifact = null;
                }
            } else {
                if (!Intrinsics.areEqual(artifact.getFile().getName(), ModuleEmbeddingScreen$lambda$38(mutableState2))) {
                    artifact = null;
                }
                if (artifact == null) {
                    artifact = ModuleEmbedding.INSTANCE.artifact(context, embeddingTarget);
                    if (artifact != null) {
                        artifact = null;
                    } else {
                        artifact = null;
                    }
                }
            }
            if (artifact != null) {
                ModuleEmbedding.INSTANCE.export(context, artifact, uri);
            } else {
                ModuleEmbeddingScreen$lambda$42(mutableState3, true);
            }
        }
        mutableState2.setValue(null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final DisposableEffectResult ModuleEmbeddingScreen$lambda$70$lambda$69(final Lifecycle lifecycle, final MutableIntState mutableIntState, DisposableEffectScope disposableEffectScope) {
        Intrinsics.checkNotNullParameter(disposableEffectScope, "$this$DisposableEffect");
        final LifecycleEventObserver lifecycleEventObserver = new LifecycleEventObserver() { // from class: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$$ExternalSyntheticLambda6
            @Override // androidx.lifecycle.LifecycleEventObserver
            public final void onStateChanged(LifecycleOwner lifecycleOwner, Lifecycle.Event event) {
                ModuleEmbeddingScreenKt.ModuleEmbeddingScreen$lambda$70$lambda$69$lambda$67(mutableIntState, lifecycleOwner, event);
            }
        };
        lifecycle.addObserver(lifecycleEventObserver);
        return new DisposableEffectResult() { // from class: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$lambda$70$lambda$69$$inlined$onDispose$1
            public void dispose() {
                lifecycle.removeObserver(lifecycleEventObserver);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void ModuleEmbeddingScreen$lambda$70$lambda$69$lambda$67(MutableIntState mutableIntState, LifecycleOwner lifecycleOwner, Lifecycle.Event event) {
        Intrinsics.checkNotNullParameter(lifecycleOwner, "<unused var>");
        Intrinsics.checkNotNullParameter(event, NotificationCompat.CATEGORY_EVENT);
        if (event == Lifecycle.Event.ON_RESUME) {
            mutableIntState.setIntValue(ModuleEmbeddingScreen$lambda$20(mutableIntState) + 1);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit ModuleEmbeddingScreen$lambda$74$lambda$73(final EmbeddingInstallState embeddingInstallState, final EmbeddedArtifact embeddedArtifact, final ManagerLanguage managerLanguage, final MutableIntState mutableIntState, final MutableState mutableState, final State state, final MutableState mutableState2, final MutableState mutableState3, final boolean z, final MutableState mutableState4, final MutableState mutableState5, final EmbeddingTarget embeddingTarget, final Context context, final MutableState mutableState6, final MutableState mutableState7, final EmbeddingWork embeddingWork, final MutableState mutableState8, final MutableState mutableState9, final ManagedActivityResultLauncher managedActivityResultLauncher, final State state2, final MutableState mutableState10, final CoroutineScope coroutineScope, final ManagedActivityResultLauncher managedActivityResultLauncher2, MutableState mutableState11, LazyListScope lazyListScope) {
        boolean z2;
        LazyListScope lazyListScope2;
        Intrinsics.checkNotNullParameter(lazyListScope, "$this$ManagerLazyPage");
        ManagerLayoutKt.managerSection(lazyListScope, "intro", ComposableLambdaKt.composableLambdaInstance(-1508770227, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$1
            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                return Unit.INSTANCE;
            }

            public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                Intrinsics.checkNotNullParameter(columnScope, "$this$managerSection");
                if ((i & 17) == 16 && composer.getSkipping()) {
                    composer.skipToGroupEnd();
                    return;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(-1508770227, i, -1, "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreen.<anonymous>.<anonymous>.<anonymous> (ModuleEmbeddingScreen.kt:163)");
                }
                TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "将当前模块嵌入目标应用，APK 默认保存在应用内部，可直接安装。", "Embed the current module. APKs are saved inside this app and can be installed directly.", "現在のモジュールを埋め込み、アプリ内に APK を保存して直接インストールできます。"), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer, 0, 0, 131066);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
            }
        }));
        ManagerLayoutKt.managerSection(lazyListScope, "engine", ComposableLambdaKt.composableLambdaInstance(590414788, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$2

            /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$2$1, reason: invalid class name */
            /* JADX INFO: compiled from: ModuleEmbeddingScreen.kt */
            @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
            static final class AnonymousClass1 implements Function3<ColumnScope, Composer, Integer, Unit> {
                final /* synthetic */ MutableState<Boolean> $checking$delegate;
                final /* synthetic */ MutableState<EmbeddingEngineStatus> $engine$delegate;
                final /* synthetic */ ManagerLanguage $language;
                final /* synthetic */ MutableIntState $refresh$delegate;
                final /* synthetic */ State<EmbeddingWork> $work$delegate;

                AnonymousClass1(ManagerLanguage managerLanguage, MutableIntState mutableIntState, MutableState<Boolean> mutableState, State<EmbeddingWork> state, MutableState<EmbeddingEngineStatus> mutableState2) {
                    this.$language = managerLanguage;
                    this.$refresh$delegate = mutableIntState;
                    this.$checking$delegate = mutableState;
                    this.$work$delegate = state;
                    this.$engine$delegate = mutableState2;
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                    invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                    String strTr;
                    long j;
                    Intrinsics.checkNotNullParameter(columnScope, "$this$ManagerCard");
                    if ((i & 17) != 16 || !composer.getSkipping()) {
                        if (ComposerKt.isTraceInProgress()) {
                            ComposerKt.traceEventStart(543871747, i, -1, "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous> (ModuleEmbeddingScreen.kt:171)");
                        }
                        Modifier modifierFillMaxWidth$default = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
                        Alignment.Vertical centerVertically = Alignment.Companion.getCenterVertically();
                        final ManagerLanguage managerLanguage = this.$language;
                        final MutableIntState mutableIntState = this.$refresh$delegate;
                        MutableState<Boolean> mutableState = this.$checking$delegate;
                        State<EmbeddingWork> state = this.$work$delegate;
                        ComposerKt.sourceInformationMarkerStart(composer, 693286680, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo");
                        MeasurePolicy measurePolicyRowMeasurePolicy = RowKt.rowMeasurePolicy(Arrangement.INSTANCE.getStart(), centerVertically, composer, 48);
                        ComposerKt.sourceInformationMarkerStart(composer, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                        int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer, 0);
                        CompositionLocalMap currentCompositionLocalMap = composer.getCurrentCompositionLocalMap();
                        Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composer, modifierFillMaxWidth$default);
                        Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
                        ComposerKt.sourceInformationMarkerStart(composer, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                        if (!(composer.getApplier() instanceof Applier)) {
                            ComposablesKt.invalidApplier();
                        }
                        composer.startReusableNode();
                        if (composer.getInserting()) {
                            composer.createNode(constructor);
                        } else {
                            composer.useNode();
                        }
                        Composer composer2 = Updater.constructor-impl(composer);
                        Updater.set-impl(composer2, measurePolicyRowMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                        Updater.set-impl(composer2, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                        Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                        if (composer2.getInserting() || !Intrinsics.areEqual(composer2.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                            composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                            composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                        }
                        Updater.set-impl(composer2, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                        ComposerKt.sourceInformationMarkerStart(composer, -407840262, "C101@5126L9:Row.kt#2w3rfo");
                        TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "LSPatch 状态", "LSPatch status", "LSPatch の状態"), RowScope.weight$default(RowScopeInstance.INSTANCE, Modifier.Companion, 1.0f, false, 2, (Object) null), 0L, 0L, (FontStyle) null, FontWeight.INSTANCE.getSemiBold(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getTitleMedium(), composer, ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 0, 65500);
                        composer.startReplaceGroup(-580148518);
                        Object objRememberedValue = composer.rememberedValue();
                        if (objRememberedValue == Composer.Companion.getEmpty()) {
                            objRememberedValue = 
                            /*  JADX ERROR: Method code generation error
                                jadx.core.utils.exceptions.CodegenException: Error generate insn: 0x0178: CONSTRUCTOR (r1v54 'objRememberedValue' java.lang.Object) = (r10v0 'mutableIntState' androidx.compose.runtime.MutableIntState A[DONT_INLINE]) A[MD:(androidx.compose.runtime.MutableIntState):void (m)] (LINE:175) call: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$2$1$$ExternalSyntheticLambda0.<init>(androidx.compose.runtime.MutableIntState):void type: CONSTRUCTOR in method: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$2.1.invoke(androidx.compose.foundation.layout.ColumnScope, androidx.compose.runtime.Composer, int):void, file: E:\xitongwenjianjitubiaoshipin\wendang\shipin\deepseek-harness\default-workspace\.recovery-tools\classes2.dex
                                	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:310)
                                	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:273)
                                	at jadx.core.codegen.RegionGen.makeSimpleBlock(RegionGen.java:94)
                                	at jadx.core.dex.nodes.IBlock.generate(IBlock.java:15)
                                	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:126)
                                	at jadx.core.dex.regions.conditions.IfRegion.generate(IfRegion.java:90)
                                	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:126)
                                	at jadx.core.dex.regions.conditions.IfRegion.generate(IfRegion.java:90)
                                	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                	at jadx.core.codegen.MethodGen.addRegionInsns(MethodGen.java:291)
                                	at jadx.core.codegen.MethodGen.addInstructions(MethodGen.java:270)
                                	at jadx.core.codegen.ClassGen.addMethodCode(ClassGen.java:420)
                                	at jadx.core.codegen.ClassGen.addMethod(ClassGen.java:345)
                                	at jadx.core.codegen.ClassGen.lambda$addInnerClsAndMethods$3(ClassGen.java:299)
                                	at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(Unknown Source)
                                	at java.base/java.util.ArrayList.forEach(Unknown Source)
                                	at java.base/java.util.stream.SortedOps$RefSortingSink.end(Unknown Source)
                                	at java.base/java.util.stream.Sink$ChainedReference.end(Unknown Source)
                                Caused by: jadx.core.utils.exceptions.JadxRuntimeException: Expected class to be processed at this point, class: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$2$1$$ExternalSyntheticLambda0, state: NOT_LOADED
                                	at jadx.core.dex.nodes.ClassNode.ensureProcessed(ClassNode.java:315)
                                	at jadx.core.codegen.InsnGen.inlineAnonymousConstructor(InsnGen.java:807)
                                	at jadx.core.codegen.InsnGen.makeConstructor(InsnGen.java:730)
                                	at jadx.core.codegen.InsnGen.makeInsnBody(InsnGen.java:418)
                                	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:303)
                                	... 29 more
                                */
                            /*
                                Method dump skipped, instruction units count: 963
                                To view this dump add '--comments-level debug' option
                            */
                            throw new UnsupportedOperationException("Method not decompiled: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$2.AnonymousClass1.invoke(androidx.compose.foundation.layout.ColumnScope, androidx.compose.runtime.Composer, int):void");
                        }

                        /* JADX INFO: Access modifiers changed from: private */
                        public static final Unit invoke$lambda$2$lambda$1$lambda$0(MutableIntState mutableIntState) {
                            mutableIntState.setIntValue(ModuleEmbeddingScreenKt.ModuleEmbeddingScreen$lambda$20(mutableIntState) + 1);
                            return Unit.INSTANCE;
                        }
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                        invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                        Intrinsics.checkNotNullParameter(columnScope, "$this$managerSection");
                        if ((i & 17) != 16 || !composer.getSkipping()) {
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(590414788, i, -1, "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreen.<anonymous>.<anonymous>.<anonymous> (ModuleEmbeddingScreen.kt:170)");
                            }
                            ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(543871747, true, new AnonymousClass1(managerLanguage, mutableIntState, mutableState, state, mutableState2), composer, 54), composer, 3072, 7);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                                return;
                            }
                            return;
                        }
                        composer.skipToGroupEnd();
                    }
                }));
                ManagerLayoutKt.managerSection(lazyListScope, "target", ComposableLambdaKt.composableLambdaInstance(-1495428027, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3

                    /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1, reason: invalid class name */
                    /* JADX INFO: compiled from: ModuleEmbeddingScreen.kt */
                    @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                    static final class AnonymousClass1 implements Function3<ColumnScope, Composer, Integer, Unit> {
                        final /* synthetic */ Context $context;
                        final /* synthetic */ MutableState<Boolean> $exportLaunchError$delegate;
                        final /* synthetic */ MutableState<Boolean> $exportPending$delegate;
                        final /* synthetic */ MutableState<EmbeddingInspection> $inspection$delegate;
                        final /* synthetic */ ManagerLanguage $language;
                        final /* synthetic */ boolean $locked;
                        final /* synthetic */ MutableState<String> $selected$delegate;
                        final /* synthetic */ EmbeddingTarget $target;
                        final /* synthetic */ MutableState<Boolean> $targetsOpen$delegate;

                        AnonymousClass1(ManagerLanguage managerLanguage, MutableState<EmbeddingInspection> mutableState, boolean z, MutableState<Boolean> mutableState2, MutableState<Boolean> mutableState3, EmbeddingTarget embeddingTarget, Context context, MutableState<String> mutableState4, MutableState<Boolean> mutableState5) {
                            this.$language = managerLanguage;
                            this.$inspection$delegate = mutableState;
                            this.$locked = z;
                            this.$targetsOpen$delegate = mutableState2;
                            this.$exportPending$delegate = mutableState3;
                            this.$target = embeddingTarget;
                            this.$context = context;
                            this.$selected$delegate = mutableState4;
                            this.$exportLaunchError$delegate = mutableState5;
                        }

                        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                            invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                            String strTr;
                            List<String> modules;
                            EmbeddedStatus status;
                            String version;
                            Intrinsics.checkNotNullParameter(columnScope, "$this$ManagerCard");
                            if ((i & 17) != 16 || !composer.getSkipping()) {
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(-1541971068, i, -1, "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous> (ModuleEmbeddingScreen.kt:200)");
                                }
                                Modifier modifierFillMaxWidth$default = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
                                Alignment.Vertical centerVertically = Alignment.Companion.getCenterVertically();
                                Arrangement.Horizontal horizontal = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(8));
                                ManagerLanguage managerLanguage = this.$language;
                                MutableState<EmbeddingInspection> mutableState = this.$inspection$delegate;
                                ComposerKt.sourceInformationMarkerStart(composer, 693286680, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo");
                                MeasurePolicy measurePolicyRowMeasurePolicy = RowKt.rowMeasurePolicy(horizontal, centerVertically, composer, 54);
                                ComposerKt.sourceInformationMarkerStart(composer, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                                int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer, 0);
                                CompositionLocalMap currentCompositionLocalMap = composer.getCurrentCompositionLocalMap();
                                Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composer, modifierFillMaxWidth$default);
                                Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
                                ComposerKt.sourceInformationMarkerStart(composer, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                                if (!(composer.getApplier() instanceof Applier)) {
                                    ComposablesKt.invalidApplier();
                                }
                                composer.startReusableNode();
                                if (composer.getInserting()) {
                                    composer.createNode(constructor);
                                } else {
                                    composer.useNode();
                                }
                                Composer composer2 = Updater.constructor-impl(composer);
                                Updater.set-impl(composer2, measurePolicyRowMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                Updater.set-impl(composer2, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                if (composer2.getInserting() || !Intrinsics.areEqual(composer2.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                                    composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                                    composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                                }
                                Updater.set-impl(composer2, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                                ComposerKt.sourceInformationMarkerStart(composer, -407840262, "C101@5126L9:Row.kt#2w3rfo");
                                TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "嵌入目标", "Target app", "対象アプリ"), RowScope.weight$default(RowScopeInstance.INSTANCE, Modifier.Companion, 1.0f, false, 2, (Object) null), 0L, 0L, (FontStyle) null, FontWeight.INSTANCE.getSemiBold(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getTitleMedium(), composer, ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 0, 65500);
                                composer.startReplaceGroup(-580084987);
                                EmbeddingInspection embeddingInspectionModuleEmbeddingScreen$lambda$11 = ModuleEmbeddingScreenKt.ModuleEmbeddingScreen$lambda$11(mutableState);
                                if (embeddingInspectionModuleEmbeddingScreen$lambda$11 != null && (version = embeddingInspectionModuleEmbeddingScreen$lambda$11.getVersion()) != null && version.length() > 0) {
                                    EmbeddingInspection embeddingInspectionModuleEmbeddingScreen$lambda$12 = ModuleEmbeddingScreenKt.ModuleEmbeddingScreen$lambda$11(mutableState);
                                    String str = "已安装 " + (embeddingInspectionModuleEmbeddingScreen$lambda$12 != null ? embeddingInspectionModuleEmbeddingScreen$lambda$12.getVersion() : null);
                                    EmbeddingInspection embeddingInspectionModuleEmbeddingScreen$lambda$13 = ModuleEmbeddingScreenKt.ModuleEmbeddingScreen$lambda$11(mutableState);
                                    String str2 = "Installed " + (embeddingInspectionModuleEmbeddingScreen$lambda$13 != null ? embeddingInspectionModuleEmbeddingScreen$lambda$13.getVersion() : null);
                                    EmbeddingInspection embeddingInspectionModuleEmbeddingScreen$lambda$14 = ModuleEmbeddingScreenKt.ModuleEmbeddingScreen$lambda$11(mutableState);
                                    ManagerLayoutKt.ManagerBadge(ManagerLanguageKt.tr(managerLanguage, str, str2, "導入済 " + (embeddingInspectionModuleEmbeddingScreen$lambda$14 != null ? embeddingInspectionModuleEmbeddingScreen$lambda$14.getVersion() : null)), false, null, composer, 0, 6);
                                }
                                composer.endReplaceGroup();
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                composer.endNode();
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                ComposerKt.sourceInformationMarkerEnd(composer);
                                boolean z = this.$locked;
                                final MutableState<Boolean> mutableState2 = this.$targetsOpen$delegate;
                                MutableState<Boolean> mutableState3 = this.$exportPending$delegate;
                                final EmbeddingTarget embeddingTarget = this.$target;
                                final ManagerLanguage managerLanguage2 = this.$language;
                                Context context = this.$context;
                                MutableState<String> mutableState4 = this.$selected$delegate;
                                MutableState<Boolean> mutableState5 = this.$exportLaunchError$delegate;
                                ComposerKt.sourceInformationMarkerStart(composer, 733328855, "CC(Box)P(2,1,3)72@3384L130:Box.kt#2w3rfo");
                                Modifier modifier = Modifier.Companion;
                                MeasurePolicy measurePolicyMaybeCachedBoxMeasurePolicy = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.Companion.getTopStart(), false);
                                ComposerKt.sourceInformationMarkerStart(composer, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                                int currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composer, 0);
                                CompositionLocalMap currentCompositionLocalMap2 = composer.getCurrentCompositionLocalMap();
                                Modifier modifierMaterializeModifier2 = ComposedModifierKt.materializeModifier(composer, modifier);
                                Function0<ComposeUiNode> constructor2 = ComposeUiNode.INSTANCE.getConstructor();
                                ComposerKt.sourceInformationMarkerStart(composer, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                                if (!(composer.getApplier() instanceof Applier)) {
                                    ComposablesKt.invalidApplier();
                                }
                                composer.startReusableNode();
                                if (composer.getInserting()) {
                                    composer.createNode(constructor2);
                                } else {
                                    composer.useNode();
                                }
                                Composer composer3 = Updater.constructor-impl(composer);
                                Updater.set-impl(composer3, measurePolicyMaybeCachedBoxMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                Updater.set-impl(composer3, currentCompositionLocalMap2, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash2 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                if (composer3.getInserting() || !Intrinsics.areEqual(composer3.rememberedValue(), Integer.valueOf(currentCompositeKeyHash2))) {
                                    composer3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                                    composer3.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
                                }
                                Updater.set-impl(composer3, modifierMaterializeModifier2, ComposeUiNode.INSTANCE.getSetModifier());
                                ComposerKt.sourceInformationMarkerStart(composer, -2146769399, "C73@3429L9:Box.kt#2w3rfo");
                                BoxScope boxScope = BoxScopeInstance.INSTANCE;
                                composer.startReplaceGroup(-580075293);
                                Object objRememberedValue = composer.rememberedValue();
                                if (objRememberedValue == Composer.Companion.getEmpty()) {
                                    objRememberedValue = 
                                    /*  JADX ERROR: Method code generation error
                                        jadx.core.utils.exceptions.CodegenException: Error generate insn: 0x02b2: CONSTRUCTOR (r0v18 'objRememberedValue' java.lang.Object) = (r9v2 'mutableState2' androidx.compose.runtime.MutableState<java.lang.Boolean> A[DONT_INLINE]) A[MD:(androidx.compose.runtime.MutableState):void (m)] (LINE:210) call: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$$ExternalSyntheticLambda0.<init>(androidx.compose.runtime.MutableState):void type: CONSTRUCTOR in method: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3.1.invoke(androidx.compose.foundation.layout.ColumnScope, androidx.compose.runtime.Composer, int):void, file: E:\xitongwenjianjitubiaoshipin\wendang\shipin\deepseek-harness\default-workspace\.recovery-tools\classes2.dex
                                        	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:310)
                                        	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:273)
                                        	at jadx.core.codegen.RegionGen.makeSimpleBlock(RegionGen.java:94)
                                        	at jadx.core.dex.nodes.IBlock.generate(IBlock.java:15)
                                        	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                        	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                        	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                        	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                        	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:126)
                                        	at jadx.core.dex.regions.conditions.IfRegion.generate(IfRegion.java:90)
                                        	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                        	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                        	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                        	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                        	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:126)
                                        	at jadx.core.dex.regions.conditions.IfRegion.generate(IfRegion.java:90)
                                        	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                        	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                        	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                        	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                        	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                        	at jadx.core.codegen.MethodGen.addRegionInsns(MethodGen.java:291)
                                        	at jadx.core.codegen.MethodGen.addInstructions(MethodGen.java:270)
                                        	at jadx.core.codegen.ClassGen.addMethodCode(ClassGen.java:420)
                                        	at jadx.core.codegen.ClassGen.addMethod(ClassGen.java:345)
                                        	at jadx.core.codegen.ClassGen.lambda$addInnerClsAndMethods$3(ClassGen.java:299)
                                        	at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(Unknown Source)
                                        	at java.base/java.util.ArrayList.forEach(Unknown Source)
                                        	at java.base/java.util.stream.SortedOps$RefSortingSink.end(Unknown Source)
                                        	at java.base/java.util.stream.Sink$ChainedReference.end(Unknown Source)
                                        Caused by: jadx.core.utils.exceptions.JadxRuntimeException: Expected class to be processed at this point, class: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3$1$$ExternalSyntheticLambda0, state: NOT_LOADED
                                        	at jadx.core.dex.nodes.ClassNode.ensureProcessed(ClassNode.java:315)
                                        	at jadx.core.codegen.InsnGen.inlineAnonymousConstructor(InsnGen.java:807)
                                        	at jadx.core.codegen.InsnGen.makeConstructor(InsnGen.java:730)
                                        	at jadx.core.codegen.InsnGen.makeInsnBody(InsnGen.java:418)
                                        	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:303)
                                        	... 29 more
                                        */
                                    /*
                                        Method dump skipped, instruction units count: 1308
                                        To view this dump add '--comments-level debug' option
                                    */
                                    throw new UnsupportedOperationException("Method not decompiled: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$3.AnonymousClass1.invoke(androidx.compose.foundation.layout.ColumnScope, androidx.compose.runtime.Composer, int):void");
                                }

                                /* JADX INFO: Access modifiers changed from: private */
                                public static final Unit invoke$lambda$5$lambda$2$lambda$1(MutableState mutableState) {
                                    ModuleEmbeddingScreenKt.ModuleEmbeddingScreen$lambda$27(mutableState, true);
                                    return Unit.INSTANCE;
                                }

                                /* JADX INFO: Access modifiers changed from: private */
                                public static final Unit invoke$lambda$5$lambda$4$lambda$3(MutableState mutableState) {
                                    ModuleEmbeddingScreenKt.ModuleEmbeddingScreen$lambda$27(mutableState, false);
                                    return Unit.INSTANCE;
                                }
                            }

                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                                Intrinsics.checkNotNullParameter(columnScope, "$this$managerSection");
                                if ((i & 17) != 16 || !composer.getSkipping()) {
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(-1495428027, i, -1, "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreen.<anonymous>.<anonymous>.<anonymous> (ModuleEmbeddingScreen.kt:199)");
                                    }
                                    ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(-1541971068, true, new AnonymousClass1(managerLanguage, mutableState3, z, mutableState4, mutableState5, embeddingTarget, context, mutableState6, mutableState7), composer, 54), composer, 3072, 7);
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                        return;
                                    }
                                    return;
                                }
                                composer.skipToGroupEnd();
                            }
                        }));
                        ManagerLayoutKt.managerSection(lazyListScope, "generate", ComposableLambdaKt.composableLambdaInstance(713696454, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$4

                            /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$4$1, reason: invalid class name */
                            /* JADX INFO: compiled from: ModuleEmbeddingScreen.kt */
                            @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                            static final class AnonymousClass1 implements Function3<ColumnScope, Composer, Integer, Unit> {
                                final /* synthetic */ MutableState<Boolean> $checking$delegate;
                                final /* synthetic */ Context $context;
                                final /* synthetic */ EmbeddingInstallState $currentInstallation;
                                final /* synthetic */ EmbeddingWork $currentWork;
                                final /* synthetic */ MutableState<EmbeddingEngineStatus> $engine$delegate;
                                final /* synthetic */ MutableState<Boolean> $exportLaunchError$delegate;
                                final /* synthetic */ MutableState<Boolean> $exportPending$delegate;
                                final /* synthetic */ MutableState<EmbeddingInspection> $inspection$delegate;
                                final /* synthetic */ MutableState<String> $installLaunchError$delegate;
                                final /* synthetic */ ManagerLanguage $language;
                                final /* synthetic */ boolean $locked;
                                final /* synthetic */ EmbeddingTarget $target;
                                final /* synthetic */ State<EmbeddingWork> $work$delegate;

                                AnonymousClass1(ManagerLanguage managerLanguage, Context context, EmbeddingTarget embeddingTarget, boolean z, EmbeddingWork embeddingWork, MutableState<Boolean> mutableState, MutableState<EmbeddingEngineStatus> mutableState2, MutableState<Boolean> mutableState3, MutableState<Boolean> mutableState4, MutableState<EmbeddingInspection> mutableState5, MutableState<String> mutableState6, State<EmbeddingWork> state, EmbeddingInstallState embeddingInstallState) {
                                    this.$language = managerLanguage;
                                    this.$context = context;
                                    this.$target = embeddingTarget;
                                    this.$locked = z;
                                    this.$currentWork = embeddingWork;
                                    this.$exportLaunchError$delegate = mutableState;
                                    this.$engine$delegate = mutableState2;
                                    this.$checking$delegate = mutableState3;
                                    this.$exportPending$delegate = mutableState4;
                                    this.$inspection$delegate = mutableState5;
                                    this.$installLaunchError$delegate = mutableState6;
                                    this.$work$delegate = state;
                                    this.$currentInstallation = embeddingInstallState;
                                }

                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                    invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                    return Unit.INSTANCE;
                                }

                                /* JADX WARN: Code duplicated, block: B:100:0x04c3  */
                                /* JADX WARN: Code duplicated, block: B:103:0x04cc  */
                                /* JADX WARN: Code duplicated, block: B:112:0x04e4  */
                                /* JADX WARN: Code duplicated, block: B:116:0x04f1  */
                                /* JADX WARN: Code duplicated, block: B:119:0x053f  */
                                /* JADX WARN: Code duplicated, block: B:123:0x0584  */
                                /* JADX WARN: Code duplicated, block: B:126:0x05c6  */
                                /* JADX WARN: Code duplicated, block: B:129:? A[RETURN, SYNTHETIC] */
                                /* JADX WARN: Code duplicated, block: B:57:0x030a  */
                                /* JADX WARN: Code duplicated, block: B:60:0x0320  */
                                /* JADX WARN: Code duplicated, block: B:61:0x0325  */
                                /* JADX WARN: Code duplicated, block: B:64:0x032a  */
                                /* JADX WARN: Code duplicated, block: B:66:0x0332  */
                                /* JADX WARN: Code duplicated, block: B:69:0x033a  */
                                /* JADX WARN: Code duplicated, block: B:81:0x035f  */
                                /* JADX WARN: Code duplicated, block: B:85:0x038d  */
                                /* JADX WARN: Code duplicated, block: B:87:0x0395  */
                                /* JADX WARN: Code duplicated, block: B:88:0x039a  */
                                /* JADX WARN: Code duplicated, block: B:91:0x039f  */
                                /* JADX WARN: Code duplicated, block: B:94:0x03fe  */
                                /* JADX WARN: Code duplicated, block: B:96:0x042b  */
                                public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                                    boolean z;
                                    boolean z2;
                                    boolean z3;
                                    boolean zChangedInstance;
                                    final Context context;
                                    final EmbeddingTarget embeddingTarget;
                                    final MutableState<String> mutableState;
                                    Object objRememberedValue;
                                    EmbeddingInspection embeddingInspectionModuleEmbeddingScreen$lambda$11;
                                    EmbeddedStatus status;
                                    boolean z4;
                                    boolean z5;
                                    String str;
                                    EmbeddingWork embeddingWork;
                                    String error;
                                    String strModuleEmbeddingScreen$lambda$48;
                                    EmbeddingInspection embeddingInspectionModuleEmbeddingScreen$lambda$12;
                                    EmbeddedStatus status2;
                                    EmbeddingInspection embeddingInspectionModuleEmbeddingScreen$lambda$13;
                                    EmbeddingEngineStatus embeddingEngineStatusModuleEmbeddingScreen$lambda$14;
                                    EmbeddingInspection embeddingInspectionModuleEmbeddingScreen$lambda$14;
                                    Intrinsics.checkNotNullParameter(columnScope, "$this$ManagerCard");
                                    if ((i & 17) == 16 && composer.getSkipping()) {
                                        composer.skipToGroupEnd();
                                        return;
                                    }
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(667153413, i, -1, "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous> (ModuleEmbeddingScreen.kt:260)");
                                    }
                                    Modifier modifierFillMaxWidth$default = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
                                    Alignment.Vertical centerVertically = Alignment.Companion.getCenterVertically();
                                    Arrangement.Horizontal horizontal = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(8));
                                    ManagerLanguage managerLanguage = this.$language;
                                    ComposerKt.sourceInformationMarkerStart(composer, 693286680, "CC(Row)P(2,1,3)99@5018L58,100@5081L130:Row.kt#2w3rfo");
                                    MeasurePolicy measurePolicyRowMeasurePolicy = RowKt.rowMeasurePolicy(horizontal, centerVertically, composer, 54);
                                    ComposerKt.sourceInformationMarkerStart(composer, -1323940314, "CC(Layout)P(!1,2)79@3208L23,82@3359L411:Layout.kt#80mrfh");
                                    int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer, 0);
                                    CompositionLocalMap currentCompositionLocalMap = composer.getCurrentCompositionLocalMap();
                                    Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composer, modifierFillMaxWidth$default);
                                    Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
                                    ComposerKt.sourceInformationMarkerStart(composer, -692256719, "CC(ReusableComposeNode)P(1,2)376@14062L9:Composables.kt#9igjgp");
                                    if (!(composer.getApplier() instanceof Applier)) {
                                        ComposablesKt.invalidApplier();
                                    }
                                    composer.startReusableNode();
                                    if (composer.getInserting()) {
                                        composer.createNode(constructor);
                                    } else {
                                        composer.useNode();
                                    }
                                    Composer composer2 = Updater.constructor-impl(composer);
                                    Updater.set-impl(composer2, measurePolicyRowMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                    Updater.set-impl(composer2, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                    Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                    if (composer2.getInserting() || !Intrinsics.areEqual(composer2.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                                        composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                                        composer2.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                                    }
                                    Updater.set-impl(composer2, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                                    ComposerKt.sourceInformationMarkerStart(composer, -407840262, "C101@5126L9:Row.kt#2w3rfo");
                                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "生成修改 APK", "Create patched APK", "変更済み APK を作成"), RowScope.weight$default(RowScopeInstance.INSTANCE, Modifier.Companion, 1.0f, false, 2, (Object) null), 0L, 0L, (FontStyle) null, FontWeight.INSTANCE.getSemiBold(), (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getTitleMedium(), composer, ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE, 0, 65500);
                                    ManagerLayoutKt.ManagerBadge("0.9.8 (79)", false, null, composer, 0, 6);
                                    ComposerKt.sourceInformationMarkerEnd(composer);
                                    composer.endNode();
                                    ComposerKt.sourceInformationMarkerEnd(composer);
                                    ComposerKt.sourceInformationMarkerEnd(composer);
                                    ComposerKt.sourceInformationMarkerEnd(composer);
                                    TextKt.Text--4IGK_g(ManagerLanguageKt.tr(this.$language, "使用已安装目标中的原始 APK。重新嵌入时更新本模块，并保留其他已嵌入模块。", "Uses the installed target's original APK. Re-embedding updates this module and preserves other embedded modules.", "インストール済み対象の元 APK を使用します。再作成時は本モジュールを更新し、他の埋め込みモジュールを保持します。"), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getOnSurfaceVariant-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer, MaterialTheme.$stable).getBodySmall(), composer, 0, 0, 65530);
                                    composer.startReplaceGroup(197338131);
                                    boolean zChangedInstance2 = composer.changedInstance(this.$context) | composer.changed(this.$target);
                                    final Context context2 = this.$context;
                                    final EmbeddingTarget embeddingTarget2 = this.$target;
                                    final MutableState<Boolean> mutableState2 = this.$exportLaunchError$delegate;
                                    Object objRememberedValue2 = composer.rememberedValue();
                                    if (zChangedInstance2 || objRememberedValue2 == Composer.Companion.getEmpty()) {
                                        objRememberedValue2 = 
                                        /*  JADX ERROR: Method code generation error
                                            jadx.core.utils.exceptions.CodegenException: Error generate insn: 0x01c7: CONSTRUCTOR (r5v9 'objRememberedValue2' java.lang.Object) = 
                                              (r2v25 'context2' android.content.Context A[DONT_INLINE])
                                              (r3v18 'embeddingTarget2' com.yefeng.majmax.hookprobe.manager.EmbeddingTarget A[DONT_INLINE])
                                              (r4v7 'mutableState2' androidx.compose.runtime.MutableState<java.lang.Boolean> A[DONT_INLINE])
                                             A[MD:(android.content.Context, com.yefeng.majmax.hookprobe.manager.EmbeddingTarget, androidx.compose.runtime.MutableState):void (m)] (LINE:273) call: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$4$1$$ExternalSyntheticLambda0.<init>(android.content.Context, com.yefeng.majmax.hookprobe.manager.EmbeddingTarget, androidx.compose.runtime.MutableState):void type: CONSTRUCTOR in method: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$4.1.invoke(androidx.compose.foundation.layout.ColumnScope, androidx.compose.runtime.Composer, int):void, file: E:\xitongwenjianjitubiaoshipin\wendang\shipin\deepseek-harness\default-workspace\.recovery-tools\classes2.dex
                                            	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:310)
                                            	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:273)
                                            	at jadx.core.codegen.RegionGen.makeSimpleBlock(RegionGen.java:94)
                                            	at jadx.core.dex.nodes.IBlock.generate(IBlock.java:15)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                            	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:126)
                                            	at jadx.core.dex.regions.conditions.IfRegion.generate(IfRegion.java:90)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                            	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                            	at jadx.core.codegen.MethodGen.addRegionInsns(MethodGen.java:291)
                                            	at jadx.core.codegen.MethodGen.addInstructions(MethodGen.java:270)
                                            	at jadx.core.codegen.ClassGen.addMethodCode(ClassGen.java:420)
                                            	at jadx.core.codegen.ClassGen.addMethod(ClassGen.java:345)
                                            	at jadx.core.codegen.ClassGen.lambda$addInnerClsAndMethods$3(ClassGen.java:299)
                                            	at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(Unknown Source)
                                            	at java.base/java.util.ArrayList.forEach(Unknown Source)
                                            	at java.base/java.util.stream.SortedOps$RefSortingSink.end(Unknown Source)
                                            	at java.base/java.util.stream.Sink$ChainedReference.end(Unknown Source)
                                            Caused by: jadx.core.utils.exceptions.JadxRuntimeException: Expected class to be processed at this point, class: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$4$1$$ExternalSyntheticLambda0, state: NOT_LOADED
                                            	at jadx.core.dex.nodes.ClassNode.ensureProcessed(ClassNode.java:315)
                                            	at jadx.core.codegen.InsnGen.inlineAnonymousConstructor(InsnGen.java:807)
                                            	at jadx.core.codegen.InsnGen.makeConstructor(InsnGen.java:730)
                                            	at jadx.core.codegen.InsnGen.makeInsnBody(InsnGen.java:418)
                                            	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:303)
                                            	... 25 more
                                            */
                                        /*
                                            Method dump skipped, instruction units count: 1482
                                            To view this dump add '--comments-level debug' option
                                        */
                                        throw new UnsupportedOperationException("Method not decompiled: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$4.AnonymousClass1.invoke(androidx.compose.foundation.layout.ColumnScope, androidx.compose.runtime.Composer, int):void");
                                    }

                                    /* JADX INFO: Access modifiers changed from: private */
                                    public static final Unit invoke$lambda$2$lambda$1(Context context, EmbeddingTarget embeddingTarget, MutableState mutableState) {
                                        ModuleEmbeddingScreenKt.ModuleEmbeddingScreen$lambda$42(mutableState, false);
                                        ModuleEmbedding.build$default(ModuleEmbedding.INSTANCE, context, embeddingTarget, null, 4, null);
                                        return Unit.INSTANCE;
                                    }

                                    /* JADX INFO: Access modifiers changed from: private */
                                    public static final Unit invoke$lambda$4$lambda$3(Context context, EmbeddingTarget embeddingTarget, MutableState mutableState) {
                                        mutableState.setValue(null);
                                        ModuleEmbedding.INSTANCE.build(context, embeddingTarget, EmbeddingMode.UPDATE_MODULE);
                                        return Unit.INSTANCE;
                                    }
                                }

                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                    invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                    return Unit.INSTANCE;
                                }

                                public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                                    Intrinsics.checkNotNullParameter(columnScope, "$this$managerSection");
                                    if ((i & 17) != 16 || !composer.getSkipping()) {
                                        if (ComposerKt.isTraceInProgress()) {
                                            ComposerKt.traceEventStart(713696454, i, -1, "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreen.<anonymous>.<anonymous>.<anonymous> (ModuleEmbeddingScreen.kt:259)");
                                        }
                                        ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(667153413, true, new AnonymousClass1(managerLanguage, context, embeddingTarget, z, embeddingWork, mutableState7, mutableState2, mutableState, mutableState5, mutableState3, mutableState8, state, embeddingInstallState), composer, 54), composer, 3072, 7);
                                        if (ComposerKt.isTraceInProgress()) {
                                            ComposerKt.traceEventEnd();
                                            return;
                                        }
                                        return;
                                    }
                                    composer.skipToGroupEnd();
                                }
                            }));
                            if (embeddingInstallState != null && embeddingInstallState.getInstalled() && Intrinsics.areEqual(embeddingInstallState.getError(), "cleanup")) {
                                ManagerLayoutKt.managerSection(lazyListScope, "installed", ComposableLambdaKt.composableLambdaInstance(737417960, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$5

                                    /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$5$1, reason: invalid class name */
                                    /* JADX INFO: compiled from: ModuleEmbeddingScreen.kt */
                                    @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                                    static final class AnonymousClass1 implements Function3<ColumnScope, Composer, Integer, Unit> {
                                        final /* synthetic */ Context $context;
                                        final /* synthetic */ EmbeddingInstallState $currentInstallation;
                                        final /* synthetic */ ManagerLanguage $language;

                                        AnonymousClass1(EmbeddingInstallState embeddingInstallState, ManagerLanguage managerLanguage, Context context) {
                                            this.$currentInstallation = embeddingInstallState;
                                            this.$language = managerLanguage;
                                            this.$context = context;
                                        }

                                        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                            invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                            return Unit.INSTANCE;
                                        }

                                        public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                                            Intrinsics.checkNotNullParameter(columnScope, "$this$ManagerCard");
                                            if ((i & 17) == 16 && composer.getSkipping()) {
                                                composer.skipToGroupEnd();
                                                return;
                                            }
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventStart(-1295631577, i, -1, "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous> (ModuleEmbeddingScreen.kt:323)");
                                            }
                                            TextKt.Text--4IGK_g(Intrinsics.areEqual(this.$currentInstallation.getError(), "cleanup") ? ManagerLanguageKt.tr(this.$language, "安装成功，安装包清理待重试。", "Installed. APK cleanup needs a retry.", "インストール完了。APK 削除を再試行してください。") : ManagerLanguageKt.tr(this.$language, "安装成功，生成的安装包已自动清理。", "Installed. The generated APK was automatically removed.", "インストール完了。生成 APK は自動削除されました。"), (Modifier) null, MaterialTheme.INSTANCE.getColorScheme(composer, MaterialTheme.$stable).getPrimary-0d7_KjU(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer, 0, 0, 131066);
                                            if (Intrinsics.areEqual(this.$currentInstallation.getError(), "cleanup")) {
                                                composer.startReplaceGroup(197475521);
                                                boolean zChangedInstance = composer.changedInstance(this.$context);
                                                final Context context = this.$context;
                                                Object objRememberedValue = composer.rememberedValue();
                                                if (zChangedInstance || objRememberedValue == Composer.Companion.getEmpty()) {
                                                    objRememberedValue = 
                                                    /*  JADX ERROR: Method code generation error
                                                        jadx.core.utils.exceptions.CodegenException: Error generate insn: 0x00ba: CONSTRUCTOR (r3v7 'objRememberedValue' java.lang.Object) = (r2v11 'context' android.content.Context A[DONT_INLINE]) A[MD:(android.content.Context):void (m)] (LINE:328) call: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$5$1$$ExternalSyntheticLambda0.<init>(android.content.Context):void type: CONSTRUCTOR in method: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$5.1.invoke(androidx.compose.foundation.layout.ColumnScope, androidx.compose.runtime.Composer, int):void, file: E:\xitongwenjianjitubiaoshipin\wendang\shipin\deepseek-harness\default-workspace\.recovery-tools\classes2.dex
                                                        	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:310)
                                                        	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:273)
                                                        	at jadx.core.codegen.RegionGen.makeSimpleBlock(RegionGen.java:94)
                                                        	at jadx.core.dex.nodes.IBlock.generate(IBlock.java:15)
                                                        	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                                        	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                                        	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                                        	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                                        	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:126)
                                                        	at jadx.core.dex.regions.conditions.IfRegion.generate(IfRegion.java:90)
                                                        	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                                        	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                                        	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                                        	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                                        	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:126)
                                                        	at jadx.core.dex.regions.conditions.IfRegion.generate(IfRegion.java:90)
                                                        	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                                        	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                                        	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                                        	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                                        	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                                        	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                                        	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                                        	at jadx.core.codegen.MethodGen.addRegionInsns(MethodGen.java:291)
                                                        	at jadx.core.codegen.MethodGen.addInstructions(MethodGen.java:270)
                                                        	at jadx.core.codegen.ClassGen.addMethodCode(ClassGen.java:420)
                                                        	at jadx.core.codegen.ClassGen.addMethod(ClassGen.java:345)
                                                        	at jadx.core.codegen.ClassGen.lambda$addInnerClsAndMethods$3(ClassGen.java:299)
                                                        	at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(Unknown Source)
                                                        	at java.base/java.util.ArrayList.forEach(Unknown Source)
                                                        	at java.base/java.util.stream.SortedOps$RefSortingSink.end(Unknown Source)
                                                        	at java.base/java.util.stream.Sink$ChainedReference.end(Unknown Source)
                                                        Caused by: jadx.core.utils.exceptions.JadxRuntimeException: Expected class to be processed at this point, class: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$5$1$$ExternalSyntheticLambda0, state: NOT_LOADED
                                                        	at jadx.core.dex.nodes.ClassNode.ensureProcessed(ClassNode.java:315)
                                                        	at jadx.core.codegen.InsnGen.inlineAnonymousConstructor(InsnGen.java:807)
                                                        	at jadx.core.codegen.InsnGen.makeConstructor(InsnGen.java:730)
                                                        	at jadx.core.codegen.InsnGen.makeInsnBody(InsnGen.java:418)
                                                        	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:303)
                                                        	... 31 more
                                                        */
                                                    /*
                                                        Method dump skipped, instruction units count: 244
                                                        To view this dump add '--comments-level debug' option
                                                    */
                                                    throw new UnsupportedOperationException("Method not decompiled: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$5.AnonymousClass1.invoke(androidx.compose.foundation.layout.ColumnScope, androidx.compose.runtime.Composer, int):void");
                                                }

                                                /* JADX INFO: Access modifiers changed from: private */
                                                public static final Unit invoke$lambda$1$lambda$0(Context context) {
                                                    EmbeddingInstaller.INSTANCE.restore(context);
                                                    return Unit.INSTANCE;
                                                }
                                            }

                                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                                invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                                return Unit.INSTANCE;
                                            }

                                            public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                                                Intrinsics.checkNotNullParameter(columnScope, "$this$managerSection");
                                                if ((i & 17) != 16 || !composer.getSkipping()) {
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventStart(737417960, i, -1, "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreen.<anonymous>.<anonymous>.<anonymous> (ModuleEmbeddingScreen.kt:322)");
                                                    }
                                                    ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(-1295631577, true, new AnonymousClass1(embeddingInstallState, managerLanguage, context), composer, 54), composer, 3072, 7);
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventEnd();
                                                        return;
                                                    }
                                                    return;
                                                }
                                                composer.skipToGroupEnd();
                                            }
                                        }));
                                    }
                                    if (embeddedArtifact != null) {
                                        z2 = true;
                                        lazyListScope2 = lazyListScope;
                                        ManagerLayoutKt.managerSection(lazyListScope2, "artifact", ComposableLambdaKt.composableLambdaInstance(-1191287393, true, new Function3<ColumnScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6

                                            /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1, reason: invalid class name */
                                            /* JADX INFO: compiled from: ModuleEmbeddingScreen.kt */
                                            @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                                            static final class AnonymousClass1 implements Function3<ColumnScope, Composer, Integer, Unit> {
                                                final /* synthetic */ EmbeddedArtifact $artifact;
                                                final /* synthetic */ Context $context;
                                                final /* synthetic */ EmbeddingInstallState $currentInstallation;
                                                final /* synthetic */ ManagedActivityResultLauncher<String, Uri> $export;
                                                final /* synthetic */ MutableState<Boolean> $exportLaunchError$delegate;
                                                final /* synthetic */ MutableState<Boolean> $exportPending$delegate;
                                                final /* synthetic */ MutableState<String> $installLaunchError$delegate;
                                                final /* synthetic */ State<EmbeddingInstallState> $installation$delegate;
                                                final /* synthetic */ ManagerLanguage $language;
                                                final /* synthetic */ boolean $locked;
                                                final /* synthetic */ MutableState<String> $pendingFile$delegate;
                                                final /* synthetic */ ManagedActivityResultLauncher<Intent, ActivityResult> $permission;
                                                final /* synthetic */ MutableState<String> $requestedInstallFile$delegate;
                                                final /* synthetic */ CoroutineScope $scope;
                                                final /* synthetic */ EmbeddingTarget $target;
                                                final /* synthetic */ State<EmbeddingWork> $work$delegate;

                                                AnonymousClass1(ManagerLanguage managerLanguage, EmbeddedArtifact embeddedArtifact, Context context, EmbeddingInstallState embeddingInstallState, MutableState<String> mutableState, ManagedActivityResultLauncher<Intent, ActivityResult> managedActivityResultLauncher, MutableState<String> mutableState2, State<EmbeddingWork> state, State<EmbeddingInstallState> state2, MutableState<Boolean> mutableState3, MutableState<String> mutableState4, CoroutineScope coroutineScope, ManagedActivityResultLauncher<String, Uri> managedActivityResultLauncher2, EmbeddingTarget embeddingTarget, boolean z, MutableState<Boolean> mutableState5) {
                                                    this.$language = managerLanguage;
                                                    this.$artifact = embeddedArtifact;
                                                    this.$context = context;
                                                    this.$currentInstallation = embeddingInstallState;
                                                    this.$requestedInstallFile$delegate = mutableState;
                                                    this.$permission = managedActivityResultLauncher;
                                                    this.$installLaunchError$delegate = mutableState2;
                                                    this.$work$delegate = state;
                                                    this.$installation$delegate = state2;
                                                    this.$exportPending$delegate = mutableState3;
                                                    this.$pendingFile$delegate = mutableState4;
                                                    this.$scope = coroutineScope;
                                                    this.$export = managedActivityResultLauncher2;
                                                    this.$target = embeddingTarget;
                                                    this.$locked = z;
                                                    this.$exportLaunchError$delegate = mutableState5;
                                                }

                                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                                    invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                                    return Unit.INSTANCE;
                                                }

                                                /*  JADX ERROR: JadxRuntimeException in pass: ConstructorVisitor
                                                    jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r1v20 ??, still in use, count: 1, list:
                                                      (r1v20 ?? I:java.lang.Object) from 0x0152: INVOKE (r14v7 ?? I:androidx.compose.runtime.Composer), (r1v20 ?? I:java.lang.Object) INTERFACE call: androidx.compose.runtime.Composer.updateRememberedValue(java.lang.Object):void (LINE:517)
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
                                                    jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r1v20 ??, still in use, count: 1, list:
                                                      (r1v20 ?? I:java.lang.Object) from 0x0152: INVOKE (r14v7 ?? I:androidx.compose.runtime.Composer), (r1v20 ?? I:java.lang.Object) INTERFACE call: androidx.compose.runtime.Composer.updateRememberedValue(java.lang.Object):void (LINE:517)
                                                    	at jadx.core.utils.InsnRemover.removeSsaVar(InsnRemover.java:164)
                                                    	at jadx.core.utils.InsnRemover.unbindResult(InsnRemover.java:129)
                                                    	at jadx.core.utils.InsnRemover.lambda$unbindInsns$1(InsnRemover.java:101)
                                                    	at java.base/java.util.ArrayList.forEach(Unknown Source)
                                                    	at jadx.core.utils.InsnRemover.unbindInsns(InsnRemover.java:100)
                                                    	at jadx.core.utils.InsnRemover.perform(InsnRemover.java:75)
                                                    	at jadx.core.dex.visitors.ConstructorVisitor.replaceInvoke(ConstructorVisitor.java:59)
                                                    */
                                                /*  JADX ERROR: Method generation error
                                                    jadx.core.utils.exceptions.JadxRuntimeException: Code variable not set in r27v0 ??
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
                                                public static final Unit invoke$lambda$1$lambda$0(Context context, EmbeddingInstallState embeddingInstallState, EmbeddedArtifact embeddedArtifact, ManagedActivityResultLauncher managedActivityResultLauncher, MutableState mutableState, MutableState mutableState2) {
                                                    mutableState.setValue(null);
                                                    if (context.getPackageManager().canRequestPackageInstalls()) {
                                                        if (embeddingInstallState == null || !embeddingInstallState.getWaiting()) {
                                                            EmbeddingInstaller.INSTANCE.install(context, embeddedArtifact);
                                                        } else {
                                                            EmbeddingInstaller.INSTANCE.retry(context, embeddedArtifact);
                                                        }
                                                    } else {
                                                        mutableState2.setValue(embeddedArtifact.getFile().getName());
                                                        try {
                                                            managedActivityResultLauncher.launch(new Intent("android.settings.MANAGE_UNKNOWN_APP_SOURCES", Uri.parse("package:" + context.getPackageName())));
                                                        } catch (Exception unused) {
                                                            mutableState2.setValue(null);
                                                            mutableState.setValue("install_permission");
                                                        }
                                                    }
                                                    return Unit.INSTANCE;
                                                }

                                                /* JADX INFO: Access modifiers changed from: private */
                                                public static final Unit invoke$lambda$3$lambda$2(Context context) {
                                                    EmbeddingInstaller.INSTANCE.cancel(context);
                                                    return Unit.INSTANCE;
                                                }

                                                /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6, reason: invalid class name */
                                                /* JADX INFO: compiled from: ModuleEmbeddingScreen.kt */
                                                @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                                                static final class AnonymousClass6 implements Function3<ColumnScope, Composer, Integer, Unit> {
                                                    final /* synthetic */ EmbeddedArtifact $artifact;
                                                    final /* synthetic */ ManagedActivityResultLauncher<String, Uri> $export;
                                                    final /* synthetic */ MutableState<Boolean> $exportLaunchError$delegate;
                                                    final /* synthetic */ MutableState<Boolean> $exportPending$delegate;
                                                    final /* synthetic */ ManagerLanguage $language;
                                                    final /* synthetic */ boolean $locked;
                                                    final /* synthetic */ MutableState<String> $pendingFile$delegate;
                                                    final /* synthetic */ CoroutineScope $scope;
                                                    final /* synthetic */ EmbeddingTarget $target;

                                                    AnonymousClass6(MutableState<String> mutableState, EmbeddedArtifact embeddedArtifact, MutableState<Boolean> mutableState2, CoroutineScope coroutineScope, ManagedActivityResultLauncher<String, Uri> managedActivityResultLauncher, EmbeddingTarget embeddingTarget, boolean z, MutableState<Boolean> mutableState3, ManagerLanguage managerLanguage) {
                                                        this.$pendingFile$delegate = mutableState;
                                                        this.$artifact = embeddedArtifact;
                                                        this.$exportPending$delegate = mutableState2;
                                                        this.$scope = coroutineScope;
                                                        this.$export = managedActivityResultLauncher;
                                                        this.$target = embeddingTarget;
                                                        this.$locked = z;
                                                        this.$exportLaunchError$delegate = mutableState3;
                                                        this.$language = managerLanguage;
                                                    }

                                                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                                        invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                                        return Unit.INSTANCE;
                                                    }

                                                    public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                                                        Intrinsics.checkNotNullParameter(columnScope, "$this$ManagerDisclosure");
                                                        if ((i & 17) != 16 || !composer.getSkipping()) {
                                                            if (ComposerKt.isTraceInProgress()) {
                                                                ComposerKt.traceEventStart(281216449, i, -1, "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (ModuleEmbeddingScreen.kt:378)");
                                                            }
                                                            final EmbeddedArtifact embeddedArtifact = this.$artifact;
                                                            SelectionContainerKt.SelectionContainer((Modifier) null, ComposableLambdaKt.rememberComposableLambda(-1170027228, true, new Function2<Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt.ModuleEmbeddingScreen.6.1.6.1.6.1
                                                                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                                                    invoke((Composer) obj, ((Number) obj2).intValue());
                                                                    return Unit.INSTANCE;
                                                                }

                                                                public final void invoke(Composer composer2, int i2) {
                                                                    if ((i2 & 3) == 2 && composer2.getSkipping()) {
                                                                        composer2.skipToGroupEnd();
                                                                        return;
                                                                    }
                                                                    if (ComposerKt.isTraceInProgress()) {
                                                                        ComposerKt.traceEventStart(-1170027228, i2, -1, "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (ModuleEmbeddingScreen.kt:378)");
                                                                    }
                                                                    String absolutePath = embeddedArtifact.getFile().getAbsolutePath();
                                                                    Intrinsics.checkNotNullExpressionValue(absolutePath, "getAbsolutePath(...)");
                                                                    TextKt.Text--4IGK_g(absolutePath, (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography(composer2, MaterialTheme.$stable).getBodySmall(), composer2, 0, 0, 65534);
                                                                    if (ComposerKt.isTraceInProgress()) {
                                                                        ComposerKt.traceEventEnd();
                                                                    }
                                                                }
                                                            }, composer, 54), composer, 48, 1);
                                                            composer.startReplaceGroup(-579702445);
                                                            boolean zChanged = composer.changed(this.$pendingFile$delegate) | composer.changedInstance(this.$artifact) | composer.changed(this.$exportPending$delegate) | composer.changedInstance(this.$scope) | composer.changedInstance(this.$export) | composer.changed(this.$target);
                                                            final EmbeddedArtifact embeddedArtifact2 = this.$artifact;
                                                            final CoroutineScope coroutineScope = this.$scope;
                                                            final MutableState<Boolean> mutableState = this.$exportLaunchError$delegate;
                                                            final MutableState<String> mutableState2 = this.$pendingFile$delegate;
                                                            final MutableState<Boolean> mutableState3 = this.$exportPending$delegate;
                                                            final ManagedActivityResultLauncher<String, Uri> managedActivityResultLauncher = this.$export;
                                                            final EmbeddingTarget embeddingTarget = this.$target;
                                                            Object objRememberedValue = composer.rememberedValue();
                                                            if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                                                                objRememberedValue = 
                                                                /*  JADX ERROR: Method code generation error
                                                                    jadx.core.utils.exceptions.CodegenException: Error generate insn: 0x008d: CONSTRUCTOR (r13v15 'objRememberedValue' java.lang.Object) = 
                                                                      (r3v0 'embeddedArtifact2' com.yefeng.majmax.hookprobe.manager.EmbeddedArtifact A[DONT_INLINE])
                                                                      (r4v0 'coroutineScope' kotlinx.coroutines.CoroutineScope A[DONT_INLINE])
                                                                      (r5v0 'mutableState' androidx.compose.runtime.MutableState<java.lang.Boolean> A[DONT_INLINE])
                                                                      (r6v0 'mutableState2' androidx.compose.runtime.MutableState<java.lang.String> A[DONT_INLINE])
                                                                      (r7v0 'mutableState3' androidx.compose.runtime.MutableState<java.lang.Boolean> A[DONT_INLINE])
                                                                      (r8v0 'managedActivityResultLauncher' androidx.activity.compose.ManagedActivityResultLauncher<java.lang.String, android.net.Uri> A[DONT_INLINE])
                                                                      (r9v0 'embeddingTarget' com.yefeng.majmax.hookprobe.manager.EmbeddingTarget A[DONT_INLINE])
                                                                     A[MD:(com.yefeng.majmax.hookprobe.manager.EmbeddedArtifact, kotlinx.coroutines.CoroutineScope, androidx.compose.runtime.MutableState, androidx.compose.runtime.MutableState, androidx.compose.runtime.MutableState, androidx.activity.compose.ManagedActivityResultLauncher, com.yefeng.majmax.hookprobe.manager.EmbeddingTarget):void (m)] (LINE:381) call: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6$$ExternalSyntheticLambda0.<init>(com.yefeng.majmax.hookprobe.manager.EmbeddedArtifact, kotlinx.coroutines.CoroutineScope, androidx.compose.runtime.MutableState, androidx.compose.runtime.MutableState, androidx.compose.runtime.MutableState, androidx.activity.compose.ManagedActivityResultLauncher, com.yefeng.majmax.hookprobe.manager.EmbeddingTarget):void type: CONSTRUCTOR in method: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt.ModuleEmbeddingScreen.6.1.6.1.6.invoke(androidx.compose.foundation.layout.ColumnScope, androidx.compose.runtime.Composer, int):void, file: E:\xitongwenjianjitubiaoshipin\wendang\shipin\deepseek-harness\default-workspace\.recovery-tools\classes2.dex
                                                                    	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:310)
                                                                    	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:273)
                                                                    	at jadx.core.codegen.RegionGen.makeSimpleBlock(RegionGen.java:94)
                                                                    	at jadx.core.dex.nodes.IBlock.generate(IBlock.java:15)
                                                                    	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                                                    	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                                                    	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                                                    	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                                                    	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:126)
                                                                    	at jadx.core.dex.regions.conditions.IfRegion.generate(IfRegion.java:90)
                                                                    	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                                                    	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                                                    	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                                                    	at jadx.core.codegen.RegionGen.makeRegionIndent(RegionGen.java:83)
                                                                    	at jadx.core.codegen.RegionGen.makeIf(RegionGen.java:126)
                                                                    	at jadx.core.dex.regions.conditions.IfRegion.generate(IfRegion.java:90)
                                                                    	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                                                    	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                                                    	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                                                    	at jadx.core.dex.regions.Region.generate(Region.java:35)
                                                                    	at jadx.core.codegen.RegionGen.makeRegion(RegionGen.java:66)
                                                                    	at jadx.core.codegen.MethodGen.addRegionInsns(MethodGen.java:291)
                                                                    	at jadx.core.codegen.MethodGen.addInstructions(MethodGen.java:270)
                                                                    	at jadx.core.codegen.ClassGen.addMethodCode(ClassGen.java:420)
                                                                    	at jadx.core.codegen.ClassGen.addMethod(ClassGen.java:345)
                                                                    	at jadx.core.codegen.ClassGen.lambda$addInnerClsAndMethods$3(ClassGen.java:299)
                                                                    	at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(Unknown Source)
                                                                    	at java.base/java.util.ArrayList.forEach(Unknown Source)
                                                                    	at java.base/java.util.stream.SortedOps$RefSortingSink.end(Unknown Source)
                                                                    	at java.base/java.util.stream.Sink$ChainedReference.end(Unknown Source)
                                                                    Caused by: jadx.core.utils.exceptions.JadxRuntimeException: Expected class to be processed at this point, class: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6$$ExternalSyntheticLambda0, state: NOT_LOADED
                                                                    	at jadx.core.dex.nodes.ClassNode.ensureProcessed(ClassNode.java:315)
                                                                    	at jadx.core.codegen.InsnGen.inlineAnonymousConstructor(InsnGen.java:807)
                                                                    	at jadx.core.codegen.InsnGen.makeConstructor(InsnGen.java:730)
                                                                    	at jadx.core.codegen.InsnGen.makeInsnBody(InsnGen.java:418)
                                                                    	at jadx.core.codegen.InsnGen.makeInsn(InsnGen.java:303)
                                                                    	... 29 more
                                                                    */
                                                                /*
                                                                    Method dump skipped, instruction units count: 206
                                                                    To view this dump add '--comments-level debug' option
                                                                */
                                                                throw new UnsupportedOperationException("Method not decompiled: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6.AnonymousClass1.AnonymousClass6.invoke(androidx.compose.foundation.layout.ColumnScope, androidx.compose.runtime.Composer, int):void");
                                                            }

                                                            /* JADX INFO: Access modifiers changed from: private */
                                                            public static final Unit invoke$lambda$1$lambda$0(EmbeddedArtifact embeddedArtifact, CoroutineScope coroutineScope, MutableState mutableState, MutableState mutableState2, MutableState mutableState3, ManagedActivityResultLauncher managedActivityResultLauncher, EmbeddingTarget embeddingTarget) {
                                                                ModuleEmbeddingScreenKt.ModuleEmbeddingScreen$lambda$42(mutableState, false);
                                                                mutableState2.setValue(embeddedArtifact.getFile().getName());
                                                                ModuleEmbeddingScreenKt.ModuleEmbeddingScreen$lambda$35(mutableState3, true);
                                                                BuildersKt.launch$default(coroutineScope, (CoroutineContext) null, (CoroutineStart) null, new ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$6$1$6$2$1$1(managedActivityResultLauncher, embeddingTarget, embeddedArtifact, mutableState3, mutableState2, mutableState, null), 3, (Object) null);
                                                                return Unit.INSTANCE;
                                                            }
                                                        }
                                                    }

                                                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                                        invoke((ColumnScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                                        return Unit.INSTANCE;
                                                    }

                                                    public final void invoke(ColumnScope columnScope, Composer composer, int i) {
                                                        Intrinsics.checkNotNullParameter(columnScope, "$this$managerSection");
                                                        if ((i & 17) != 16 || !composer.getSkipping()) {
                                                            if (ComposerKt.isTraceInProgress()) {
                                                                ComposerKt.traceEventStart(-1191287393, i, -1, "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreen.<anonymous>.<anonymous>.<anonymous> (ModuleEmbeddingScreen.kt:335)");
                                                            }
                                                            ManagerLayoutKt.ManagerCard(null, null, null, ComposableLambdaKt.rememberComposableLambda(-741772770, true, new AnonymousClass1(managerLanguage, embeddedArtifact, context, embeddingInstallState, mutableState9, managedActivityResultLauncher, mutableState8, state, state2, mutableState5, mutableState10, coroutineScope, managedActivityResultLauncher2, embeddingTarget, z, mutableState7), composer, 54), composer, 3072, 7);
                                                            if (ComposerKt.isTraceInProgress()) {
                                                                ComposerKt.traceEventEnd();
                                                                return;
                                                            }
                                                            return;
                                                        }
                                                        composer.skipToGroupEnd();
                                                    }
                                                }));
                                            } else {
                                                z2 = true;
                                                lazyListScope2 = lazyListScope;
                                            }
                                            ManagerLayoutKt.managerSection(lazyListScope2, "footer", ComposableLambdaKt.composableLambdaInstance(-1372146361, z2, new ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$6$1$7(managerLanguage, mutableState11)));
                                            return Unit.INSTANCE;
                                        }

                                        /* JADX INFO: Access modifiers changed from: private */
                                        public static final Unit ModuleEmbeddingScreen$lambda$76$lambda$75(MutableState mutableState) {
                                            ModuleEmbeddingScreen$lambda$31(mutableState, false);
                                            return Unit.INSTANCE;
                                        }

                                        /* JADX INFO: renamed from: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$8, reason: invalid class name */
                                        /* JADX INFO: compiled from: ModuleEmbeddingScreen.kt */
                                        @Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
                                        static final class AnonymousClass8 implements Function2<Composer, Integer, Unit> {
                                            final /* synthetic */ ManagerLanguage $language;
                                            final /* synthetic */ MutableState<Boolean> $licenseOpen$delegate;

                                            AnonymousClass8(MutableState<Boolean> mutableState, ManagerLanguage managerLanguage) {
                                                this.$licenseOpen$delegate = mutableState;
                                                this.$language = managerLanguage;
                                            }

                                            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                                                invoke((Composer) obj, ((Number) obj2).intValue());
                                                return Unit.INSTANCE;
                                            }

                                            /* JADX INFO: Access modifiers changed from: private */
                                            public static final Unit invoke$lambda$1$lambda$0(MutableState mutableState) {
                                                ModuleEmbeddingScreenKt.ModuleEmbeddingScreen$lambda$31(mutableState, false);
                                                return Unit.INSTANCE;
                                            }

                                            public final void invoke(Composer composer, int i) {
                                                if ((i & 3) == 2 && composer.getSkipping()) {
                                                    composer.skipToGroupEnd();
                                                    return;
                                                }
                                                if (ComposerKt.isTraceInProgress()) {
                                                    ComposerKt.traceEventStart(-1053857260, i, -1, "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreen.<anonymous> (ModuleEmbeddingScreen.kt:426)");
                                                }
                                                composer.startReplaceGroup(-41600280);
                                                boolean zChanged = composer.changed(this.$licenseOpen$delegate);
                                                final MutableState<Boolean> mutableState = this.$licenseOpen$delegate;
                                                Object objRememberedValue = composer.rememberedValue();
                                                if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                                                    objRememberedValue = new Function0() { // from class: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$ModuleEmbeddingScreen$8$$ExternalSyntheticLambda0
                                                        public final Object invoke() {
                                                            return ModuleEmbeddingScreenKt.AnonymousClass8.invoke$lambda$1$lambda$0(mutableState);
                                                        }
                                                    };
                                                    composer.updateRememberedValue(objRememberedValue);
                                                }
                                                composer.endReplaceGroup();
                                                final ManagerLanguage managerLanguage = this.$language;
                                                ButtonKt.TextButton((Function0) objRememberedValue, (Modifier) null, false, (Shape) null, (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, (PaddingValues) null, (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(-1725970799, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt.ModuleEmbeddingScreen.8.2
                                                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                                        invoke((RowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                                        return Unit.INSTANCE;
                                                    }

                                                    public final void invoke(RowScope rowScope, Composer composer2, int i2) {
                                                        Intrinsics.checkNotNullParameter(rowScope, "$this$TextButton");
                                                        if ((i2 & 17) == 16 && composer2.getSkipping()) {
                                                            composer2.skipToGroupEnd();
                                                            return;
                                                        }
                                                        if (ComposerKt.isTraceInProgress()) {
                                                            ComposerKt.traceEventStart(-1725970799, i2, -1, "com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreen.<anonymous>.<anonymous> (ModuleEmbeddingScreen.kt:426)");
                                                        }
                                                        TextKt.Text--4IGK_g(ManagerLanguageKt.tr(managerLanguage, "关闭", "Close", "閉じる"), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, composer2, 0, 0, 131070);
                                                        if (ComposerKt.isTraceInProgress()) {
                                                            ComposerKt.traceEventEnd();
                                                        }
                                                    }
                                                }, composer, 54), composer, 805306368, 510);
                                                if (ComposerKt.isTraceInProgress()) {
                                                    ComposerKt.traceEventEnd();
                                                }
                                            }
                                        }

                                        public static final String embeddingNoticeText(String str, ManagerLanguage managerLanguage) {
                                            Intrinsics.checkNotNullParameter(str, "raw");
                                            Intrinsics.checkNotNullParameter(managerLanguage, "language");
                                            if (Intrinsics.areEqual(str, "安装成功，生成的安装包已自动清理。")) {
                                                return ManagerLanguageKt.tr(managerLanguage, "安装成功，生成的安装包已自动清理。", "Installed. The generated APK was automatically removed.", "インストール完了。生成 APK は自動削除されました。");
                                            }
                                            return Intrinsics.areEqual(str, "APK 已导出到所选位置。") ? ManagerLanguageKt.tr(managerLanguage, "APK 已导出到所选位置。", "APK exported to the selected location.", "選択した場所に APK を書き出しました。") : str;
                                        }

                                        /* JADX INFO: Access modifiers changed from: private */
                                        public static final String title(EmbeddingTarget embeddingTarget, ManagerLanguage managerLanguage) {
                                            return (managerLanguage == ManagerLanguage.TRADITIONAL && Intrinsics.areEqual(embeddingTarget.getPackageName(), GameClients.CHINA)) ? "雀魂（國服）" : ManagerLanguageKt.tr(managerLanguage, embeddingTarget.getZh(), embeddingTarget.getEn(), embeddingTarget.getJa());
                                        }

                                        /* JADX INFO: Access modifiers changed from: private */
                                        public static final void EmbeddingStepIndicator(final EmbeddingPhase embeddingPhase, final ManagerLanguage managerLanguage, Composer composer, final int i) {
                                            int i2;
                                            final int i3;
                                            Composer composerStartRestartGroup = composer.startRestartGroup(-1875963139);
                                            if ((i & 6) == 0) {
                                                i2 = (composerStartRestartGroup.changed(embeddingPhase) ? 4 : 2) | i;
                                            } else {
                                                i2 = i;
                                            }
                                            if ((i & 48) == 0) {
                                                i2 |= composerStartRestartGroup.changed(managerLanguage) ? 32 : 16;
                                            }
                                            if ((i2 & 19) != 18 || !composerStartRestartGroup.getSkipping()) {
                                                if (ComposerKt.isTraceInProgress()) {
                                                    ComposerKt.traceEventStart(-1875963139, i2, -1, "com.yefeng.majmax.hookprobe.manager.EmbeddingStepIndicator (ModuleEmbeddingScreen.kt:446)");
                                                }
                                                switch (WhenMappings.$EnumSwitchMapping$0[embeddingPhase.ordinal()]) {
                                                    case 1:
                                                    case 2:
                                                        i3 = 0;
                                                        break;
                                                    case 3:
                                                    case 4:
                                                        i3 = 1;
                                                        break;
                                                    case 5:
                                                    case 6:
                                                        i3 = 3;
                                                        break;
                                                    default:
                                                        i3 = 2;
                                                        break;
                                                }
                                                final List listListOf = CollectionsKt.listOf(new String[]{ManagerLanguageKt.tr(managerLanguage, "检查", "Check", "確認"), ManagerLanguageKt.tr(managerLanguage, "提取", "Extract", "展開"), ManagerLanguageKt.tr(managerLanguage, "签名", "Sign", "署名"), ManagerLanguageKt.tr(managerLanguage, "校验", "Verify", "検証")});
                                                float f = 8;
                                                FlowLayoutKt.FlowRow((Modifier) null, Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(f)), Arrangement.INSTANCE.spacedBy-0680j_4(Dp.m2987constructorimpl(f)), 0, 0, (FlowRowOverflow) null, ComposableLambdaKt.rememberComposableLambda(-1363971080, true, new Function3<FlowRowScope, Composer, Integer, Unit>() { // from class: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt.EmbeddingStepIndicator.1
                                                    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                                                        invoke((FlowRowScope) obj, (Composer) obj2, ((Number) obj3).intValue());
                                                        return Unit.INSTANCE;
                                                    }

                                                    public final void invoke(FlowRowScope flowRowScope, Composer composer2, int i4) {
                                                        Intrinsics.checkNotNullParameter(flowRowScope, "$this$FlowRow");
                                                        if ((i4 & 17) != 16 || !composer2.getSkipping()) {
                                                            if (ComposerKt.isTraceInProgress()) {
                                                                ComposerKt.traceEventStart(-1363971080, i4, -1, "com.yefeng.majmax.hookprobe.manager.EmbeddingStepIndicator.<anonymous> (ModuleEmbeddingScreen.kt:457)");
                                                            }
                                                            List<String> list = listListOf;
                                                            int i5 = i3;
                                                            int i6 = 0;
                                                            for (Object obj : list) {
                                                                int i7 = i6 + 1;
                                                                if (i6 < 0) {
                                                                    CollectionsKt.throwIndexOverflow();
                                                                }
                                                                ManagerLayoutKt.ManagerBadge((i6 < i5 ? "✓" : String.valueOf(i7)) + " " + ((String) obj), false, i6 <= i5 ? BadgeTone.Success : BadgeTone.Neutral, composer2, 0, 2);
                                                                i6 = i7;
                                                            }
                                                            if (ComposerKt.isTraceInProgress()) {
                                                                ComposerKt.traceEventEnd();
                                                                return;
                                                            }
                                                            return;
                                                        }
                                                        composer2.skipToGroupEnd();
                                                    }
                                                }, composerStartRestartGroup, 54), composerStartRestartGroup, 1573296, 57);
                                                if (ComposerKt.isTraceInProgress()) {
                                                    ComposerKt.traceEventEnd();
                                                }
                                            } else {
                                                composerStartRestartGroup.skipToGroupEnd();
                                            }
                                            ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
                                            if (scopeUpdateScopeEndRestartGroup != null) {
                                                scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.yefeng.majmax.hookprobe.manager.ModuleEmbeddingScreenKt$$ExternalSyntheticLambda5
                                                    public final Object invoke(Object obj, Object obj2) {
                                                        return ModuleEmbeddingScreenKt.EmbeddingStepIndicator$lambda$78(embeddingPhase, managerLanguage, i, (Composer) obj, ((Integer) obj2).intValue());
                                                    }
                                                });
                                            }
                                        }

                                        /* JADX INFO: Access modifiers changed from: private */
                                        public static final String describe(EmbeddedStatus embeddedStatus, ManagerLanguage managerLanguage) {
                                            switch (WhenMappings.$EnumSwitchMapping$1[embeddedStatus.ordinal()]) {
                                                case 1:
                                                    return ManagerLanguageKt.tr(managerLanguage, "未安装目标应用，请先安装后刷新。", "Target app not installed. Install it, then refresh.", "対象アプリがありません。インストール後に更新してください。");
                                                case 2:
                                                    return ManagerLanguageKt.tr(managerLanguage, "未嵌入模块", "No embedded modules", "埋め込みモジュールなし");
                                                case 3:
                                                    return ManagerLanguageKt.tr(managerLanguage, "已有 LSPatch 框架，未嵌入模块", "LSPatch present; no embedded modules", "LSPatch あり、埋め込みモジュールなし");
                                                case 4:
                                                    return ManagerLanguageKt.tr(managerLanguage, "已嵌入其他模块，尚未嵌入雀魂 Max Hook", "Other modules embedded; Majsoul Max Hook is absent", "他のモジュールあり、雀魂 Max Hook は未埋め込み");
                                                case 5:
                                                    return ManagerLanguageKt.tr(managerLanguage, "已嵌入雀魂 Max Hook", "Majsoul Max Hook is embedded", "雀魂 Max Hook 埋め込み済み");
                                                case 6:
                                                    return ManagerLanguageKt.tr(managerLanguage, "无法确认，请刷新或检查目标 APK。", "Unable to inspect. Refresh or check the target APK.", "確認できません。更新するか対象 APK を確認してください。");
                                                default:
                                                    throw new NoWhenBranchMatchedException();
                                            }
                                        }

                                        /* JADX INFO: Access modifiers changed from: private */
                                        public static final String describe(EmbeddingPhase embeddingPhase, ManagerLanguage managerLanguage) {
                                            switch (WhenMappings.$EnumSwitchMapping$0[embeddingPhase.ordinal()]) {
                                                case 1:
                                                    return ManagerLanguageKt.tr(managerLanguage, "正在检查工具、目标与可用空间…", "Checking patcher, target and free space…", "ツール、対象、空き容量を確認中…");
                                                case 2:
                                                    return "";
                                                case 3:
                                                    return ManagerLanguageKt.tr(managerLanguage, "正在准备原始 APK 与模块…", "Preparing the original APK and modules…", "元 APK とモジュールを準備中…");
                                                case 4:
                                                    return ManagerLanguageKt.tr(managerLanguage, "正在读取 APK…", "Reading APK…", "APK を読み込み中…");
                                                case 5:
                                                    return ManagerLanguageKt.tr(managerLanguage, "正在校验生成的 APK…", "Verifying patched APK…", "作成した APK を検証中…");
                                                case 6:
                                                    return ManagerLanguageKt.tr(managerLanguage, "已完成", "Complete", "完了");
                                                case 7:
                                                    return ManagerLanguageKt.tr(managerLanguage, "正在准备 APK 签名…", "Preparing APK signing…", "APK 署名を準備中…");
                                                case 8:
                                                    return ManagerLanguageKt.tr(managerLanguage, "正在修改应用配置…", "Updating app configuration…", "アプリ設定を変更中…");
                                                case 9:
                                                    return ManagerLanguageKt.tr(managerLanguage, "正在注入 LSPatch…", "Injecting LSPatch…", "LSPatch を組み込み中…");
                                                case 10:
                                                    return ManagerLanguageKt.tr(managerLanguage, "正在嵌入模块…", "Embedding modules…", "モジュールを埋め込み中…");
                                                case 11:
                                                    return ManagerLanguageKt.tr(managerLanguage, "正在替换内嵌模块，保留现有配置…", "Replacing the embedded module and preserving existing configuration…", "設定を保持して埋め込みモジュールを置換中…");
                                                case 12:
                                                    return ManagerLanguageKt.tr(managerLanguage, "正在写入并签名 APK…", "Writing and signing APK…", "APK の書き込みと署名中…");
                                                case 13:
                                                    return ManagerLanguageKt.tr(managerLanguage, "正在导出 APK…", "Exporting APK…", "APK を書き出し中…");
                                                case 14:
                                                    return ManagerLanguageKt.tr(managerLanguage, "正在准备系统安装…", "Preparing the system installer…", "システムインストールを準備中…");
                                                default:
                                                    throw new NoWhenBranchMatchedException();
                                            }
                                        }

                                        /* JADX INFO: Access modifiers changed from: private */
                                        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
                                        /* JADX WARN: Code restructure failed: missing block: B:14:0x003b, code lost:
                                        
                                            if (r2.equals("original") == false) goto L84;
                                         */
                                        /* JADX WARN: Code restructure failed: missing block: B:57:0x0121, code lost:
                                        
                                            if (r2.equals("nested") == false) goto L84;
                                         */
                                        /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
                                        /*
                                            Code decompiled incorrectly, please refer to instructions dump.
                                        */
                                        public static final String embeddingError(String str, ManagerLanguage managerLanguage) {
                                            switch (str.hashCode()) {
                                                case -1884274053:
                                                    if (str.equals("storage")) {
                                                        return ManagerLanguageKt.tr(managerLanguage, "无法保存生成结果，请检查存储空间后重试。", "Cannot save the result. Check free storage and retry.", "結果を保存できません。空き容量を確認して再試行してください。");
                                                    }
                                                    return ManagerLanguageKt.tr(managerLanguage, "嵌入失败，原有导出结果已保留。请重试或查看助手日志。", "Embedding failed. Any previous output is retained. Retry or check assistant logs.", "埋め込み失敗。前回の結果は保持されます。再試行するかログを確認してください。");
                                                case -1484401125:
                                                    if (str.equals("verification")) {
                                                        return ManagerLanguageKt.tr(managerLanguage, "生成结果未通过完整校验，请重试；该文件不可导出。", "The generated APK failed verification. Retry; this file cannot be exported.", "作成 APK の検証に失敗しました。書き出せません。再試行してください。");
                                                    }
                                                    return ManagerLanguageKt.tr(managerLanguage, "嵌入失败，原有导出结果已保留。请重试或查看助手日志。", "Embedding failed. Any previous output is retained. Retry or check assistant logs.", "埋め込み失敗。前回の結果は保持されます。再試行するかログを確認してください。");
                                                case -1298662846:
                                                    if (str.equals("engine")) {
                                                        return ManagerLanguageKt.tr(managerLanguage, "LSPatch 组件校验失败，请重新安装完整的管理应用。", "LSPatch verification failed. Reinstall the complete manager APK.", "LSPatch 検証失敗。管理アプリを再インストールしてください。");
                                                    }
                                                    return ManagerLanguageKt.tr(managerLanguage, "嵌入失败，原有导出结果已保留。请重试或查看助手日志。", "Embedding failed. Any previous output is retained. Retry or check assistant logs.", "埋め込み失敗。前回の結果は保持されます。再試行するかログを確認してください。");
                                                case -1289153612:
                                                    if (str.equals("export")) {
                                                        return ManagerLanguageKt.tr(managerLanguage, "APK 导出失败，请检查所选位置的权限与剩余空间后重试。", "Export failed. Check the selected location's access and free space, then retry.", "書き出し失敗。保存先の権限と空き容量を確認して再試行してください。");
                                                    }
                                                    return ManagerLanguageKt.tr(managerLanguage, "嵌入失败，原有导出结果已保留。请重试或查看助手日志。", "Embedding failed. Any previous output is retained. Retry or check assistant logs.", "埋め込み失敗。前回の結果は保持されます。再試行するかログを確認してください。");
                                                case -1228798510:
                                                    if (str.equals("artifact")) {
                                                        return ManagerLanguageKt.tr(managerLanguage, "保存的 APK 已丢失或损坏，请重新生成。", "The saved APK is missing or damaged. Generate it again.", "保存済み APK がないか破損しています。再作成してください。");
                                                    }
                                                    return ManagerLanguageKt.tr(managerLanguage, "嵌入失败，原有导出结果已保留。请重试或查看助手日志。", "Embedding failed. Any previous output is retained. Retry or check assistant logs.", "埋め込み失敗。前回の結果は保持されます。再試行するかログを確認してください。");
                                                case -1194846732:
                                                    if (str.equals("module_size")) {
                                                        return ManagerLanguageKt.tr(managerLanguage, "已有嵌入模块大小异常，已停止生成。", "An existing embedded module exceeds the size limit. Generation stopped.", "既存モジュールのサイズが上限を超えています。処理を停止しました。");
                                                    }
                                                    return ManagerLanguageKt.tr(managerLanguage, "嵌入失败，原有导出结果已保留。请重试或查看助手日志。", "Embedding failed. Any previous output is retained. Retry or check assistant logs.", "埋め込み失敗。前回の結果は保持されます。再試行するかログを確認してください。");
                                                case -1048944393:
                                                    break;
                                                case -1023271306:
                                                    if (str.equals("not_embedded")) {
                                                        return ManagerLanguageKt.tr(managerLanguage, "目标中没有可更新的雀魂 Max Hook，请先嵌入模块。", "No embedded Majsoul Max Hook to update. Embed it first.", "更新対象の雀魂 Max Hook がありません。先に埋め込んでください。");
                                                    }
                                                    return ManagerLanguageKt.tr(managerLanguage, "嵌入失败，原有导出结果已保留。请重试或查看助手日志。", "Embedding failed. Any previous output is retained. Retry or check assistant logs.", "埋め込み失敗。前回の結果は保持されます。再試行するかログを確認してください。");
                                                case -368314637:
                                                    if (str.equals("install_permission")) {
                                                        return ManagerLanguageKt.tr(managerLanguage, "请在系统设置中允许此应用安装 APK，然后重试。", "Allow this app to install APKs in system settings, then retry.", "システム設定でこのアプリからのインストールを許可し、再試行してください。");
                                                    }
                                                    return ManagerLanguageKt.tr(managerLanguage, "嵌入失败，原有导出结果已保留。请重试或查看助手日志。", "Embedding failed. Any previous output is retained. Retry or check assistant logs.", "埋め込み失敗。前回の結果は保持されます。再試行するかログを確認してください。");
                                                case -349879379:
                                                    if (str.equals("install_cancelled")) {
                                                        return ManagerLanguageKt.tr(managerLanguage, "安装已取消，生成的 APK 已保留。", "Installation cancelled. The generated APK is retained.", "インストールを中止しました。APK は保持されます。");
                                                    }
                                                    return ManagerLanguageKt.tr(managerLanguage, "嵌入失败，原有导出结果已保留。请重试或查看助手日志。", "Embedding failed. Any previous output is retained. Retry or check assistant logs.", "埋め込み失敗。前回の結果は保持されます。再試行するかログを確認してください。");
                                                case -219107058:
                                                    if (str.equals("not_installed")) {
                                                        return ManagerLanguageKt.tr(managerLanguage, "目标应用已卸载，请安装后重试。", "The target was uninstalled. Install it and retry.", "対象が削除されました。インストール後に再試行してください。");
                                                    }
                                                    return ManagerLanguageKt.tr(managerLanguage, "嵌入失败，原有导出结果已保留。请重试或查看助手日志。", "Embedding failed. Any previous output is retained. Retry or check assistant logs.", "埋め込み失敗。前回の結果は保持されます。再試行するかログを確認してください。");
                                                case 96360:
                                                    if (str.equals("abi")) {
                                                        return ManagerLanguageKt.tr(managerLanguage, "当前模块缺少目标所需的架构，请安装 Universal 通用版模块后重试。", "The module lacks the target's architecture. Install the Universal module and retry.", "対象の CPU 構成がありません。Universal 版モジュールで再試行してください。");
                                                    }
                                                    return ManagerLanguageKt.tr(managerLanguage, "嵌入失败，原有导出结果已保留。请重试或查看助手日志。", "Embedding failed. Any previous output is retained. Retry or check assistant logs.", "埋め込み失敗。前回の結果は保持されます。再試行するかログを確認してください。");
                                                case 109637894:
                                                    if (str.equals("space")) {
                                                        return ManagerLanguageKt.tr(managerLanguage, "存储空间不足，请释放空间后重试。", "Not enough free storage. Free up space and retry.", "空き容量が不足しています。容量を確保して再試行してください。");
                                                    }
                                                    return ManagerLanguageKt.tr(managerLanguage, "嵌入失败，原有导出结果已保留。请重试或查看助手日志。", "Embedding failed. Any previous output is retained. Retry or check assistant logs.", "埋め込み失敗。前回の結果は保持されます。再試行するかログを確認してください。");
                                                case 109648666:
                                                    if (str.equals("split")) {
                                                        return ManagerLanguageKt.tr(managerLanguage, "当前目标为分包安装，暂不支持导出单个完整 APK。请使用完整 APK 版本。", "This is a split installation. A single complete APK cannot be exported; use a standalone APK build.", "分割インストールのため単一 APK の書き出しに未対応です。完全版 APK を使用してください。");
                                                    }
                                                    return ManagerLanguageKt.tr(managerLanguage, "嵌入失败，原有导出结果已保留。请重试或查看助手日志。", "Embedding failed. Any previous output is retained. Retry or check assistant logs.", "埋め込み失敗。前回の結果は保持されます。再試行するかログを確認してください。");
                                                case 602481858:
                                                    if (str.equals("update_signature")) {
                                                        return ManagerLanguageKt.tr(managerLanguage, "目标使用了不同签名，无法使用内置密钥仅更新模块并覆盖安装。", "The target uses a different signing key; a module-only replacement cannot be installed over it with the bundled key.", "署名鍵が異なるため、内蔵鍵によるモジュール更新を上書きインストールできません。");
                                                    }
                                                    return ManagerLanguageKt.tr(managerLanguage, "嵌入失败，原有导出结果已保留。请重试或查看助手日志。", "Embedding failed. Any previous output is retained. Retry or check assistant logs.", "埋め込み失敗。前回の結果は保持されます。再試行するかログを確認してください。");
                                                case 659069321:
                                                    if (str.equals("unreadable")) {
                                                        return ManagerLanguageKt.tr(managerLanguage, "无法读取目标应用的 APK，请刷新后重试。", "Cannot read the target APK. Refresh and retry.", "対象 APK を読めません。更新後に再試行してください。");
                                                    }
                                                    return ManagerLanguageKt.tr(managerLanguage, "嵌入失败，原有导出结果已保留。请重试或查看助手日志。", "Embedding failed. Any previous output is retained. Retry or check assistant logs.", "埋め込み失敗。前回の結果は保持されます。再試行するかログを確認してください。");
                                                case 856774308:
                                                    if (str.equals("cleanup")) {
                                                        return ManagerLanguageKt.tr(managerLanguage, "安装成功，但文件清理失败，请点击重试清理。", "Installed, but cleanup failed. Retry cleanup.", "インストールは成功しましたが削除に失敗しました。再試行してください。");
                                                    }
                                                    return ManagerLanguageKt.tr(managerLanguage, "嵌入失败，原有导出结果已保留。请重试或查看助手日志。", "Embedding failed. Any previous output is retained. Retry or check assistant logs.", "埋め込み失敗。前回の結果は保持されます。再試行するかログを確認してください。");
                                                case 1379043793:
                                                    break;
                                                case 1471501814:
                                                    if (str.equals("install_conflict")) {
                                                        return ManagerLanguageKt.tr(managerLanguage, "系统拒绝覆盖安装，请检查目标签名或版本；生成的 APK 已保留。", "Android refused the replacement. Check the target signature or version; the generated APK is retained.", "上書きが拒否されました。署名やバージョンを確認してください。APK は保持されます。");
                                                    }
                                                    return ManagerLanguageKt.tr(managerLanguage, "嵌入失败，原有导出结果已保留。请重试或查看助手日志。", "Embedding failed. Any previous output is retained. Retry or check assistant logs.", "埋め込み失敗。前回の結果は保持されます。再試行するかログを確認してください。");
                                                case 1957569947:
                                                    if (str.equals("install")) {
                                                        return ManagerLanguageKt.tr(managerLanguage, "安装未完成，生成的 APK 已保留，可点击重试安装。", "Installation did not complete. The generated APK is retained for retry.", "インストールが完了しませんでした。APK を保持しています。再試行できます。");
                                                    }
                                                    return ManagerLanguageKt.tr(managerLanguage, "嵌入失败，原有导出结果已保留。请重试或查看助手日志。", "Embedding failed. Any previous output is retained. Retry or check assistant logs.", "埋め込み失敗。前回の結果は保持されます。再試行するかログを確認してください。");
                                                default:
                                                    return ManagerLanguageKt.tr(managerLanguage, "嵌入失败，原有导出结果已保留。请重试或查看助手日志。", "Embedding failed. Any previous output is retained. Retry or check assistant logs.", "埋め込み失敗。前回の結果は保持されます。再試行するかログを確認してください。");
                                            }
                                            return ManagerLanguageKt.tr(managerLanguage, "无法安全提取原始 APK，请安装原版完整 APK 后重试。", "Cannot recover the original APK. Install a complete original APK and retry.", "元 APK を取得できません。完全なオリジナル APK をインストールして再試行してください。");
                                        }

                                        /* JADX INFO: Access modifiers changed from: private */
                                        public static final EmbeddingWork ModuleEmbeddingScreen$lambda$2(State<EmbeddingWork> state) {
                                            return (EmbeddingWork) state.getValue();
                                        }

                                        /* JADX INFO: Access modifiers changed from: private */
                                        public static final EmbeddingInstallState ModuleEmbeddingScreen$lambda$3(State<EmbeddingInstallState> state) {
                                            return (EmbeddingInstallState) state.getValue();
                                        }

                                        /* JADX INFO: Access modifiers changed from: private */
                                        public static final Lifecycle.State ModuleEmbeddingScreen$lambda$4(State<? extends Lifecycle.State> state) {
                                            return (Lifecycle.State) state.getValue();
                                        }
                                    }
