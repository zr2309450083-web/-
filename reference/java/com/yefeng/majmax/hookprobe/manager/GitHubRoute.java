package com.yefeng.majmax.hookprobe.manager;

import com.android.tools.build.apkzlib.zip.ZFile;
import com.google.common.net.HttpHeaders;
import java.net.URI;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: GitHubConnection.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0007\n\u0002\u0010 \n\u0002\b\u0007\n\u0002\u0010\b\n\u0002\b\u0003\b\u0081\b\u0018\u0000 \u00172\u00020\u0001:\u0001\u0017B\u001b\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\u0014\u0010\f\u001a\b\u0012\u0004\u0012\u00020\u00050\r2\u0006\u0010\u000e\u001a\u00020\u0005J\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00032\b\u0010\u0013\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001J\t\u0010\u0016\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0018"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/GitHubRoute;", "", "accelerated", "", "prefix", "", "<init>", "(ZLjava/lang/String;)V", "getAccelerated", "()Z", "getPrefix", "()Ljava/lang/String;", "urls", "", HttpHeaders.ReferrerPolicyValues.ORIGIN, "component1", "component2", "copy", "equals", "other", "hashCode", "", "toString", "Companion", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final /* data */ class GitHubRoute {
    public static final int $stable = 0;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private final boolean accelerated;
    private final String prefix;

    /* JADX WARN: Illegal instructions before constructor call */
    public GitHubRoute() {
        String str = null;
        this(false, str, 3, str);
    }

    public static /* synthetic */ GitHubRoute copy$default(GitHubRoute gitHubRoute, boolean z, String str, int i, Object obj) {
        if ((i & 1) != 0) {
            z = gitHubRoute.accelerated;
        }
        if ((i & 2) != 0) {
            str = gitHubRoute.prefix;
        }
        return gitHubRoute.copy(z, str);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final boolean getAccelerated() {
        return this.accelerated;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getPrefix() {
        return this.prefix;
    }

    public final GitHubRoute copy(boolean accelerated, String prefix) {
        Intrinsics.checkNotNullParameter(prefix, "prefix");
        return new GitHubRoute(accelerated, prefix);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof GitHubRoute)) {
            return false;
        }
        GitHubRoute gitHubRoute = (GitHubRoute) other;
        return this.accelerated == gitHubRoute.accelerated && Intrinsics.areEqual(this.prefix, gitHubRoute.prefix);
    }

    public int hashCode() {
        return (Boolean.hashCode(this.accelerated) * 31) + this.prefix.hashCode();
    }

    public String toString() {
        return "GitHubRoute(accelerated=" + this.accelerated + ", prefix=" + this.prefix + ")";
    }

    public GitHubRoute(boolean z, String str) {
        Intrinsics.checkNotNullParameter(str, "prefix");
        this.accelerated = z;
        this.prefix = str;
    }

    public /* synthetic */ GitHubRoute(boolean z, String str, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? false : z, (i & 2) != 0 ? "" : str);
    }

    public final boolean getAccelerated() {
        return this.accelerated;
    }

    public final String getPrefix() {
        return this.prefix;
    }

    public final List<String> urls(String origin) {
        Intrinsics.checkNotNullParameter(origin, HttpHeaders.ReferrerPolicyValues.ORIGIN);
        if (GitHubConnection.INSTANCE.isOrigin(origin)) {
            return this.accelerated ? CollectionsKt.listOf(new String[]{INSTANCE.validatePrefix(this.prefix) + origin, origin}) : CollectionsKt.listOf(origin);
        }
        throw new IllegalArgumentException("不是受支持的 GitHub 地址".toString());
    }

    /* JADX INFO: compiled from: GitHubConnection.kt */
    @Metadata(d1 = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0005¨\u0006\u0007"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/GitHubRoute$Companion;", "", "<init>", "()V", "validatePrefix", "", "value", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final String validatePrefix(String value) {
            String host;
            int port;
            Intrinsics.checkNotNullParameter(value, "value");
            URI uri = new URI(StringsKt.trim(value).toString());
            if (!Intrinsics.areEqual(uri.getScheme(), "https") || (host = uri.getHost()) == null || StringsKt.isBlank(host) || uri.getRawUserInfo() != null || uri.getRawQuery() != null || uri.getRawFragment() != null || -1 > (port = uri.getPort()) || port >= 65536 || uri.getPort() == 0) {
                throw new IllegalArgumentException("加速地址需为不含账号、查询参数或片段的 HTTPS 地址".toString());
            }
            String aSCIIString = uri.toASCIIString();
            Intrinsics.checkNotNullExpressionValue(aSCIIString, "toASCIIString(...)");
            return StringsKt.trimEnd(aSCIIString, new char[]{ZFile.SEPARATOR}) + "/";
        }
    }
}
