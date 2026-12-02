.class public final Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;
.super Ljava/lang/Object;
.source "UnlockCatalogStore.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nUnlockCatalogStore.kt\nKotlin\n*S Kotlin\n*F\n+ 1 UnlockCatalogStore.kt\ncom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,194:1\n1#2:195\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u0008J\u000e\u0010\t\u001a\u00020\n2\u0006\u0010\u0007\u001a\u00020\u0008J\u0006\u0010\u000b\u001a\u00020\u000cR\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;",
        "",
        "<init>",
        "()V",
        "repository",
        "Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;",
        "repo",
        "context",
        "Landroid/content/Context;",
        "bundled",
        "Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;",
        "baseUrl",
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

.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;

.field private static volatile repository:Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;

    const/16 v0, 0x8

    sput v0, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final bundled$text(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    .line 68
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unlock-catalog/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    check-cast p0, Ljava/io/Closeable;

    :try_start_0
    move-object p1, p0

    check-cast p1, Ljava/io/InputStream;

    .line 69
    invoke-static {p1, p2}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->readBounded(Ljava/io/InputStream;I)[B

    move-result-object p1

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->utf8([B)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p2, 0x0

    .line 68
    invoke-static {p0, p2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_1
    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception p2

    invoke-static {p0, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2
.end method


# virtual methods
.method public final baseUrl()Ljava/lang/String;
    .locals 2

    .line 77
    new-instance p0, Lkotlin/text/Regex;

    const-string v0, "[A-Za-z0-9_.-]+"

    invoke-direct {p0, v0}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v1, "YeFeng233"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p0, v1}, Lkotlin/text/Regex;->matches(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    new-instance p0, Lkotlin/text/Regex;

    invoke-direct {p0, v0}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v0, "lsp-majsoul-unlock"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p0, v0}, Lkotlin/text/Regex;->matches(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 78
    const-string p0, "https://raw.githubusercontent.com/YeFeng233/lsp-majsoul-unlock/main/catalog/"

    return-object p0

    .line 77
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "\u4ed3\u5e93\u914d\u7f6e\u65e0\u6548"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final bundled(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;
    .locals 2

    const-string p0, "context"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 71
    const-string p0, "manifest.json"

    const/16 v0, 0x4000

    invoke-static {p1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;->bundled$text(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 72
    const-string v0, "unlock-data.json"

    const/high16 v1, 0x80000

    invoke-static {p1, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;->bundled$text(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x4f

    .line 71
    invoke-static {p0, p1, v0}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->parse(Ljava/lang/String;Ljava/lang/String;I)Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    move-result-object p0

    const-string p1, "parse(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final repo(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;
    .locals 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 63
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;->repository:Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;

    if-nez v0, :cond_1

    monitor-enter p0

    .line 64
    :try_start_0
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;->repository:Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;

    if-nez v0, :cond_0

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;

    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "unlock-catalog"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;

    invoke-virtual {v2, p1}, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;->bundled(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    move-result-object p1

    const/16 v2, 0x4f

    invoke-direct {v0, v1, p1, v2}, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;-><init>(Ljava/io/File;Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;I)V

    .line 65
    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;->repository:Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 63
    :cond_0
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    :cond_1
    :goto_0
    return-object v0
.end method
