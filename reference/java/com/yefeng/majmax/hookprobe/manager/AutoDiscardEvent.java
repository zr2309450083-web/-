package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AutoDiscardController.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0010\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0081\b\u0018\u00002\u00020\u0001B-\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0003¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J1\u0010\u0012\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0013\u001a\u00020\u00142\b\u0010\u0015\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0016\u001a\u00020\u0017HÖ\u0001J\t\u0010\u0018\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\nR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\n¨\u0006\u0019"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardEvent;", "", "code", "", "detail", "stage", "ackId", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getCode", "()Ljava/lang/String;", "getDetail", "getStage", "getAckId", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final /* data */ class AutoDiscardEvent {
    public static final int $stable = 0;
    private final String ackId;
    private final String code;
    private final String detail;
    private final String stage;

    public static /* synthetic */ AutoDiscardEvent copy$default(AutoDiscardEvent autoDiscardEvent, String str, String str2, String str3, String str4, int i, Object obj) {
        if ((i & 1) != 0) {
            str = autoDiscardEvent.code;
        }
        if ((i & 2) != 0) {
            str2 = autoDiscardEvent.detail;
        }
        if ((i & 4) != 0) {
            str3 = autoDiscardEvent.stage;
        }
        if ((i & 8) != 0) {
            str4 = autoDiscardEvent.ackId;
        }
        return autoDiscardEvent.copy(str, str2, str3, str4);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getCode() {
        return this.code;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getDetail() {
        return this.detail;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getStage() {
        return this.stage;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getAckId() {
        return this.ackId;
    }

    public final AutoDiscardEvent copy(String code, String detail, String stage, String ackId) {
        Intrinsics.checkNotNullParameter(code, "code");
        Intrinsics.checkNotNullParameter(detail, "detail");
        Intrinsics.checkNotNullParameter(stage, "stage");
        Intrinsics.checkNotNullParameter(ackId, "ackId");
        return new AutoDiscardEvent(code, detail, stage, ackId);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof AutoDiscardEvent)) {
            return false;
        }
        AutoDiscardEvent autoDiscardEvent = (AutoDiscardEvent) other;
        return Intrinsics.areEqual(this.code, autoDiscardEvent.code) && Intrinsics.areEqual(this.detail, autoDiscardEvent.detail) && Intrinsics.areEqual(this.stage, autoDiscardEvent.stage) && Intrinsics.areEqual(this.ackId, autoDiscardEvent.ackId);
    }

    public int hashCode() {
        return (((((this.code.hashCode() * 31) + this.detail.hashCode()) * 31) + this.stage.hashCode()) * 31) + this.ackId.hashCode();
    }

    public String toString() {
        return "AutoDiscardEvent(code=" + this.code + ", detail=" + this.detail + ", stage=" + this.stage + ", ackId=" + this.ackId + ")";
    }

    public AutoDiscardEvent(String str, String str2, String str3, String str4) {
        Intrinsics.checkNotNullParameter(str, "code");
        Intrinsics.checkNotNullParameter(str2, "detail");
        Intrinsics.checkNotNullParameter(str3, "stage");
        Intrinsics.checkNotNullParameter(str4, "ackId");
        this.code = str;
        this.detail = str2;
        this.stage = str3;
        this.ackId = str4;
    }

    public /* synthetic */ AutoDiscardEvent(String str, String str2, String str3, String str4, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, (i & 2) != 0 ? "" : str2, (i & 4) != 0 ? "" : str3, (i & 8) != 0 ? "" : str4);
    }

    public final String getCode() {
        return this.code;
    }

    public final String getDetail() {
        return this.detail;
    }

    public final String getAckId() {
        return this.ackId;
    }

    public final String getStage() {
        return this.stage;
    }
}
