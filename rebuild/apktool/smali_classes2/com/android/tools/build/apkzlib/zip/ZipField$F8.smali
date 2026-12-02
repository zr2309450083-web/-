.class Lcom/android/tools/build/apkzlib/zip/ZipField$F8;
.super Lcom/android/tools/build/apkzlib/zip/ZipField;
.source "ZipField.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/build/apkzlib/zip/ZipField;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "F8"
.end annotation


# direct methods
.method constructor <init>(IJLjava/lang/String;)V
    .locals 6

    const/16 v2, 0x8

    move-object v0, p0

    move v1, p1

    move-wide v3, p2

    move-object v5, p4

    .line 393
    invoke-direct/range {v0 .. v5}, Lcom/android/tools/build/apkzlib/zip/ZipField;-><init>(IIJLjava/lang/String;)V

    return-void
.end method

.method varargs constructor <init>(ILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V
    .locals 1

    const/16 v0, 0x8

    .line 382
    invoke-direct {p0, p1, v0, p2, p3}, Lcom/android/tools/build/apkzlib/zip/ZipField;-><init>(IILjava/lang/String;[Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;)V

    return-void
.end method
