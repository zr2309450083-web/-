.class public interface abstract Lcom/android/tools/build/apkzlib/utils/IOExceptionFunction;
.super Ljava/lang/Object;
.source "IOExceptionFunction.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<F:",
        "Ljava/lang/Object;",
        "T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# direct methods
.method public static asFunction(Lcom/android/tools/build/apkzlib/utils/IOExceptionFunction;)Lcom/google/common/base/Function;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<F:",
            "Ljava/lang/Object;",
            "T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/android/tools/build/apkzlib/utils/IOExceptionFunction<",
            "TF;TT;>;)",
            "Lcom/google/common/base/Function<",
            "TF;TT;>;"
        }
    .end annotation

    .line 41
    new-instance v0, Lcom/android/tools/build/apkzlib/utils/IOExceptionFunction$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/tools/build/apkzlib/utils/IOExceptionFunction$$ExternalSyntheticLambda0;-><init>(Lcom/android/tools/build/apkzlib/utils/IOExceptionFunction;)V

    return-object v0
.end method

.method public static synthetic lambda$asFunction$0(Lcom/android/tools/build/apkzlib/utils/IOExceptionFunction;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 43
    :try_start_0
    invoke-interface {p0, p1}, Lcom/android/tools/build/apkzlib/utils/IOExceptionFunction;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 45
    new-instance p1, Lcom/android/tools/build/apkzlib/utils/IOExceptionWrapper;

    invoke-direct {p1, p0}, Lcom/android/tools/build/apkzlib/utils/IOExceptionWrapper;-><init>(Ljava/io/IOException;)V

    throw p1
.end method


# virtual methods
.method public abstract apply(Ljava/lang/Object;)Ljava/lang/Object;
    .param p1    # Ljava/lang/Object;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TF;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end method
