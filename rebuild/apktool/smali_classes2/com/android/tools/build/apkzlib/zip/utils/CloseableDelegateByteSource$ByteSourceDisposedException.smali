.class Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource$ByteSourceDisposedException;
.super Ljava/lang/RuntimeException;
.source "CloseableDelegateByteSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ByteSourceDisposedException"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 154
    const-string v0, "Byte source was created by a ByteTracker and is now disposed. If you see this message, then there is a bug."

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/utils/CloseableDelegateByteSource$ByteSourceDisposedException;-><init>()V

    return-void
.end method
