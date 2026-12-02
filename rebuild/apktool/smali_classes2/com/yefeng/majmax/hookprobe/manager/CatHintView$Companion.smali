.class public final Lcom/yefeng/majmax/hookprobe/manager/CatHintView$Companion;
.super Ljava/lang/Object;
.source "CatHintView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/manager/CatHintView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u001d\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u00072\u0006\u0010\t\u001a\u00020\nH\u0000\u00a2\u0006\u0002\u0008\u000bR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000c"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/CatHintView$Companion;",
        "",
        "<init>",
        "()V",
        "face",
        "Landroid/graphics/Path;",
        "paletteIndex",
        "",
        "rank",
        "hasWeight",
        "",
        "paletteIndex$MajsoulHookProbe_arm64Release",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/CatHintView$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final paletteIndex$MajsoulHookProbe_arm64Release(IZ)I
    .locals 0

    const/4 p0, 0x2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 33
    invoke-static {p1, p2, p0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p0

    :goto_0
    return p0
.end method
