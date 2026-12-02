.class public interface abstract Lcom/android/tools/build/apkzlib/zip/VerifyLog;
.super Ljava/lang/Object;
.source "VerifyLog.java"


# virtual methods
.method public abstract getLogs()Lcom/google/common/collect/ImmutableList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/common/collect/ImmutableList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract log(Ljava/lang/String;)V
.end method

.method public varargs verify(ZLjava/lang/String;[Ljava/lang/Object;)V
    .locals 0

    if-nez p1, :cond_0

    .line 51
    invoke-static {p2, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/tools/build/apkzlib/zip/VerifyLog;->log(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
