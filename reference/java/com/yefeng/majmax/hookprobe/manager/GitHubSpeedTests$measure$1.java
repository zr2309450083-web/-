package com.yefeng.majmax.hookprobe.manager;

import android.os.SystemClock;
import kotlin.Metadata;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.FunctionReferenceImpl;

/* JADX INFO: compiled from: GitHubSpeedTests.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(k = 3, mv = {2, 0, 0}, xi = 48)
/* synthetic */ class GitHubSpeedTests$measure$1 extends FunctionReferenceImpl implements Function0<Long> {
    public static final GitHubSpeedTests$measure$1 INSTANCE = new GitHubSpeedTests$measure$1();

    GitHubSpeedTests$measure$1() {
        super(0, SystemClock.class, "elapsedRealtime", "elapsedRealtime()J", 0);
    }

    /* JADX INFO: renamed from: invoke, reason: merged with bridge method [inline-methods] */
    public final Long m3517invoke() {
        return Long.valueOf(SystemClock.elapsedRealtime());
    }
}
