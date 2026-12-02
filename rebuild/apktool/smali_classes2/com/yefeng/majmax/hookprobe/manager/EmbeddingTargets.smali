.class public final Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTargets;
.super Ljava/lang/Object;
.source "ModuleEmbedding.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nModuleEmbedding.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ModuleEmbedding.kt\ncom/yefeng/majmax/hookprobe/manager/EmbeddingTargets\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,488:1\n295#2,2:489\n*S KotlinDebug\n*F\n+ 1 ModuleEmbedding.kt\ncom/yefeng/majmax/hookprobe/manager/EmbeddingTargets\n*L\n43#1:489,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\t\u001a\u00020\u00062\u0006\u0010\n\u001a\u00020\u000bJ\u0016\u0010\u000c\u001a\u00020\r2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000e\u001a\u00020\u0006R\u0017\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTargets;",
        "",
        "<init>",
        "()V",
        "all",
        "",
        "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;",
        "getAll",
        "()Ljava/util/List;",
        "selected",
        "context",
        "Landroid/content/Context;",
        "select",
        "",
        "target",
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

.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTargets;

.field private static final all:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 6

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTargets;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTargets;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTargets;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTargets;

    const/4 v0, 0x3

    .line 36
    new-array v0, v0, [Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    const-string v2, "Mahjong Soul (CN)"

    const-string v3, "\u96c0\u9b42\uff08\u4e2d\u56fd\u7248\uff09"

    const-string v4, "com.soulgamechst.majsoul"

    const-string v5, "\u96c0\u9b42\uff08\u56fd\u670d\uff09"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 37
    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    const-string v2, "Mahjong Soul (Global)"

    const-string v3, "\u96c0\u9b42\uff08\u30b0\u30ed\u30fc\u30d0\u30eb\u7248\uff09"

    const-string v4, "com.YoStarEN.MahjongSoul"

    const-string v5, "\u96c0\u9b42\uff08\u56fd\u9645\u670d\uff09"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 38
    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    const-string v2, "Mahjong Soul (JP)"

    const-string v3, "\u96c0\u9b42\uff08\u65e5\u672c\u7248\uff09"

    const-string v4, "com.YoStarJP.MajSoul"

    const-string v5, "\u96c0\u9b42\uff08\u65e5\u670d\uff09"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    .line 35
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTargets;->all:Ljava/util/List;

    const/16 v0, 0x8

    sput v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTargets;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getAll()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;",
            ">;"
        }
    .end annotation

    .line 35
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTargets;->all:Ljava/util/List;

    return-object p0
.end method

.method public final select(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;)V
    .locals 2

    const-string p0, "context"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "target"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTargets;->all:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 48
    const-string v0, "module-embedding"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    .line 47
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Failed requirement."

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final selected(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;
    .locals 3

    const-string p0, "context"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    const-string p0, "module-embedding"

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string p1, "target"

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 43
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTargets;->all:Ljava/util/List;

    check-cast p1, Ljava/lang/Iterable;

    .line 489
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    .line 43
    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v0, v1

    :cond_1
    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    if-nez v0, :cond_2

    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTargets;->all:Ljava/util/List;

    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    :cond_2
    return-object v0
.end method
