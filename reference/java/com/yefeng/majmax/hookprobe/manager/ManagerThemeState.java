package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.SnapshotMutationPolicy;
import androidx.compose.runtime.SnapshotStateKt;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ManagerTheme.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\fJ\u0016\u0010\r\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\u000e\u001a\u00020\u0006R\u0017\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\b¨\u0006\u000f"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeState;", "", "<init>", "()V", "choice", "Landroidx/compose/runtime/MutableState;", "Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;", "getChoice", "()Landroidx/compose/runtime/MutableState;", "load", "", "context", "Landroid/content/Context;", "select", "value", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class ManagerThemeState {
    public static final int $stable = 0;
    public static final ManagerThemeState INSTANCE = new ManagerThemeState();
    private static final MutableState<ManagerThemeChoice> choice = SnapshotStateKt.mutableStateOf$default(ManagerThemeChoice.SYSTEM, (SnapshotMutationPolicy) null, 2, (Object) null);

    private ManagerThemeState() {
    }

    public final MutableState<ManagerThemeChoice> getChoice() {
        return choice;
    }

    public final void load(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        choice.setValue(ManagerThemeSettings.INSTANCE.read(context));
    }

    public final void select(Context context, ManagerThemeChoice value) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(value, "value");
        choice.setValue(value);
        ManagerThemeSettings.INSTANCE.save(context, value);
    }
}
