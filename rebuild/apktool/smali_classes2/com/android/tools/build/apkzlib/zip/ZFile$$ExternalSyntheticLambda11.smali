.class public final synthetic Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/tools/build/apkzlib/utils/IOExceptionFunction;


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
    check-cast p1, Lcom/android/tools/build/apkzlib/zip/ZFileExtension;

    invoke-static {p1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->lambda$update$2(Lcom/android/tools/build/apkzlib/zip/ZFileExtension;)Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;

    move-result-object p0

    return-object p0
.end method
