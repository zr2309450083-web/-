package com.yefeng.majmax.hookprobe.manager;

import kotlin.Metadata;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.FunctionReferenceImpl;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: GitHubSpeedTests.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
/* synthetic */ class GitHubSpeedTests$measure$2 extends FunctionReferenceImpl implements Function2<String, String, String> {
    GitHubSpeedTests$measure$2(Object obj) {
        super(2, obj, GitHubConnection.class, "probeJson", "probeJson$MajsoulHookProbe_arm64Release(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;", 0);
    }

    public final String invoke(String str, String str2) {
        Intrinsics.checkNotNullParameter(str, "p0");
        Intrinsics.checkNotNullParameter(str2, "p1");
        return ((GitHubConnection) this.receiver).probeJson$MajsoulHookProbe_arm64Release(str, str2);
    }
}
