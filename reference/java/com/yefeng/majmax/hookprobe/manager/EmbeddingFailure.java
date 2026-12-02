package com.yefeng.majmax.hookprobe.manager;

import java.io.IOException;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ModuleEmbedding.kt */
/* JADX INFO: loaded from: classes2.dex (local path removed) */
@Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0003\n\u0002\b\u0005\b\u0001\u0018\u00002\u00020\u0001B\u001b\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\u0004\b\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\t¨\u0006\n"}, d2 = {"Lcom/yefeng/majmax/hookprobe/manager/EmbeddingFailure;", "Ljava/io/IOException;", "code", "", "cause", "", "<init>", "(Ljava/lang/String;Ljava/lang/Throwable;)V", "getCode", "()Ljava/lang/String;", "MajsoulHookProbe_arm64Release"}, k = 1, mv = {2, 0, 0}, xi = 48)
public final class EmbeddingFailure extends IOException {
    public static final int $stable = 0;
    private final String code;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public EmbeddingFailure(String str, Throwable th) {
        super(str, th);
        Intrinsics.checkNotNullParameter(str, "code");
        this.code = str;
    }

    public /* synthetic */ EmbeddingFailure(String str, Throwable th, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, (i & 2) != 0 ? null : th);
    }

    public final String getCode() {
        return this.code;
    }
}
