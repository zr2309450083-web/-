package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ModuleEmbedding.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\f\n\u0002\u0010\b\n\u0002\b\u0002\b\u0081\b\u0018\u00002\u00020\u0001B\u001b\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u001f\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00032\b\u0010\u0010\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0011\u001a\u00020\u0012HÖ\u0001J\t\u0010\u0013\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0014"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/EmbeddingEngineStatus;", "", "ready", "", "error", "", "<init>", "(ZLjava/lang/String;)V", "getReady", "()Z", "getError", "()Ljava/lang/String;", "component1", "component2", "copy", "equals", "other", "hashCode", "", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final /* data */ class EmbeddingEngineStatus {
    public static final int $stable = 0;
    private final String error;
    private final boolean ready;

    public static /* synthetic */ EmbeddingEngineStatus copy$default(EmbeddingEngineStatus embeddingEngineStatus, boolean z, String str, int i, Object obj) {
        if ((i & 1) != 0) {
            z = embeddingEngineStatus.ready;
        }
        if ((i & 2) != 0) {
            str = embeddingEngineStatus.error;
        }
        return embeddingEngineStatus.copy(z, str);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final boolean getReady() {
        return this.ready;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getError() {
        return this.error;
    }

    public final EmbeddingEngineStatus copy(boolean ready, String error) {
        return new EmbeddingEngineStatus(ready, error);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof EmbeddingEngineStatus)) {
            return false;
        }
        EmbeddingEngineStatus embeddingEngineStatus = (EmbeddingEngineStatus) other;
        return this.ready == embeddingEngineStatus.ready && Intrinsics.areEqual(this.error, embeddingEngineStatus.error);
    }

    public int hashCode() {
        int iHashCode = Boolean.hashCode(this.ready) * 31;
        String str = this.error;
        return iHashCode + (str == null ? 0 : str.hashCode());
    }

    public String toString() {
        return "EmbeddingEngineStatus(ready=" + this.ready + ", error=" + this.error + ")";
    }

    public EmbeddingEngineStatus(boolean z, String str) {
        this.ready = z;
        this.error = str;
    }

    public /* synthetic */ EmbeddingEngineStatus(boolean z, String str, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(z, (i & 2) != 0 ? null : str);
    }

    public final String getError() {
        return this.error;
    }

    public final boolean getReady() {
        return this.ready;
    }
}
