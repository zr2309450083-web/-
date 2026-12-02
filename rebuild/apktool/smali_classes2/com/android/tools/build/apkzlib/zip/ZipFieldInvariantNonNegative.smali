.class Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantNonNegative;
.super Ljava/lang/Object;
.source "ZipFieldInvariantNonNegative.java"

# interfaces
.implements Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 0

    .line 29
    const-string p0, "Is positive"

    return-object p0
.end method

.method public isValid(J)Z
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long p0, p1, v0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
