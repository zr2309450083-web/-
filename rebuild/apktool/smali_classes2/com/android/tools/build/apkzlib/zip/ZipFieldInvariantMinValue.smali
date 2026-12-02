.class Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantMinValue;
.super Ljava/lang/Object;
.source "ZipFieldInvariantMinValue.java"

# interfaces
.implements Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariant;


# instance fields
.field private final min:J


# direct methods
.method constructor <init>(J)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-wide p1, p0, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantMinValue;->min:J

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 3

    .line 41
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantMinValue;->min:J

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "Min value "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public isValid(J)Z
    .locals 2

    .line 36
    iget-wide v0, p0, Lcom/android/tools/build/apkzlib/zip/ZipFieldInvariantMinValue;->min:J

    cmp-long p0, p1, v0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
