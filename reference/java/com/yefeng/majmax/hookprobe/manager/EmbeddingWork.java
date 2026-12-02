package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ModuleEmbedding.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u001b\n\u0002\u0010\b\n\u0002\b\u0002\b\u0081\b\u0018\u00002\u00020\u0001BS\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0007\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\t\u0012\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u0005\u0012\b\b\u0002\u0010\u000b\u001a\u00020\u0003\u0012\b\b\u0002\u0010\f\u001a\u00020\u0003¢\u0006\u0004\b\r\u0010\u000eJ\t\u0010\u001a\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u001b\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\t\u0010\u001c\u001a\u00020\u0007HÆ\u0003J\u000b\u0010\u001d\u001a\u0004\u0018\u00010\tHÆ\u0003J\u000b\u0010\u001e\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\t\u0010\u001f\u001a\u00020\u0003HÆ\u0003J\t\u0010 \u001a\u00020\u0003HÆ\u0003JU\u0010!\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\t2\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u00052\b\b\u0002\u0010\u000b\u001a\u00020\u00032\b\b\u0002\u0010\f\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\"\u001a\u00020\u00032\b\u0010#\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010$\u001a\u00020%HÖ\u0001J\t\u0010&\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0013\u0010\b\u001a\u0004\u0018\u00010\t¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0016R\u0013\u0010\n\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0012R\u0011\u0010\u000b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0010R\u0011\u0010\f\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0010¨\u0006'"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/EmbeddingWork;", "", "busy", "", "packageName", "", "phase", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;", "artifact", "Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;", "error", "saved", "installed", "<init>", "(ZLjava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Ljava/lang/String;ZZ)V", "getBusy", "()Z", "getPackageName", "()Ljava/lang/String;", "getPhase", "()Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;", "getArtifact", "()Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;", "getError", "getSaved", "getInstalled", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "copy", "equals", "other", "hashCode", "", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final /* data */ class EmbeddingWork {
    public static final int $stable = 8;
    private final EmbeddedArtifact artifact;
    private final boolean busy;
    private final String error;
    private final boolean installed;
    private final String packageName;
    private final EmbeddingPhase phase;
    private final boolean saved;

    public EmbeddingWork() {
        this(false, null, null, null, null, false, false, 127, null);
    }

    public static /* synthetic */ EmbeddingWork copy$default(EmbeddingWork embeddingWork, boolean z, String str, EmbeddingPhase embeddingPhase, EmbeddedArtifact embeddedArtifact, String str2, boolean z2, boolean z3, int i, Object obj) {
        if ((i & 1) != 0) {
            z = embeddingWork.busy;
        }
        if ((i & 2) != 0) {
            str = embeddingWork.packageName;
        }
        String str3 = str;
        if ((i & 4) != 0) {
            embeddingPhase = embeddingWork.phase;
        }
        EmbeddingPhase embeddingPhase2 = embeddingPhase;
        if ((i & 8) != 0) {
            embeddedArtifact = embeddingWork.artifact;
        }
        EmbeddedArtifact embeddedArtifact2 = embeddedArtifact;
        if ((i & 16) != 0) {
            str2 = embeddingWork.error;
        }
        String str4 = str2;
        if ((i & 32) != 0) {
            z2 = embeddingWork.saved;
        }
        boolean z4 = z2;
        if ((i & 64) != 0) {
            z3 = embeddingWork.installed;
        }
        return embeddingWork.copy(z, str3, embeddingPhase2, embeddedArtifact2, str4, z4, z3);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final boolean getBusy() {
        return this.busy;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getPackageName() {
        return this.packageName;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final EmbeddingPhase getPhase() {
        return this.phase;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final EmbeddedArtifact getArtifact() {
        return this.artifact;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getError() {
        return this.error;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final boolean getSaved() {
        return this.saved;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final boolean getInstalled() {
        return this.installed;
    }

    public final EmbeddingWork copy(boolean busy, String packageName, EmbeddingPhase phase, EmbeddedArtifact artifact, String error, boolean saved, boolean installed) {
        Intrinsics.checkNotNullParameter(phase, "phase");
        return new EmbeddingWork(busy, packageName, phase, artifact, error, saved, installed);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof EmbeddingWork)) {
            return false;
        }
        EmbeddingWork embeddingWork = (EmbeddingWork) other;
        return this.busy == embeddingWork.busy && Intrinsics.areEqual(this.packageName, embeddingWork.packageName) && this.phase == embeddingWork.phase && Intrinsics.areEqual(this.artifact, embeddingWork.artifact) && Intrinsics.areEqual(this.error, embeddingWork.error) && this.saved == embeddingWork.saved && this.installed == embeddingWork.installed;
    }

    public int hashCode() {
        int iHashCode = Boolean.hashCode(this.busy) * 31;
        String str = this.packageName;
        int iHashCode2 = (((iHashCode + (str == null ? 0 : str.hashCode())) * 31) + this.phase.hashCode()) * 31;
        EmbeddedArtifact embeddedArtifact = this.artifact;
        int iHashCode3 = (iHashCode2 + (embeddedArtifact == null ? 0 : embeddedArtifact.hashCode())) * 31;
        String str2 = this.error;
        return ((((iHashCode3 + (str2 != null ? str2.hashCode() : 0)) * 31) + Boolean.hashCode(this.saved)) * 31) + Boolean.hashCode(this.installed);
    }

    public String toString() {
        return "EmbeddingWork(busy=" + this.busy + ", packageName=" + this.packageName + ", phase=" + this.phase + ", artifact=" + this.artifact + ", error=" + this.error + ", saved=" + this.saved + ", installed=" + this.installed + ")";
    }

    public EmbeddingWork(boolean z, String str, EmbeddingPhase embeddingPhase, EmbeddedArtifact embeddedArtifact, String str2, boolean z2, boolean z3) {
        Intrinsics.checkNotNullParameter(embeddingPhase, "phase");
        this.busy = z;
        this.packageName = str;
        this.phase = embeddingPhase;
        this.artifact = embeddedArtifact;
        this.error = str2;
        this.saved = z2;
        this.installed = z3;
    }

    public final boolean getBusy() {
        return this.busy;
    }

    public final String getPackageName() {
        return this.packageName;
    }

    public /* synthetic */ EmbeddingWork(boolean z, String str, EmbeddingPhase embeddingPhase, EmbeddedArtifact embeddedArtifact, String str2, boolean z2, boolean z3, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? false : z, (i & 2) != 0 ? null : str, (i & 4) != 0 ? EmbeddingPhase.IDLE : embeddingPhase, (i & 8) != 0 ? null : embeddedArtifact, (i & 16) != 0 ? null : str2, (i & 32) != 0 ? false : z2, (i & 64) != 0 ? false : z3);
    }

    public final EmbeddingPhase getPhase() {
        return this.phase;
    }

    public final EmbeddedArtifact getArtifact() {
        return this.artifact;
    }

    public final String getError() {
        return this.error;
    }

    public final boolean getSaved() {
        return this.saved;
    }

    public final boolean getInstalled() {
        return this.installed;
    }
}
