.class public final synthetic Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/google/common/base/Function;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    check-cast p1, Lcom/android/tools/build/apkzlib/zip/CompressionResult;

    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/CompressionResult;->getSource()Lcom/android/tools/build/apkzlib/zip/utils/CloseableByteSource;

    move-result-object p0

    return-object p0
.end method
