package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import com.wind.meditor.utils.NodeValue;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ManagerTheme.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007J\u0016\u0010\b\u001a\u00020\t2\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\n\u001a\u00020\u0005¨\u0006\u000b"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeSettings;", "", "<init>", "()V", "read", "Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;", "context", "Landroid/content/Context;", "save", "", "choice", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class ManagerThemeSettings {
    public static final int $stable = 0;
    public static final ManagerThemeSettings INSTANCE = new ManagerThemeSettings();

    private ManagerThemeSettings() {
    }

    public final ManagerThemeChoice read(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return ManagerThemeChoice.INSTANCE.fromTag(context.getSharedPreferences("manager-theme", 0).getString(NodeValue.Application.THEME, null));
    }

    public final void save(Context context, ManagerThemeChoice choice) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(choice, "choice");
        context.getSharedPreferences("manager-theme", 0).edit().putString(NodeValue.Application.THEME, choice.getTag()).apply();
    }
}
