.class public final Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;
.super Ljava/lang/Object;
.source "HandCoordinateMapper.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0006\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u00c1\u0002\u0018\u00002\u00020\u0001:\u0001\u000fB\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007J,\u0010\u0008\u001a\u0010\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n\u0018\u00010\t2\u0006\u0010\u000b\u001a\u00020\n2\u0006\u0010\u000c\u001a\u00020\n2\u0006\u0010\u0006\u001a\u00020\u0007J,\u0010\r\u001a\u0010\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e\u0018\u00010\t2\u0006\u0010\u000b\u001a\u00020\n2\u0006\u0010\u000c\u001a\u00020\n2\u0006\u0010\u0006\u001a\u00020\u0007\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;",
        "",
        "<init>",
        "()V",
        "isUsable",
        "",
        "m",
        "Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;",
        "toLocal",
        "Lkotlin/Pair;",
        "",
        "nx",
        "ny",
        "toLocalPx",
        "",
        "Mapping",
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

.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final isUsable(Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)Z
    .locals 0

    const-string p0, "m"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 50
    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getSourceW()I

    move-result p0

    if-lez p0, :cond_0

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getSourceH()I

    move-result p0

    if-lez p0, :cond_0

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getViewportW()I

    move-result p0

    if-lez p0, :cond_0

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getViewportH()I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final toLocal(DDLcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)Lkotlin/Pair;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(DD",
            "Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;",
            ")",
            "Lkotlin/Pair<",
            "Ljava/lang/Double;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    const-string v0, "m"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    invoke-virtual {p0, p5}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;->isUsable(Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 60
    :cond_0
    invoke-virtual {p5}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getViewportW()I

    move-result p0

    int-to-double v0, p0

    invoke-virtual {p5}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getSourceW()I

    move-result p0

    int-to-double v2, p0

    div-double/2addr v0, v2

    .line 61
    invoke-virtual {p5}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getViewportH()I

    move-result p0

    int-to-double v2, p0

    invoke-virtual {p5}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getSourceH()I

    move-result p0

    int-to-double v4, p0

    div-double/2addr v2, v4

    .line 62
    invoke-virtual {p5}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getSourceW()I

    move-result p0

    int-to-double v4, p0

    mul-double/2addr p1, v4

    mul-double/2addr p1, v0

    invoke-virtual {p5}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getViewportLeft()I

    move-result p0

    int-to-double v0, p0

    add-double/2addr p1, v0

    .line 63
    invoke-virtual {p5}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getSourceH()I

    move-result p0

    int-to-double v0, p0

    mul-double/2addr p3, v0

    mul-double/2addr p3, v2

    invoke-virtual {p5}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getViewportTop()I

    move-result p0

    int-to-double v0, p0

    add-double/2addr p3, v0

    .line 64
    invoke-virtual {p5}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getFrameOriginX()I

    move-result p0

    int-to-double v0, p0

    sub-double/2addr p1, v0

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    invoke-virtual {p5}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getFrameOriginY()I

    move-result p1

    int-to-double p1, p1

    sub-double/2addr p3, p1

    invoke-static {p3, p4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    invoke-static {p0, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p0

    return-object p0
.end method

.method public final toLocalPx(DDLcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)Lkotlin/Pair;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(DD",
            "Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;",
            ")",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const-string v0, "m"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 69
    invoke-virtual/range {p0 .. p5}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;->toLocal(DDLcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)Lkotlin/Pair;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 70
    :cond_0
    invoke-virtual {p0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p1

    invoke-static {p1, p2}, Lkotlin/math/MathKt;->roundToInt(D)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p2

    invoke-static {p2, p3}, Lkotlin/math/MathKt;->roundToInt(D)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1, p0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p0

    return-object p0
.end method
