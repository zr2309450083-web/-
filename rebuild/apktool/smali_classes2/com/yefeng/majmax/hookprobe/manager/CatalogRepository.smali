.class public final Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;
.super Ljava/lang/Object;
.source "UnlockCatalogStore.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nUnlockCatalogStore.kt\nKotlin\n*S Kotlin\n*F\n+ 1 UnlockCatalogStore.kt\ncom/yefeng/majmax/hookprobe/manager/CatalogRepository\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,194:1\n1#2:195\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0000\u0008\u0001\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\u0006\u0010\r\u001a\u00020\u0005J \u0010\u000e\u001a\u00020\u000f2\u0018\u0010\u0010\u001a\u0014\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00120\u0011R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000c\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;",
        "",
        "root",
        "Ljava/io/File;",
        "bundled",
        "Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;",
        "moduleVersion",
        "",
        "<init>",
        "(Ljava/io/File;Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;I)V",
        "cache",
        "Landroid/util/AtomicFile;",
        "loaded",
        "current",
        "update",
        "",
        "fetch",
        "Lkotlin/Function2;",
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
.field public static final $stable:I = 0x8


# instance fields
.field private final bundled:Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

.field private final cache:Landroid/util/AtomicFile;

.field private loaded:Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

.field private final moduleVersion:I

.field private final root:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;I)V
    .locals 1

    const-string v0, "root"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bundled"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->root:Ljava/io/File;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->bundled:Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    iput p3, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->moduleVersion:I

    .line 19
    new-instance p2, Landroid/util/AtomicFile;

    new-instance p3, Ljava/io/File;

    const-string v0, "unlock-catalog.json"

    invoke-direct {p3, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p2, p3}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->cache:Landroid/util/AtomicFile;

    return-void
.end method


# virtual methods
.method public final declared-synchronized current()Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;
    .locals 6

    monitor-enter p0

    .line 23
    :try_start_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->loaded:Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-eqz v0, :cond_0

    monitor-exit p0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    .line 24
    :try_start_1
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;

    .line 25
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->cache:Landroid/util/AtomicFile;

    invoke-virtual {v1}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;

    move-result-object v1

    check-cast v1, Ljava/io/Closeable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    move-object v2, v1

    check-cast v2, Ljava/io/FileInputStream;

    .line 26
    new-instance v3, Lorg/json/JSONObject;

    check-cast v2, Ljava/io/InputStream;

    const/high16 v4, 0x100000

    invoke-static {v2, v4}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->readBounded(Ljava/io/InputStream;I)[B

    move-result-object v2

    invoke-static {v2}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->utf8([B)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 25
    :try_start_3
    invoke-static {v1, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 28
    const-string v1, "manifest"

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "payload"

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->moduleVersion:I

    invoke-static {v1, v2, v3}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->parse(Ljava/lang/String;Ljava/lang/String;I)Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    move-result-object v1

    .line 24
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 25
    :try_start_4
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v3

    :try_start_5
    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception v1

    .line 24
    :try_start_6
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 29
    :goto_0
    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    move-object v1, v0

    :cond_1
    check-cast v1, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    if-eqz v1, :cond_4

    .line 30
    iget-wide v2, v1, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->version:J

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->bundled:Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    iget-wide v4, v4, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->version:J

    cmp-long v2, v2, v4

    if-gtz v2, :cond_2

    iget-wide v2, v1, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->version:J

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->bundled:Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    iget-wide v4, v4, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->version:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_3

    iget-object v2, v1, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->sha256:Ljava/lang/String;

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->bundled:Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    iget-object v3, v3, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->sha256:Ljava/lang/String;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    :cond_2
    move-object v0, v1

    :cond_3
    if-nez v0, :cond_5

    .line 31
    :cond_4
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->bundled:Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    :cond_5
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->loaded:Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 30
    monitor-exit p0

    return-object v0

    :catchall_3
    move-exception v0

    :try_start_7
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    throw v0
.end method

.method public final update(Lkotlin/jvm/functions/Function2;)Z
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/lang/String;",
            "-",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    const-string v0, "fetch"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    const-string v0, "manifest.json"

    const/16 v1, 0x4000

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 36
    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->moduleVersion:I

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->manifest(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    .line 37
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->current()Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    move-result-object v2

    .line 38
    const-string v3, "version"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    iget-wide v5, v2, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->version:J

    cmp-long v3, v3, v5

    const/4 v4, 0x0

    if-gez v3, :cond_0

    return v4

    .line 39
    :cond_0
    const-string v3, "version"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v5

    iget-wide v7, v2, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->version:J

    cmp-long v3, v5, v7

    if-nez v3, :cond_2

    .line 40
    const-string p0, "sha256"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iget-object p1, v2, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->sha256:Ljava/lang/String;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v4

    :cond_1
    const-string p0, "\u4ed3\u5e93\u6e05\u5355\u5185\u5bb9\u5df2\u4fee\u6539\u4f46\u7248\u672c\u672a\u63d0\u9ad8\uff0c\u8bf7\u7b49\u5f85\u7ef4\u62a4\u8005\u4fee\u6b63"

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 43
    :cond_2
    const-string v2, "dataFile"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "version"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "?version="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x80000

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v1, v2}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 44
    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->moduleVersion:I

    invoke-static {v0, p1, v1}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->parse(Ljava/lang/String;Ljava/lang/String;I)Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    move-result-object p1

    .line 45
    monitor-enter p0

    .line 46
    :try_start_0
    iget-wide v0, p1, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->version:J

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->current()Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    move-result-object v2

    iget-wide v2, v2, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->version:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    cmp-long v0, v0, v2

    if-gtz v0, :cond_3

    monitor-exit p0

    return v4

    .line 47
    :cond_3
    :try_start_1
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->root:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->root:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_0

    :cond_4
    const-string p1, "\u65e0\u6cd5\u521b\u5efa\u6e05\u5355\u7f13\u5b58\u76ee\u5f55"

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 48
    :cond_5
    :goto_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->cache:Landroid/util/AtomicFile;

    invoke-virtual {v0}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 50
    :try_start_2
    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->envelope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "envelope(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    const-string v2, "getBytes(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/io/FileOutputStream;->write([B)V

    .line 51
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->cache:Landroid/util/AtomicFile;

    invoke-virtual {v1, v0}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 55
    :try_start_3
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->loaded:Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    .line 56
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 45
    monitor-exit p0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p1

    .line 53
    :try_start_4
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->cache:Landroid/util/AtomicFile;

    invoke-virtual {v1, v0}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception p1

    .line 45
    monitor-exit p0

    throw p1
.end method
