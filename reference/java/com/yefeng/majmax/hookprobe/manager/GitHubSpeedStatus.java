package com.yefeng.majmax.hookprobe.manager;

import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: GitHubSpeedTests.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\t\n\u0002\b\u0019\n\u0002\u0010\b\n\u0002\b\u0002\b\u0081\b\u0018\u00002\u00020\u0001BU\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u000e\b\u0002\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005\u0012\b\b\u0002\u0010\u0007\u001a\u00020\b\u0012\b\b\u0002\u0010\t\u001a\u00020\u0003\u0012\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\b\u0012\b\b\u0002\u0010\u000b\u001a\u00020\f\u0012\b\b\u0002\u0010\r\u001a\u00020\f¢\u0006\u0004\b\u000e\u0010\u000fJ\t\u0010\u001b\u001a\u00020\u0003HÆ\u0003J\u000f\u0010\u001c\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005HÆ\u0003J\t\u0010\u001d\u001a\u00020\bHÆ\u0003J\t\u0010\u001e\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u001f\u001a\u0004\u0018\u00010\bHÆ\u0003J\t\u0010 \u001a\u00020\fHÆ\u0003J\t\u0010!\u001a\u00020\fHÆ\u0003JW\u0010\"\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u000e\b\u0002\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u00052\b\b\u0002\u0010\u0007\u001a\u00020\b2\b\b\u0002\u0010\t\u001a\u00020\u00032\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\b2\b\b\u0002\u0010\u000b\u001a\u00020\f2\b\b\u0002\u0010\r\u001a\u00020\fHÆ\u0001J\u0013\u0010#\u001a\u00020\u00032\b\u0010$\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010%\u001a\u00020&HÖ\u0001J\t\u0010'\u001a\u00020\bHÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0017\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u0011\u0010\t\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0011R\u0013\u0010\n\u001a\u0004\u0018\u00010\b¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0015R\u0011\u0010\u000b\u001a\u00020\f¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0019R\u0011\u0010\r\u001a\u00020\f¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0019¨\u0006("}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedStatus;", "", "testing", "", "results", "", "Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedResult;", "message", "", "failed", "winner", "completedAt", "", "cooldownUntil", "<init>", "(ZLjava/util/List;Ljava/lang/String;ZLjava/lang/String;JJ)V", "getTesting", "()Z", "getResults", "()Ljava/util/List;", "getMessage", "()Ljava/lang/String;", "getFailed", "getWinner", "getCompletedAt", "()J", "getCooldownUntil", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "copy", "equals", "other", "hashCode", "", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final /* data */ class GitHubSpeedStatus {
    public static final int $stable = 8;
    private final long completedAt;
    private final long cooldownUntil;
    private final boolean failed;
    private final String message;
    private final List<GitHubSpeedResult> results;
    private final boolean testing;
    private final String winner;

    public GitHubSpeedStatus() {
        this(false, null, null, false, null, 0L, 0L, 127, null);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final boolean getTesting() {
        return this.testing;
    }

    public final List<GitHubSpeedResult> component2() {
        return this.results;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getMessage() {
        return this.message;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final boolean getFailed() {
        return this.failed;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getWinner() {
        return this.winner;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final long getCompletedAt() {
        return this.completedAt;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final long getCooldownUntil() {
        return this.cooldownUntil;
    }

    public final GitHubSpeedStatus copy(boolean testing, List<GitHubSpeedResult> results, String message, boolean failed, String winner, long completedAt, long cooldownUntil) {
        Intrinsics.checkNotNullParameter(results, "results");
        Intrinsics.checkNotNullParameter(message, "message");
        return new GitHubSpeedStatus(testing, results, message, failed, winner, completedAt, cooldownUntil);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof GitHubSpeedStatus)) {
            return false;
        }
        GitHubSpeedStatus gitHubSpeedStatus = (GitHubSpeedStatus) other;
        return this.testing == gitHubSpeedStatus.testing && Intrinsics.areEqual(this.results, gitHubSpeedStatus.results) && Intrinsics.areEqual(this.message, gitHubSpeedStatus.message) && this.failed == gitHubSpeedStatus.failed && Intrinsics.areEqual(this.winner, gitHubSpeedStatus.winner) && this.completedAt == gitHubSpeedStatus.completedAt && this.cooldownUntil == gitHubSpeedStatus.cooldownUntil;
    }

    public int hashCode() {
        int iHashCode = ((((((Boolean.hashCode(this.testing) * 31) + this.results.hashCode()) * 31) + this.message.hashCode()) * 31) + Boolean.hashCode(this.failed)) * 31;
        String str = this.winner;
        return ((((iHashCode + (str == null ? 0 : str.hashCode())) * 31) + Long.hashCode(this.completedAt)) * 31) + Long.hashCode(this.cooldownUntil);
    }

    public String toString() {
        return "GitHubSpeedStatus(testing=" + this.testing + ", results=" + this.results + ", message=" + this.message + ", failed=" + this.failed + ", winner=" + this.winner + ", completedAt=" + this.completedAt + ", cooldownUntil=" + this.cooldownUntil + ")";
    }

    public GitHubSpeedStatus(boolean z, List<GitHubSpeedResult> list, String str, boolean z2, String str2, long j, long j2) {
        Intrinsics.checkNotNullParameter(list, "results");
        Intrinsics.checkNotNullParameter(str, "message");
        this.testing = z;
        this.results = list;
        this.message = str;
        this.failed = z2;
        this.winner = str2;
        this.completedAt = j;
        this.cooldownUntil = j2;
    }

    public /* synthetic */ GitHubSpeedStatus(boolean z, List list, String str, boolean z2, String str2, long j, long j2, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? false : z, (i & 2) != 0 ? CollectionsKt.emptyList() : list, (i & 4) != 0 ? "" : str, (i & 8) != 0 ? false : z2, (i & 16) != 0 ? null : str2, (i & 32) != 0 ? 0L : j, (i & 64) != 0 ? 0L : j2);
    }

    public final List<GitHubSpeedResult> getResults() {
        return this.results;
    }

    public final boolean getTesting() {
        return this.testing;
    }

    public final boolean getFailed() {
        return this.failed;
    }

    public final String getMessage() {
        return this.message;
    }

    public final String getWinner() {
        return this.winner;
    }

    public final long getCompletedAt() {
        return this.completedAt;
    }

    public final long getCooldownUntil() {
        return this.cooldownUntil;
    }
}
