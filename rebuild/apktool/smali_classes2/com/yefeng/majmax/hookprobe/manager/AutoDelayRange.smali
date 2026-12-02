.class public final Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;
.super Ljava/lang/Object;
.source "AutoDelaySettings.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAutoDelaySettings.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AutoDelaySettings.kt\ncom/yefeng/majmax/hookprobe/manager/AutoDelayRange\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,33:1\n1#2:34\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\n\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0008\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0081\u0008\u0018\u00002\u00020\u0001B\u001b\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u000e\u0010\n\u001a\u00020\u00002\u0006\u0010\u000b\u001a\u00020\u0003J\u000e\u0010\u000c\u001a\u00020\u00002\u0006\u0010\u000b\u001a\u00020\u0003J\u0006\u0010\r\u001a\u00020\u000eJ\u000e\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0003J\t\u0010\u0015\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\u001d\u0010\u0017\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u0018\u001a\u00020\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001b\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u001c\u001a\u00020\u0010H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0008R\u0011\u0010\u0012\u001a\u00020\u00108F\u00a2\u0006\u0006\u001a\u0004\u0008\u0013\u0010\u0014\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;",
        "",
        "minTenths",
        "",
        "maxTenths",
        "<init>",
        "(II)V",
        "getMinTenths",
        "()I",
        "getMaxTenths",
        "withMinimum",
        "value",
        "withMaximum",
        "randomDelayMs",
        "",
        "seconds",
        "",
        "tenths",
        "label",
        "getLabel",
        "()Ljava/lang/String;",
        "component1",
        "component2",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
        "MajsoulHookProbe_arm64Release"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I


# instance fields
.field private final maxTenths:I

.field private final minTenths:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x3

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, v2, v2, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;-><init>(IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->minTenths:I

    iput p2, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->maxTenths:I

    if-ltz p1, :cond_0

    const/16 p0, 0x33

    if-ge p1, p0, :cond_0

    if-gt p1, p2, :cond_0

    if-ge p2, p0, :cond_0

    return-void

    .line 9
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Failed requirement."

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public synthetic constructor <init>(IIILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    const/16 p1, 0x14

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    const/16 p2, 0x32

    .line 8
    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;-><init>(II)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;IIILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->minTenths:I

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget p2, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->maxTenths:I

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->copy(II)Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->minTenths:I

    return p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->maxTenths:I

    return p0
.end method

.method public final copy(II)Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;
    .locals 0

    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;

    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;-><init>(II)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->minTenths:I

    iget v3, p1, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->minTenths:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->maxTenths:I

    iget p1, p1, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->maxTenths:I

    if-eq p0, p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getLabel()Ljava/lang/String;
    .locals 2

    .line 16
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->minTenths:I

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->maxTenths:I

    if-ne v0, v1, :cond_0

    invoke-virtual {p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->seconds(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \u79d2\uff08\u56fa\u5b9a\uff09"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 17
    :cond_0
    invoke-virtual {p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->seconds(I)Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->maxTenths:I

    invoke-virtual {p0, v1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->seconds(I)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u2013"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \u79d2\uff08\u968f\u673a\uff09"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public final getMaxTenths()I
    .locals 0

    .line 8
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->maxTenths:I

    return p0
.end method

.method public final getMinTenths()I
    .locals 0

    .line 8
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->minTenths:I

    return p0
.end method

.method public hashCode()I
    .locals 1

    iget v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->minTenths:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->maxTenths:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public final randomDelayMs()J
    .locals 8

    .line 13
    iget v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->minTenths:I

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->maxTenths:I

    const-wide/16 v2, 0x64

    if-ne v0, v1, :cond_0

    int-to-long v0, v0

    mul-long/2addr v0, v2

    goto :goto_0

    .line 14
    :cond_0
    invoke-static {}, Ljava/util/concurrent/ThreadLocalRandom;->current()Ljava/util/concurrent/ThreadLocalRandom;

    move-result-object v0

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->minTenths:I

    int-to-long v4, v1

    mul-long/2addr v4, v2

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->maxTenths:I

    int-to-long v6, p0

    mul-long/2addr v6, v2

    const-wide/16 v1, 0x1

    add-long/2addr v6, v1

    invoke-virtual {v0, v4, v5, v6, v7}, Ljava/util/concurrent/ThreadLocalRandom;->nextLong(JJ)J

    move-result-wide v0

    :goto_0
    return-wide v0
.end method

.method public final seconds(I)Ljava/lang/String;
    .locals 4

    .line 15
    sget-object p0, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    int-to-double v0, p1

    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string v0, "%.1f"

    invoke-static {p0, v0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "format(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->minTenths:I

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->maxTenths:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AutoDelayRange(minTenths="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", maxTenths="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final withMaximum(I)Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;
    .locals 2

    const/4 v0, 0x0

    const/16 v1, 0x32

    .line 12
    invoke-static {p1, v0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p1

    iget v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->minTenths:I

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {p0, v0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->copy(II)Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;

    move-result-object p0

    return-object p0
.end method

.method public final withMinimum(I)Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;
    .locals 2

    const/4 v0, 0x0

    const/16 v1, 0x32

    .line 11
    invoke-static {p1, v0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p1

    iget v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->maxTenths:I

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->copy(II)Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;

    move-result-object p0

    return-object p0
.end method
