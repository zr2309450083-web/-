.class public final synthetic Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field public final synthetic f$0:Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;

.field public final synthetic f$1:Ljava/io/InputStream;


# direct methods
.method public synthetic constructor <init>(Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;Ljava/io/InputStream;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource$$ExternalSyntheticLambda0;->f$0:Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;

    iput-object p2, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource$$ExternalSyntheticLambda0;->f$1:Ljava/io/InputStream;

    return-void
.end method


# virtual methods
.method public final close()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource$$ExternalSyntheticLambda0;->f$0:Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource$$ExternalSyntheticLambda0;->f$1:Ljava/io/InputStream;

    invoke-static {v0, p0}, Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateCloseableByteSource;->lambda$switchSource$0(Lcom/android/tools/build/apkzlib/bytestorage/SwitchableDelegateInputStream;Ljava/io/InputStream;)V

    return-void
.end method
