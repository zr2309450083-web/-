.class public final Lcom/yefeng/majmax/hookprobe/manager/ManagerLayout;
.super Ljava/lang/Object;
.source "ManagerLayout.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nManagerLayout.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ManagerLayout.kt\ncom/yefeng/majmax/hookprobe/manager/ManagerLayout\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,252:1\n149#2:253\n149#2:254\n149#2:255\n149#2:256\n149#2:257\n149#2:258\n149#2:259\n149#2:260\n*S KotlinDebug\n*F\n+ 1 ManagerLayout.kt\ncom/yefeng/majmax/hookprobe/manager/ManagerLayout\n*L\n57#1:253\n58#1:254\n59#1:255\n60#1:256\n61#1:257\n62#1:258\n63#1:259\n64#1:260\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0013\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\n\n\u0002\u0010\u0008\u001a\u0004\u0008\u0006\u0010\u0007R\u0013\u0010\t\u001a\u00020\u0005\u00a2\u0006\n\n\u0002\u0010\u0008\u001a\u0004\u0008\n\u0010\u0007R\u0013\u0010\u000b\u001a\u00020\u0005\u00a2\u0006\n\n\u0002\u0010\u0008\u001a\u0004\u0008\u000c\u0010\u0007R\u0013\u0010\r\u001a\u00020\u0005\u00a2\u0006\n\n\u0002\u0010\u0008\u001a\u0004\u0008\u000e\u0010\u0007R\u0013\u0010\u000f\u001a\u00020\u0005\u00a2\u0006\n\n\u0002\u0010\u0008\u001a\u0004\u0008\u0010\u0010\u0007R\u0013\u0010\u0011\u001a\u00020\u0005\u00a2\u0006\n\n\u0002\u0010\u0008\u001a\u0004\u0008\u0012\u0010\u0007R\u0011\u0010\u0013\u001a\u00020\u0014\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016R\u0011\u0010\u0017\u001a\u00020\u0014\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0016\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLayout;",
        "",
        "<init>",
        "()V",
        "pagePadding",
        "Landroidx/compose/ui/unit/Dp;",
        "getPagePadding-D9Ej5fM",
        "()F",
        "F",
        "cardPadding",
        "getCardPadding-D9Ej5fM",
        "sectionGap",
        "getSectionGap-D9Ej5fM",
        "contentGap",
        "getContentGap-D9Ej5fM",
        "actionGap",
        "getActionGap-D9Ej5fM",
        "maxContentWidth",
        "getMaxContentWidth-D9Ej5fM",
        "cardShape",
        "Landroidx/compose/foundation/shape/RoundedCornerShape;",
        "getCardShape",
        "()Landroidx/compose/foundation/shape/RoundedCornerShape;",
        "buttonShape",
        "getButtonShape",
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

.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLayout;

.field private static final actionGap:F

.field private static final buttonShape:Landroidx/compose/foundation/shape/RoundedCornerShape;

.field private static final cardPadding:F

.field private static final cardShape:Landroidx/compose/foundation/shape/RoundedCornerShape;

.field private static final contentGap:F

.field private static final maxContentWidth:F

.field private static final pagePadding:F

.field private static final sectionGap:F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayout;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayout;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayout;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLayout;

    const/16 v0, 0x10

    int-to-float v0, v0

    .line 253
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 57
    sput v1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayout;->pagePadding:F

    .line 254
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 58
    sput v1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayout;->cardPadding:F

    .line 255
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 59
    sput v1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayout;->sectionGap:F

    const/16 v1, 0xc

    int-to-float v1, v1

    .line 256
    invoke-static {v1}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 60
    sput v1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayout;->contentGap:F

    const/16 v1, 0x8

    int-to-float v1, v1

    .line 257
    invoke-static {v1}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 61
    sput v1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayout;->actionGap:F

    const/16 v1, 0x280

    int-to-float v1, v1

    .line 258
    invoke-static {v1}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 62
    sput v1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayout;->maxContentWidth:F

    const/16 v1, 0x18

    int-to-float v1, v1

    .line 259
    invoke-static {v1}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 63
    invoke-static {v1}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v1

    sput-object v1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayout;->cardShape:Landroidx/compose/foundation/shape/RoundedCornerShape;

    .line 260
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 64
    invoke-static {v0}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayout;->buttonShape:Landroidx/compose/foundation/shape/RoundedCornerShape;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getActionGap-D9Ej5fM()F
    .locals 0

    .line 61
    sget p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayout;->actionGap:F

    return p0
.end method

.method public final getButtonShape()Landroidx/compose/foundation/shape/RoundedCornerShape;
    .locals 0

    .line 64
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayout;->buttonShape:Landroidx/compose/foundation/shape/RoundedCornerShape;

    return-object p0
.end method

.method public final getCardPadding-D9Ej5fM()F
    .locals 0

    .line 58
    sget p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayout;->cardPadding:F

    return p0
.end method

.method public final getCardShape()Landroidx/compose/foundation/shape/RoundedCornerShape;
    .locals 0

    .line 63
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayout;->cardShape:Landroidx/compose/foundation/shape/RoundedCornerShape;

    return-object p0
.end method

.method public final getContentGap-D9Ej5fM()F
    .locals 0

    .line 60
    sget p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayout;->contentGap:F

    return p0
.end method

.method public final getMaxContentWidth-D9Ej5fM()F
    .locals 0

    .line 62
    sget p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayout;->maxContentWidth:F

    return p0
.end method

.method public final getPagePadding-D9Ej5fM()F
    .locals 0

    .line 57
    sget p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayout;->pagePadding:F

    return p0
.end method

.method public final getSectionGap-D9Ej5fM()F
    .locals 0

    .line 59
    sget p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayout;->sectionGap:F

    return p0
.end method
