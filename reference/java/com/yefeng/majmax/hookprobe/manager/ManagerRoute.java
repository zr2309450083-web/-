package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ManagerNavigation.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0007\n\u0002\u0010\u000e\n\u0002\b\b\n\u0002\u0010\b\n\u0002\b\u0002\b\u0081\b\u0018\u00002\u00020\u0001B\u0019\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\u0012\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u0013\u001a\u00020\u00052\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001J\t\u0010\u0017\u001a\u00020\rHÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\f\u001a\u00020\r8F¢\u0006\u0006\u001a\u0004\b\u000e\u0010\u000f¨\u0006\u0018"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;", "", "destination", "Lcom/yefeng/majmax/hookprobe/manager/Destination;", "embed", "", "<init>", "(Lcom/yefeng/majmax/hookprobe/manager/Destination;Z)V", "getDestination", "()Lcom/yefeng/majmax/hookprobe/manager/Destination;", "getEmbed", "()Z", "stateKey", "", "getStateKey", "()Ljava/lang/String;", "component1", "component2", "copy", "equals", "other", "hashCode", "", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final /* data */ class ManagerRoute {
    public static final int $stable = 0;
    private final Destination destination;
    private final boolean embed;

    public static /* synthetic */ ManagerRoute copy$default(ManagerRoute managerRoute, Destination destination, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            destination = managerRoute.destination;
        }
        if ((i & 2) != 0) {
            z = managerRoute.embed;
        }
        return managerRoute.copy(destination, z);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final Destination getDestination() {
        return this.destination;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final boolean getEmbed() {
        return this.embed;
    }

    public final ManagerRoute copy(Destination destination, boolean embed) {
        Intrinsics.checkNotNullParameter(destination, "destination");
        return new ManagerRoute(destination, embed);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof ManagerRoute)) {
            return false;
        }
        ManagerRoute managerRoute = (ManagerRoute) other;
        return this.destination == managerRoute.destination && this.embed == managerRoute.embed;
    }

    public int hashCode() {
        return (this.destination.hashCode() * 31) + Boolean.hashCode(this.embed);
    }

    public String toString() {
        return "ManagerRoute(destination=" + this.destination + ", embed=" + this.embed + ")";
    }

    public ManagerRoute(Destination destination, boolean z) {
        Intrinsics.checkNotNullParameter(destination, "destination");
        this.destination = destination;
        this.embed = z;
    }

    public /* synthetic */ ManagerRoute(Destination destination, boolean z, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(destination, (i & 2) != 0 ? false : z);
    }

    public final Destination getDestination() {
        return this.destination;
    }

    public final boolean getEmbed() {
        return this.embed;
    }

    public final String getStateKey() {
        return (this.destination == Destination.Settings && this.embed) ? "Settings/Embed" : this.destination.name();
    }
}
