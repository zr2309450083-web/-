package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ManagerNavigation.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0001¨\u0006\u0007"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/ManagerNavigation;", "", "<init>", "()V", "restore", "Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;", "value", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class ManagerNavigation {
    public static final int $stable = 0;
    public static final ManagerNavigation INSTANCE = new ManagerNavigation();

    private ManagerNavigation() {
    }

    public final ManagerRoute restore(Object value) {
        if (Intrinsics.areEqual(value, 0) || Intrinsics.areEqual(value, "Overview")) {
            return new ManagerRoute(Destination.Overview, false, 2, null);
        }
        if (Intrinsics.areEqual(value, 1) || Intrinsics.areEqual(value, "Assistant")) {
            return new ManagerRoute(Destination.Assistant, false, 2, null);
        }
        if (Intrinsics.areEqual(value, 2) || Intrinsics.areEqual(value, "Logs")) {
            return new ManagerRoute(Destination.Logs, false, 2, null);
        }
        if (Intrinsics.areEqual(value, 3) || Intrinsics.areEqual(value, "Updates") || Intrinsics.areEqual(value, "Settings")) {
            return new ManagerRoute(Destination.Settings, false, 2, null);
        }
        if (Intrinsics.areEqual(value, 4) || Intrinsics.areEqual(value, "Embed") || Intrinsics.areEqual(value, "Settings/Embed")) {
            return new ManagerRoute(Destination.Settings, true);
        }
        return new ManagerRoute(Destination.Overview, false, 2, null);
    }
}
