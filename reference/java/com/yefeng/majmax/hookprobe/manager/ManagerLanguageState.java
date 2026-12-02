package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.SnapshotMutationPolicy;
import androidx.compose.runtime.SnapshotStateKt;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;

/* JADX INFO: compiled from: ManagerLanguage.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\n\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020$J\u0010\u0010%\u001a\u00020\n2\b\b\u0002\u0010&\u001a\u00020\nJ\u0016\u0010'\u001a\u00020\"2\u0006\u0010#\u001a\u00020$2\u0006\u0010\u000f\u001a\u00020\u0006J\u0016\u0010'\u001a\u00020\"2\u0006\u0010#\u001a\u00020$2\u0006\u0010(\u001a\u00020\nJ\u0015\u0010)\u001a\u00020\"2\u0006\u0010&\u001a\u00020\nH\u0000¢\u0006\u0002\b*J\u0015\u0010+\u001a\u00020\"2\u0006\u0010(\u001a\u00020\nH\u0000¢\u0006\u0002\b,J\u0010\u0010-\u001a\u00020\n2\u0006\u0010(\u001a\u00020\nH\u0002R\u001a\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005X\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u001a\u0010\t\u001a\b\u0012\u0004\u0012\u00020\n0\u0005X\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\bR\u0014\u0010\f\u001a\b\u0012\u0004\u0012\u00020\n0\rX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u0011\u0010\u000f\u001a\u00020\u00068F¢\u0006\u0006\u001a\u0004\b\u0010\u0010\u0011R\u0017\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u00060\u00058F¢\u0006\u0006\u001a\u0004\b\u0013\u0010\bR\u0017\u0010\u0014\u001a\b\u0012\u0004\u0012\u00020\n0\u00058F¢\u0006\u0006\u001a\u0004\b\u0015\u0010\bR\u0017\u0010\u0016\u001a\b\u0012\u0004\u0012\u00020\n0\u0017¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0019R\u0011\u0010\u001a\u001a\u00020\n8F¢\u0006\u0006\u001a\u0004\b\u001b\u0010\u001cR\u0011\u0010\u001d\u001a\u00020\u001e8F¢\u0006\u0006\u001a\u0004\b\u001f\u0010 ¨\u0006."}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;", "", "<init>", "()V", "mutableChoice", "Landroidx/compose/runtime/MutableState;", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;", "getMutableChoice$MajsoulHookProbe_arm64Release", "()Landroidx/compose/runtime/MutableState;", "mutable", "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "getMutable$MajsoulHookProbe_arm64Release", "flow", "Lkotlinx/coroutines/flow/MutableStateFlow;", "systemLanguage", "choice", "getChoice", "()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;", "choiceState", "getChoiceState", "state", "getState", "observable", "Lkotlinx/coroutines/flow/StateFlow;", "getObservable", "()Lkotlinx/coroutines/flow/StateFlow;", "current", "getCurrent", "()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;", "followsSystem", "", "getFollowsSystem", "()Z", "load", "", "context", "Landroid/content/Context;", "syncSystemLanguage", "system", "select", "language", "applySystem", "applySystem$MajsoulHookProbe_arm64Release", "applySystemLanguageOverride", "applySystemLanguageOverride$MajsoulHookProbe_arm64Release", "publish", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class ManagerLanguageState {
    public static final int $stable;
    private static final MutableStateFlow<ManagerLanguage> flow;
    private static final StateFlow<ManagerLanguage> observable;
    private static volatile ManagerLanguage systemLanguage;
    public static final ManagerLanguageState INSTANCE = new ManagerLanguageState();
    private static final MutableState<ManagerLanguageChoice> mutableChoice = SnapshotStateKt.mutableStateOf$default(ManagerLanguageChoice.SYSTEM, (SnapshotMutationPolicy) null, 2, (Object) null);
    private static final MutableState<ManagerLanguage> mutable = SnapshotStateKt.mutableStateOf$default(ManagerLanguage.SIMPLIFIED, (SnapshotMutationPolicy) null, 2, (Object) null);

    private ManagerLanguageState() {
    }

    public final MutableState<ManagerLanguageChoice> getMutableChoice$MajsoulHookProbe_arm64Release() {
        return mutableChoice;
    }

    static {
        MutableStateFlow<ManagerLanguage> MutableStateFlow = StateFlowKt.MutableStateFlow(ManagerLanguage.SIMPLIFIED);
        flow = MutableStateFlow;
        systemLanguage = ManagerLanguage.SIMPLIFIED;
        observable = FlowKt.asStateFlow(MutableStateFlow);
        $stable = 8;
    }

    public final MutableState<ManagerLanguage> getMutable$MajsoulHookProbe_arm64Release() {
        return mutable;
    }

    public final ManagerLanguageChoice getChoice() {
        return (ManagerLanguageChoice) mutableChoice.getValue();
    }

    public final MutableState<ManagerLanguageChoice> getChoiceState() {
        return mutableChoice;
    }

    public final MutableState<ManagerLanguage> getState() {
        return mutable;
    }

    public final StateFlow<ManagerLanguage> getObservable() {
        return observable;
    }

    public final ManagerLanguage getCurrent() {
        return (ManagerLanguage) mutable.getValue();
    }

    public final boolean getFollowsSystem() {
        return mutableChoice.getValue() == ManagerLanguageChoice.SYSTEM;
    }

    public final void load(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        ManagerLanguageChoice choice = ManagerLanguageSettings.INSTANCE.readChoice(context);
        systemLanguage = ManagerSystemLanguage.INSTANCE.current();
        mutableChoice.setValue(choice);
        publish(choice.effective(systemLanguage));
    }

    public static /* synthetic */ ManagerLanguage syncSystemLanguage$default(ManagerLanguageState managerLanguageState, ManagerLanguage managerLanguage, int i, Object obj) {
        if ((i & 1) != 0) {
            managerLanguage = ManagerSystemLanguage.INSTANCE.current();
        }
        return managerLanguageState.syncSystemLanguage(managerLanguage);
    }

    public final ManagerLanguage syncSystemLanguage(ManagerLanguage system) {
        Intrinsics.checkNotNullParameter(system, "system");
        systemLanguage = system;
        return ((ManagerLanguageChoice) mutableChoice.getValue()) == ManagerLanguageChoice.SYSTEM ? publish(system) : system;
    }

    public final void select(Context context, ManagerLanguageChoice choice) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(choice, "choice");
        MutableState<ManagerLanguageChoice> mutableState = mutableChoice;
        if (mutableState.getValue() != choice) {
            mutableState.setValue(choice);
        }
        publish(choice.effective(systemLanguage));
        ManagerLanguageSettings.INSTANCE.save(context, choice);
    }

    public final void select(Context context, ManagerLanguage language) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(language, "language");
        select(context, ManagerLanguageChoice.INSTANCE.of(language));
    }

    public final void applySystem$MajsoulHookProbe_arm64Release(ManagerLanguage system) {
        Intrinsics.checkNotNullParameter(system, "system");
        systemLanguage = system;
        if (mutableChoice.getValue() == ManagerLanguageChoice.SYSTEM) {
            publish(system);
        }
    }

    public final void applySystemLanguageOverride$MajsoulHookProbe_arm64Release(ManagerLanguage language) {
        Intrinsics.checkNotNullParameter(language, "language");
        publish(language);
    }

    private final ManagerLanguage publish(ManagerLanguage language) {
        MutableState<ManagerLanguage> mutableState = mutable;
        if (mutableState.getValue() != language) {
            mutableState.setValue(language);
        }
        flow.setValue(language);
        return language;
    }
}
