.class public final Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;
.super Ljava/lang/Object;
.source "AutoDiscardController.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AckTally"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\r\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0081\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\t\u0010\u000c\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\r\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000e\u001a\u00020\u0003H\u00c6\u0003J\'\u0010\u000f\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u0010\u001a\u00020\u00112\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0013\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u0014\u001a\u00020\u0015H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\t\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;",
        "",
        "seen",
        "",
        "folded",
        "written",
        "<init>",
        "(III)V",
        "getSeen",
        "()I",
        "getFolded",
        "getWritten",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
        "",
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
.field private final folded:I

.field private final seen:I

.field private final written:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(III)V
    .locals 0

    .line 309
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;->seen:I

    iput p2, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;->folded:I

    iput p3, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;->written:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;IIIILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;->seen:I

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget p2, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;->folded:I

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget p3, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;->written:I

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;->copy(III)Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;->seen:I

    return p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;->folded:I

    return p0
.end method

.method public final component3()I
    .locals 0

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;->written:I

    return p0
.end method

.method public final copy(III)Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;
    .locals 0

    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;

    invoke-direct {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;-><init>(III)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;->seen:I

    iget v3, p1, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;->seen:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;->folded:I

    iget v3, p1, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;->folded:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;->written:I

    iget p1, p1, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;->written:I

    if-eq p0, p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getFolded()I
    .locals 0

    .line 309
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;->folded:I

    return p0
.end method

.method public final getSeen()I
    .locals 0

    .line 309
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;->seen:I

    return p0
.end method

.method public final getWritten()I
    .locals 0

    .line 309
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;->written:I

    return p0
.end method

.method public hashCode()I
    .locals 2

    iget v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;->seen:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;->folded:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;->written:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;->seen:I

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;->folded:I

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDiscardController$AckTally;->written:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "AckTally(seen="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", folded="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", written="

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
