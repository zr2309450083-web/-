.class public interface abstract Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;
.super Ljava/lang/Object;
.source "IOExceptionRunnable.java"


# direct methods
.method public static asRunnable(Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;)Ljava/lang/Runnable;
    .locals 1

    .line 37
    new-instance v0, Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable$$ExternalSyntheticLambda0;-><init>(Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;)V

    return-object v0
.end method

.method public static synthetic lambda$asRunnable$0(Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;)V
    .locals 1

    .line 39
    :try_start_0
    invoke-interface {p0}, Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;->run()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 41
    new-instance v0, Lcom/android/tools/build/apkzlib/utils/IOExceptionWrapper;

    invoke-direct {v0, p0}, Lcom/android/tools/build/apkzlib/utils/IOExceptionWrapper;-><init>(Ljava/io/IOException;)V

    throw v0
.end method


# virtual methods
.method public abstract run()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
