package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AssistantDisplayMode.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0002\b\u0003\bÁ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u001e\u0010\r\u001a\u00020\u00052\u0006\u0010\u000e\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012J\u0010\u0010\u0013\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0014\u001a\u00020\u0012J\b\u0010\u0015\u001a\u0004\u0018\u00010\u0005J\u000e\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u000f\u001a\u00020\u0010J\r\u0010\u0018\u001a\u00020\u0017H\u0000¢\u0006\u0002\b\u0019R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u00058F¢\u0006\u0006\u001a\u0004\b\u0007\u0010\bR\u0013\u0010\t\u001a\u0004\u0018\u00010\n8F¢\u0006\u0006\u001a\u0004\b\u000b\u0010\f¨\u0006\u001a"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;", "", "<init>", "()V", "value", "Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;", "current", "getCurrent", "()Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;", "mode", "Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;", "getMode", "()Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;", "start", "selection", "startedAt", "", "nonce", "", "noteOverlayError", "error", "clearOverlayError", "finish", "", "reset", "reset$MajsoulHookProbe_arm64Release", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class AssistantDisplayRun {
    private static volatile DisplayRunSnapshot value;
    public static final AssistantDisplayRun INSTANCE = new AssistantDisplayRun();
    public static final int $stable = 8;

    private AssistantDisplayRun() {
    }

    public final DisplayRunSnapshot getCurrent() {
        return value;
    }

    public final AssistantDisplayMode getMode() {
        DisplayRunSnapshot displayRunSnapshot = value;
        if (displayRunSnapshot != null) {
            return displayRunSnapshot.getMode();
        }
        return null;
    }

    public final DisplayRunSnapshot start(AssistantDisplayMode selection, long startedAt, String nonce) {
        Intrinsics.checkNotNullParameter(selection, "selection");
        Intrinsics.checkNotNullParameter(nonce, "nonce");
        DisplayRunSnapshot displayRunSnapshot = new DisplayRunSnapshot(selection, null, startedAt, nonce);
        value = displayRunSnapshot;
        return displayRunSnapshot;
    }

    public final DisplayRunSnapshot noteOverlayError(String error) {
        Intrinsics.checkNotNullParameter(error, "error");
        DisplayRunSnapshot displayRunSnapshot = value;
        if (displayRunSnapshot == null) {
            return null;
        }
        if (Intrinsics.areEqual(displayRunSnapshot.getOverlayError(), error)) {
            return displayRunSnapshot;
        }
        DisplayRunSnapshot displayRunSnapshotCopy$default = DisplayRunSnapshot.copy$default(displayRunSnapshot, null, error, 0L, null, 13, null);
        value = displayRunSnapshotCopy$default;
        return displayRunSnapshotCopy$default;
    }

    public final DisplayRunSnapshot clearOverlayError() {
        DisplayRunSnapshot displayRunSnapshot = value;
        if (displayRunSnapshot == null) {
            return null;
        }
        if (displayRunSnapshot.getOverlayError() == null) {
            return displayRunSnapshot;
        }
        DisplayRunSnapshot displayRunSnapshotCopy$default = DisplayRunSnapshot.copy$default(displayRunSnapshot, null, null, 0L, null, 13, null);
        value = displayRunSnapshotCopy$default;
        return displayRunSnapshotCopy$default;
    }

    public final void finish(long startedAt) {
        DisplayRunSnapshot displayRunSnapshot = value;
        if (displayRunSnapshot == null || displayRunSnapshot.getStartedAt() != startedAt) {
            return;
        }
        value = null;
    }

    public final void reset$MajsoulHookProbe_arm64Release() {
        value = null;
    }
}
