package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AssistantDisplayMode.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\b\u000b\n\u0002\u0010\u000b\n\u0002\b\n\n\u0002\u0010\b\n\u0002\b\u0002\b\u0081\b\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0007\u0012\b\b\u0002\u0010\b\u001a\u00020\u0005¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0016\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u0017\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\t\u0010\u0018\u001a\u00020\u0007HÆ\u0003J\t\u0010\u0019\u001a\u00020\u0005HÆ\u0003J3\u0010\u001a\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u001b\u001a\u00020\u00132\b\u0010\u001c\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001d\u001a\u00020\u001eHÖ\u0001J\t\u0010\u001f\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\b\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u000eR\u0011\u0010\u0012\u001a\u00020\u00138F¢\u0006\u0006\u001a\u0004\b\u0014\u0010\u0015¨\u0006 "}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;", "", "mode", "Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;", "overlayError", "", "startedAt", "", "nonce", "<init>", "(Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;Ljava/lang/String;JLjava/lang/String;)V", "getMode", "()Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;", "getOverlayError", "()Ljava/lang/String;", "getStartedAt", "()J", "getNonce", "overlayReady", "", "getOverlayReady", "()Z", "component1", "component2", "component3", "component4", "copy", "equals", "other", "hashCode", "", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final /* data */ class DisplayRunSnapshot {
    public static final int $stable = 0;
    private final AssistantDisplayMode mode;
    private final String nonce;
    private final String overlayError;
    private final long startedAt;

    public static /* synthetic */ DisplayRunSnapshot copy$default(DisplayRunSnapshot displayRunSnapshot, AssistantDisplayMode assistantDisplayMode, String str, long j, String str2, int i, Object obj) {
        if ((i & 1) != 0) {
            assistantDisplayMode = displayRunSnapshot.mode;
        }
        if ((i & 2) != 0) {
            str = displayRunSnapshot.overlayError;
        }
        String str3 = str;
        if ((i & 4) != 0) {
            j = displayRunSnapshot.startedAt;
        }
        long j2 = j;
        if ((i & 8) != 0) {
            str2 = displayRunSnapshot.nonce;
        }
        return displayRunSnapshot.copy(assistantDisplayMode, str3, j2, str2);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final AssistantDisplayMode getMode() {
        return this.mode;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getOverlayError() {
        return this.overlayError;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final long getStartedAt() {
        return this.startedAt;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getNonce() {
        return this.nonce;
    }

    public final DisplayRunSnapshot copy(AssistantDisplayMode mode, String overlayError, long startedAt, String nonce) {
        Intrinsics.checkNotNullParameter(mode, "mode");
        Intrinsics.checkNotNullParameter(nonce, "nonce");
        return new DisplayRunSnapshot(mode, overlayError, startedAt, nonce);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof DisplayRunSnapshot)) {
            return false;
        }
        DisplayRunSnapshot displayRunSnapshot = (DisplayRunSnapshot) other;
        return this.mode == displayRunSnapshot.mode && Intrinsics.areEqual(this.overlayError, displayRunSnapshot.overlayError) && this.startedAt == displayRunSnapshot.startedAt && Intrinsics.areEqual(this.nonce, displayRunSnapshot.nonce);
    }

    public int hashCode() {
        int iHashCode = this.mode.hashCode() * 31;
        String str = this.overlayError;
        return ((((iHashCode + (str == null ? 0 : str.hashCode())) * 31) + Long.hashCode(this.startedAt)) * 31) + this.nonce.hashCode();
    }

    public String toString() {
        return "DisplayRunSnapshot(mode=" + this.mode + ", overlayError=" + this.overlayError + ", startedAt=" + this.startedAt + ", nonce=" + this.nonce + ")";
    }

    public DisplayRunSnapshot(AssistantDisplayMode assistantDisplayMode, String str, long j, String str2) {
        Intrinsics.checkNotNullParameter(assistantDisplayMode, "mode");
        Intrinsics.checkNotNullParameter(str2, "nonce");
        this.mode = assistantDisplayMode;
        this.overlayError = str;
        this.startedAt = j;
        this.nonce = str2;
    }

    public final AssistantDisplayMode getMode() {
        return this.mode;
    }

    public final String getOverlayError() {
        return this.overlayError;
    }

    public final long getStartedAt() {
        return this.startedAt;
    }

    public /* synthetic */ DisplayRunSnapshot(AssistantDisplayMode assistantDisplayMode, String str, long j, String str2, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(assistantDisplayMode, (i & 2) != 0 ? null : str, (i & 4) != 0 ? 0L : j, (i & 8) != 0 ? "" : str2);
    }

    public final String getNonce() {
        return this.nonce;
    }

    public final boolean getOverlayReady() {
        return this.mode == AssistantDisplayMode.OVERLAY && this.overlayError == null;
    }
}
