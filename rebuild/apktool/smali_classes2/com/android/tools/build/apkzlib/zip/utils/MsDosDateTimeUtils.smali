.class public Lcom/android/tools/build/apkzlib/zip/utils/MsDosDateTimeUtils;
.super Ljava/lang/Object;
.source "MsDosDateTimeUtils.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static packCurrentDate()I
    .locals 2

    .line 103
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/android/tools/build/apkzlib/zip/utils/MsDosDateTimeUtils;->packDate(J)I

    move-result v0

    return v0
.end method

.method public static packCurrentTime()I
    .locals 2

    .line 59
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/android/tools/build/apkzlib/zip/utils/MsDosDateTimeUtils;->packTime(J)I

    move-result v0

    return v0
.end method

.method public static packDate(J)I
    .locals 4

    .line 69
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 70
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    const/4 p0, 0x5

    .line 76
    invoke-virtual {v0, p0}, Ljava/util/Calendar;->get(I)I

    move-result p1

    const/4 v1, 0x2

    .line 77
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    .line 83
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    add-int/lit16 v0, v0, -0x7bc

    if-ltz v0, :cond_0

    const/16 v3, 0x80

    if-ge v0, v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 84
    :goto_0
    invoke-static {v2}, Lcom/google/common/base/Verify;->verify(Z)V

    shl-int/lit8 v0, v0, 0x9

    shl-int/lit8 p0, v1, 0x5

    or-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method

.method public static packTime(J)I
    .locals 2

    .line 35
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 36
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    const/16 p0, 0xd

    .line 38
    invoke-virtual {v0, p0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    const/16 p1, 0xc

    .line 39
    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    const/16 v1, 0xb

    .line 40
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    shl-int/2addr v0, v1

    shl-int/lit8 p1, p1, 0x5

    or-int/2addr p1, v0

    .line 50
    div-int/lit8 p0, p0, 0x2

    or-int/2addr p0, p1

    return p0
.end method
