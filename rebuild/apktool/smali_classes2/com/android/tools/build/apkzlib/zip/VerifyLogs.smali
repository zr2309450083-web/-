.class final Lcom/android/tools/build/apkzlib/zip/VerifyLogs;
.super Ljava/lang/Object;
.source "VerifyLogs.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static devNull()Lcom/android/tools/build/apkzlib/zip/VerifyLog;
    .locals 1

    .line 34
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/VerifyLogs$1;

    invoke-direct {v0}, Lcom/android/tools/build/apkzlib/zip/VerifyLogs$1;-><init>()V

    return-object v0
.end method

.method static unlimited()Lcom/android/tools/build/apkzlib/zip/VerifyLog;
    .locals 1

    .line 51
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/VerifyLogs$2;

    invoke-direct {v0}, Lcom/android/tools/build/apkzlib/zip/VerifyLogs$2;-><init>()V

    return-object v0
.end method
