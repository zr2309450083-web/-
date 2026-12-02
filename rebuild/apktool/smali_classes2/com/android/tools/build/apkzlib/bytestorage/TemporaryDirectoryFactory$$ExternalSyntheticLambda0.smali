.class public final synthetic Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryFactory$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryFactory;


# instance fields
.field public final synthetic f$0:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryFactory$$ExternalSyntheticLambda0;->f$0:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final make()Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryFactory$$ExternalSyntheticLambda0;->f$0:Ljava/io/File;

    invoke-static {p0}, Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectoryFactory;->lambda$fixed$0(Ljava/io/File;)Lcom/android/tools/build/apkzlib/bytestorage/TemporaryDirectory;

    move-result-object p0

    return-object p0
.end method
