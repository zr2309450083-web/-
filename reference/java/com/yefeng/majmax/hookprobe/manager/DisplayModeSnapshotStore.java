package com.yefeng.majmax.hookprobe.manager;

import android.content.Context;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AssistantDisplayMode.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\bÁ\u0002\u0018\u00002\u00020\u0001:\u0001\rB\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\b\u0010\b\u001a\u0004\u0018\u00010\tJ\u000e\u0010\n\u001a\u00020\t2\u0006\u0010\u000b\u001a\u00020\fR\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000¨\u0006\u000e"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore;", "", "<init>", "()V", "MODE_SOURCE_SERVICE", "", "MODE_SOURCE_SELECTION", "MODE_SOURCE_UNKNOWN", "ofService", "Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;", "snapshot", "context", "Landroid/content/Context;", "Snapshot", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class DisplayModeSnapshotStore {
    public static final int $stable = 0;
    public static final DisplayModeSnapshotStore INSTANCE = new DisplayModeSnapshotStore();
    public static final int MODE_SOURCE_SELECTION = 2;
    public static final int MODE_SOURCE_SERVICE = 1;
    public static final int MODE_SOURCE_UNKNOWN = 0;

    private DisplayModeSnapshotStore() {
    }

    /* JADX INFO: compiled from: AssistantDisplayMode.kt */
    @Metadata(d1 = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0017\b\u0087\b\u0018\u00002\u00020\u0001B1\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\b\u0010\b\u001a\u0004\u0018\u00010\t\u0012\u0006\u0010\n\u001a\u00020\t¢\u0006\u0004\b\u000b\u0010\fJ\t\u0010\u0016\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0017\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0018\u001a\u00020\u0007HÆ\u0003J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\tHÆ\u0003J\t\u0010\u001a\u001a\u00020\tHÆ\u0003J=\u0010\u001b\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\t2\b\b\u0002\u0010\n\u001a\u00020\tHÆ\u0001J\u0013\u0010\u001c\u001a\u00020\u00072\b\u0010\u001d\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001e\u001a\u00020\u0005HÖ\u0001J\t\u0010\u001f\u001a\u00020\tHÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0013\u0010\b\u001a\u0004\u0018\u00010\t¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0011\u0010\n\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0014¨\u0006 "}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;", "", "mode", "Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;", "source", "", "overlayReady", "", "overlayError", "", "nonce", "<init>", "(Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;IZLjava/lang/String;Ljava/lang/String;)V", "getMode", "()Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;", "getSource", "()I", "getOverlayReady", "()Z", "getOverlayError", "()Ljava/lang/String;", "getNonce", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "other", "hashCode", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final /* data */ class Snapshot {
        public static final int $stable = 0;
        private final AssistantDisplayMode mode;
        private final String nonce;
        private final String overlayError;
        private final boolean overlayReady;
        private final int source;

        public static /* synthetic */ Snapshot copy$default(Snapshot snapshot, AssistantDisplayMode assistantDisplayMode, int i, boolean z, String str, String str2, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                assistantDisplayMode = snapshot.mode;
            }
            if ((i2 & 2) != 0) {
                i = snapshot.source;
            }
            int i3 = i;
            if ((i2 & 4) != 0) {
                z = snapshot.overlayReady;
            }
            boolean z2 = z;
            if ((i2 & 8) != 0) {
                str = snapshot.overlayError;
            }
            String str3 = str;
            if ((i2 & 16) != 0) {
                str2 = snapshot.nonce;
            }
            return snapshot.copy(assistantDisplayMode, i3, z2, str3, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final AssistantDisplayMode getMode() {
            return this.mode;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final int getSource() {
            return this.source;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final boolean getOverlayReady() {
            return this.overlayReady;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getOverlayError() {
            return this.overlayError;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getNonce() {
            return this.nonce;
        }

        public final Snapshot copy(AssistantDisplayMode mode, int source, boolean overlayReady, String overlayError, String nonce) {
            Intrinsics.checkNotNullParameter(mode, "mode");
            Intrinsics.checkNotNullParameter(nonce, "nonce");
            return new Snapshot(mode, source, overlayReady, overlayError, nonce);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Snapshot)) {
                return false;
            }
            Snapshot snapshot = (Snapshot) other;
            return this.mode == snapshot.mode && this.source == snapshot.source && this.overlayReady == snapshot.overlayReady && Intrinsics.areEqual(this.overlayError, snapshot.overlayError) && Intrinsics.areEqual(this.nonce, snapshot.nonce);
        }

        public int hashCode() {
            int iHashCode = ((((this.mode.hashCode() * 31) + Integer.hashCode(this.source)) * 31) + Boolean.hashCode(this.overlayReady)) * 31;
            String str = this.overlayError;
            return ((iHashCode + (str == null ? 0 : str.hashCode())) * 31) + this.nonce.hashCode();
        }

        public String toString() {
            return "Snapshot(mode=" + this.mode + ", source=" + this.source + ", overlayReady=" + this.overlayReady + ", overlayError=" + this.overlayError + ", nonce=" + this.nonce + ")";
        }

        public Snapshot(AssistantDisplayMode assistantDisplayMode, int i, boolean z, String str, String str2) {
            Intrinsics.checkNotNullParameter(assistantDisplayMode, "mode");
            Intrinsics.checkNotNullParameter(str2, "nonce");
            this.mode = assistantDisplayMode;
            this.source = i;
            this.overlayReady = z;
            this.overlayError = str;
            this.nonce = str2;
        }

        public final AssistantDisplayMode getMode() {
            return this.mode;
        }

        public final int getSource() {
            return this.source;
        }

        public final boolean getOverlayReady() {
            return this.overlayReady;
        }

        public final String getOverlayError() {
            return this.overlayError;
        }

        public final String getNonce() {
            return this.nonce;
        }
    }

    public final Snapshot ofService() {
        DisplayRunSnapshot current = AssistantDisplayRun.INSTANCE.getCurrent();
        if (current == null) {
            return null;
        }
        return new Snapshot(current.getMode(), 1, current.getOverlayReady(), current.getOverlayError(), current.getNonce());
    }

    public final Snapshot snapshot(Context context) {
        Object objM3584constructorimpl;
        Intrinsics.checkNotNullParameter(context, "context");
        Snapshot snapshotOfService = ofService();
        if (snapshotOfService != null) {
            return snapshotOfService;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            DisplayModeSnapshotStore displayModeSnapshotStore = this;
            objM3584constructorimpl = Result.m3584constructorimpl(AssistantDisplayModeSettings.INSTANCE.read(context));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM3584constructorimpl = Result.m3584constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m3591isSuccessimpl(objM3584constructorimpl)) {
            Result.Companion companion3 = Result.INSTANCE;
            objM3584constructorimpl = new Snapshot((AssistantDisplayMode) objM3584constructorimpl, 2, false, null, "");
        }
        Object objM3584constructorimpl2 = Result.m3584constructorimpl(objM3584constructorimpl);
        if (Result.m3587exceptionOrNullimpl(objM3584constructorimpl2) != null) {
            objM3584constructorimpl2 = new Snapshot(AssistantDisplayMode.HOOK, 0, false, null, "");
        }
        return (Snapshot) objM3584constructorimpl2;
    }
}
