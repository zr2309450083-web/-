.class public Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorageFactory;
.super Ljava/lang/Object;
.source "InMemoryByteStorageFactory.java"

# interfaces
.implements Lcom/android/tools/build/apkzlib/bytestorage/ByteStorageFactory;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public create()Lcom/android/tools/build/apkzlib/bytestorage/ByteStorage;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 13
    new-instance p0, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/bytestorage/InMemoryByteStorage;-><init>()V

    return-object p0
.end method
