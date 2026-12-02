.class public final Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;
.super Ljava/lang/Object;
.source "GitHubConnection.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable$Copy;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGitHubConnection.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GitHubConnection.kt\ncom/yefeng/majmax/hookprobe/manager/SettingsCopyTable\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,296:1\n1368#2:297\n1454#2,2:298\n1557#2:300\n1628#2,3:301\n1456#2,3:304\n*S KotlinDebug\n*F\n+ 1 GitHubConnection.kt\ncom/yefeng/majmax/hookprobe/manager/SettingsCopyTable\n*L\n229#1:297\n229#1:298,2\n229#1:300\n229#1:301,3\n229#1:304,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0001\u0018\u00002\u00020\u0001:\u0001\u0017B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u001e\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\t2\u0006\u0010\u0011\u001a\u00020\t2\u0006\u0010\u0012\u001a\u00020\tJ\u0018\u0010\u0013\u001a\u0004\u0018\u00010\t2\u0006\u0010\u0014\u001a\u00020\t2\u0006\u0010\u0015\u001a\u00020\u0016R\u0014\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\'\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\u00060\u00088BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u000c\u0010\r\u001a\u0004\u0008\n\u0010\u000b\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;",
        "",
        "<init>",
        "()V",
        "copies",
        "",
        "Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable$Copy;",
        "aliases",
        "",
        "",
        "getAliases",
        "()Ljava/util/Map;",
        "aliases$delegate",
        "Lkotlin/Lazy;",
        "put",
        "",
        "zh",
        "en",
        "ja",
        "translate",
        "raw",
        "language",
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
        "Copy",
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
.field public static final $stable:I = 0x8


# instance fields
.field private final aliases$delegate:Lkotlin/Lazy;

.field private final copies:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable$Copy;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$UNwWPE8xzZ7H38599c2Y6vXEZeY(Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;)Ljava/util/Map;
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->aliases_delegate$lambda$2(Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 223
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 227
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->copies:Ljava/util/List;

    .line 228
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable$$ExternalSyntheticLambda0;-><init>(Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->aliases$delegate:Lkotlin/Lazy;

    return-void
.end method

.method private static final aliases_delegate$lambda$2(Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;)Ljava/util/Map;
    .locals 5

    .line 229
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->copies:Ljava/util/List;

    check-cast p0, Ljava/lang/Iterable;

    .line 297
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 298
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 299
    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable$Copy;

    .line 229
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->getEntries()Lkotlin/enums/EnumEntries;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 300
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v2, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 301
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 302
    check-cast v4, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 229
    invoke-virtual {v1, v4}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable$Copy;->render(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    .line 302
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 303
    :cond_0
    check-cast v3, Ljava/util/List;

    .line 300
    check-cast v3, Ljava/lang/Iterable;

    .line 304
    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    goto :goto_0

    .line 306
    :cond_1
    check-cast v0, Ljava/util/List;

    .line 297
    check-cast v0, Ljava/lang/Iterable;

    .line 229
    invoke-static {v0}, Lkotlin/collections/MapsKt;->toMap(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method private final getAliases()Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable$Copy;",
            ">;"
        }
    .end annotation

    .line 228
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->aliases$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    return-object p0
.end method


# virtual methods
.method public final put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "zh"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "en"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ja"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 232
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->copies:Ljava/util/List;

    check-cast p0, Ljava/util/Collection;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable$Copy;

    invoke-direct {v0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable$Copy;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final translate(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;
    .locals 1

    const-string v0, "raw"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "language"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 235
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable;->getAliases()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable$Copy;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p2}, Lcom/yefeng/majmax/hookprobe/manager/SettingsCopyTable$Copy;->render(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method
