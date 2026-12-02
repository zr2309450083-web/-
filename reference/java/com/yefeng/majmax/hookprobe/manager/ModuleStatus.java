package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u000f\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B#\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0003¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u000f\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J)\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00032\b\u0010\u0013\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001J\t\u0010\u0016\u001a\u00020\u0017HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\n¨\u0006\u0018"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/ModuleStatus;", "", "diagnosticAvailable", "", "lastEvent", "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;", "loading", "<init>", "(ZLcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;Z)V", "getDiagnosticAvailable", "()Z", "getLastEvent", "()Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;", "getLoading", "component1", "component2", "component3", "copy", "equals", "other", "hashCode", "", "toString", "", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
final /* data */ class ModuleStatus {
    private final boolean diagnosticAvailable;
    private final DiagnosticRecord lastEvent;
    private final boolean loading;

    public static /* synthetic */ ModuleStatus copy$default(ModuleStatus moduleStatus, boolean z, DiagnosticRecord diagnosticRecord, boolean z2, int i, Object obj) {
        if ((i & 1) != 0) {
            z = moduleStatus.diagnosticAvailable;
        }
        if ((i & 2) != 0) {
            diagnosticRecord = moduleStatus.lastEvent;
        }
        if ((i & 4) != 0) {
            z2 = moduleStatus.loading;
        }
        return moduleStatus.copy(z, diagnosticRecord, z2);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final boolean getDiagnosticAvailable() {
        return this.diagnosticAvailable;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final DiagnosticRecord getLastEvent() {
        return this.lastEvent;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final boolean getLoading() {
        return this.loading;
    }

    public final ModuleStatus copy(boolean diagnosticAvailable, DiagnosticRecord lastEvent, boolean loading) {
        return new ModuleStatus(diagnosticAvailable, lastEvent, loading);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof ModuleStatus)) {
            return false;
        }
        ModuleStatus moduleStatus = (ModuleStatus) other;
        return this.diagnosticAvailable == moduleStatus.diagnosticAvailable && Intrinsics.areEqual(this.lastEvent, moduleStatus.lastEvent) && this.loading == moduleStatus.loading;
    }

    public int hashCode() {
        int iHashCode = Boolean.hashCode(this.diagnosticAvailable) * 31;
        DiagnosticRecord diagnosticRecord = this.lastEvent;
        return ((iHashCode + (diagnosticRecord == null ? 0 : diagnosticRecord.hashCode())) * 31) + Boolean.hashCode(this.loading);
    }

    public String toString() {
        return "ModuleStatus(diagnosticAvailable=" + this.diagnosticAvailable + ", lastEvent=" + this.lastEvent + ", loading=" + this.loading + ")";
    }

    public ModuleStatus(boolean z, DiagnosticRecord diagnosticRecord, boolean z2) {
        this.diagnosticAvailable = z;
        this.lastEvent = diagnosticRecord;
        this.loading = z2;
    }

    public /* synthetic */ ModuleStatus(boolean z, DiagnosticRecord diagnosticRecord, boolean z2, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(z, diagnosticRecord, (i & 4) != 0 ? false : z2);
    }

    public final boolean getDiagnosticAvailable() {
        return this.diagnosticAvailable;
    }

    public final DiagnosticRecord getLastEvent() {
        return this.lastEvent;
    }

    public final boolean getLoading() {
        return this.loading;
    }
}
