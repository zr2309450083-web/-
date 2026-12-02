.class public final Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$computeBadgePlacement$$inlined$groupingBy$1;
.super Ljava/lang/Object;
.source "_Collections.kt"

# interfaces
.implements Lkotlin/collections/Grouping;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;->computeBadgePlacement$MajsoulHookProbe_arm64Release(Ljava/util/List;Ljava/util/List;Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/collections/Grouping<",
        "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\n_Collections.kt\nKotlin\n*S Kotlin\n*F\n+ 1 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt$groupingBy$1\n+ 2 TileBadgeOverlay.kt\ncom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion\n*L\n1#1,1546:1\n525#2:1547\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0013\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010(\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u00010\u0001J\u0015\u0010\u0002\u001a\u00028\u00012\u0006\u0010\u0003\u001a\u00028\u0000H\u0016\u00a2\u0006\u0002\u0010\u0004J\u000e\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0006H\u0016\u00a8\u0006\u0007\u00b8\u0006\u0000"
    }
    d2 = {
        "kotlin/collections/CollectionsKt___CollectionsKt$groupingBy$1",
        "Lkotlin/collections/Grouping;",
        "keyOf",
        "element",
        "(Ljava/lang/Object;)Ljava/lang/Object;",
        "sourceIterator",
        "",
        "kotlin-stdlib"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $this_groupingBy:Ljava/lang/Iterable;


# direct methods
.method public constructor <init>(Ljava/lang/Iterable;)V
    .locals 0

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$computeBadgePlacement$$inlined$groupingBy$1;->$this_groupingBy:Ljava/lang/Iterable;

    .line 1544
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public keyOf(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 1546
    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;

    .line 1547
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->Companion:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->getTile()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;->canonicalTile$MajsoulHookProbe_arm64Release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public sourceIterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;",
            ">;"
        }
    .end annotation

    .line 1545
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$computeBadgePlacement$$inlined$groupingBy$1;->$this_groupingBy:Ljava/lang/Iterable;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method
