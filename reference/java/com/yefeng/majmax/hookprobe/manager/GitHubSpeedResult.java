package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: GitHubSpeedTests.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u000f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0081\b\u0018\u00002\u00020\u0001B'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007¢\u0006\u0004\b\b\u0010\tJ\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\rJ\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0007HÆ\u0003J0\u0010\u0014\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007HÆ\u0001¢\u0006\u0002\u0010\u0015J\u0013\u0010\u0016\u001a\u00020\u00172\b\u0010\u0018\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0019\u001a\u00020\u001aHÖ\u0001J\t\u0010\u001b\u001a\u00020\u0007HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\n\n\u0002\u0010\u000e\u001a\u0004\b\f\u0010\rR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010¨\u0006\u001c"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedResult;", "", "source", "Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;", "latencyMs", "", "error", "", "<init>", "(Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;Ljava/lang/Long;Ljava/lang/String;)V", "getSource", "()Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;", "getLatencyMs", "()Ljava/lang/Long;", "Ljava/lang/Long;", "getError", "()Ljava/lang/String;", "component1", "component2", "component3", "copy", "(Lcom/yefeng/majmax/hookprobe/manager/GitHubConnection$Preset;Ljava/lang/Long;Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedResult;", "equals", "", "other", "hashCode", "", "toString", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final /* data */ class GitHubSpeedResult {
    public static final int $stable = 0;
    private final String error;
    private final Long latencyMs;
    private final GitHubConnection.Preset source;

    public static /* synthetic */ GitHubSpeedResult copy$default(GitHubSpeedResult gitHubSpeedResult, GitHubConnection.Preset preset, Long l, String str, int i, Object obj) {
        if ((i & 1) != 0) {
            preset = gitHubSpeedResult.source;
        }
        if ((i & 2) != 0) {
            l = gitHubSpeedResult.latencyMs;
        }
        if ((i & 4) != 0) {
            str = gitHubSpeedResult.error;
        }
        return gitHubSpeedResult.copy(preset, l, str);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final GitHubConnection.Preset getSource() {
        return this.source;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final Long getLatencyMs() {
        return this.latencyMs;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getError() {
        return this.error;
    }

    public final GitHubSpeedResult copy(GitHubConnection.Preset source, Long latencyMs, String error) {
        Intrinsics.checkNotNullParameter(source, "source");
        return new GitHubSpeedResult(source, latencyMs, error);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof GitHubSpeedResult)) {
            return false;
        }
        GitHubSpeedResult gitHubSpeedResult = (GitHubSpeedResult) other;
        return Intrinsics.areEqual(this.source, gitHubSpeedResult.source) && Intrinsics.areEqual(this.latencyMs, gitHubSpeedResult.latencyMs) && Intrinsics.areEqual(this.error, gitHubSpeedResult.error);
    }

    public int hashCode() {
        int iHashCode = this.source.hashCode() * 31;
        Long l = this.latencyMs;
        int iHashCode2 = (iHashCode + (l == null ? 0 : l.hashCode())) * 31;
        String str = this.error;
        return iHashCode2 + (str != null ? str.hashCode() : 0);
    }

    public String toString() {
        return "GitHubSpeedResult(source=" + this.source + ", latencyMs=" + this.latencyMs + ", error=" + this.error + ")";
    }

    public GitHubSpeedResult(GitHubConnection.Preset preset, Long l, String str) {
        Intrinsics.checkNotNullParameter(preset, "source");
        this.source = preset;
        this.latencyMs = l;
        this.error = str;
    }

    public /* synthetic */ GitHubSpeedResult(GitHubConnection.Preset preset, Long l, String str, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(preset, (i & 2) != 0 ? null : l, (i & 4) != 0 ? null : str);
    }

    public final String getError() {
        return this.error;
    }

    public final Long getLatencyMs() {
        return this.latencyMs;
    }

    public final GitHubConnection.Preset getSource() {
        return this.source;
    }
}
