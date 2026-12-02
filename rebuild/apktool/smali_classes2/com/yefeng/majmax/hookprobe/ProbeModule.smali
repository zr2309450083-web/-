.class public final Lcom/yefeng/majmax/hookprobe/ProbeModule;
.super Lio/github/libxposed/api/XposedModule;
.source "ProbeModule.java"


# static fields
.field private static final AI_ENDPOINT_EXECUTOR:Ljava/util/concurrent/ScheduledExecutorService;

.field private static final AI_ENDPOINT_POLLING:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final AI_ENDPOINT_URI:Landroid/net/Uri;

.field private static final CONFIGURED:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final NAMING_POLL_MS:J = 0x3e8L

.field private static final TAG:Ljava/lang/String; = "MajsoulProbe"

.field private static final TOP_CONTROL_REGISTERED:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final USER_ASSETS:[Ljava/lang/String;

.field private static final VERSIONED_ASSETS:[Ljava/lang/String;

.field private static volatile aiEndpointPort:I

.field private static volatile aiEndpointToken:[B

.field private static volatile appliedNaming:Ljava/lang/String;

.field private static volatile gameProcessContext:Landroid/content/Context;

.field private static volatile hideHandleHidden:Z

.field private static namingCheckedAt:J


# instance fields
.field private hostPackage:Ljava/lang/String;

.field private targetProcess:Z


# direct methods
.method public static synthetic $r8$lambda$oaIzAKVVr0Yqdo6j6Aq_79SxtQ0()V
    .locals 0

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->stopForTimedExit()V

    return-void
.end method

.method public static synthetic $r8$lambda$yx-oi9aNIoAhZS4Ra0H7KIT7Jx8(Lcom/yefeng/majmax/hookprobe/ProbeModule;Ljava/lang/Class;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->lambda$onPackageReady$1(Ljava/lang/Class;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 34
    const-string v0, "content://com.yefeng.majmax.hookprobe.ai/capture"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->AI_ENDPOINT_URI:Landroid/net/Uri;

    const/4 v0, 0x3

    .line 36
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "ui/MajsoulMaxSettings.lua"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "ui/MajsoulMaxAutoDiscard.lua"

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const/4 v1, 0x2

    const-string v4, "ui/MajsoulMaxNaming.lua"

    aput-object v4, v0, v1

    sput-object v0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->VERSIONED_ASSETS:[Ljava/lang/String;

    .line 56
    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "settings.mod.json"

    aput-object v1, v0, v2

    sput-object v0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->USER_ASSETS:[Ljava/lang/String;

    .line 57
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->CONFIGURED:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 58
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->AI_ENDPOINT_POLLING:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 59
    new-instance v0, Lcom/yefeng/majmax/hookprobe/ProbeModule$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/ProbeModule$$ExternalSyntheticLambda2;-><init>()V

    .line 60
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->AI_ENDPOINT_EXECUTOR:Ljava/util/concurrent/ScheduledExecutorService;

    .line 66
    new-array v0, v2, [B

    sput-object v0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->aiEndpointToken:[B

    .line 81
    const-string v0, ""

    sput-object v0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->appliedNaming:Ljava/lang/String;

    .line 84
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->TOP_CONTROL_REGISTERED:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Lio/github/libxposed/api/XposedModule;-><init>()V

    return-void
.end method

.method static applyHideHandle(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 3

    if-nez p1, :cond_0

    .line 459
    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 460
    :goto_0
    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->acceptGameLanguageRecord(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 461
    sget-boolean p0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->hideHandleHidden:Z

    return p0

    .line 464
    :cond_1
    const-string v0, "{\"majmax.hideHandle\":true}"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_1

    .line 465
    :cond_2
    const-string v0, "{\"majmax.hideHandle\":false}"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_1
    if-eqz p0, :cond_3

    goto :goto_2

    .line 467
    :cond_3
    sget-object p0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->gameProcessContext:Landroid/content/Context;

    :goto_2
    if-nez p0, :cond_4

    .line 468
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    goto :goto_3

    :cond_4
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/HideHandleSettings;->save(Landroid/content/Context;Z)Z

    move-result p0

    .line 469
    :goto_3
    sget-boolean p1, Lcom/yefeng/majmax/hookprobe/ProbeModule;->hideHandleHidden:Z

    if-eq p0, p1, :cond_5

    .line 470
    sput-boolean p0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->hideHandleHidden:Z

    .line 472
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/HideHandleSettings;->describe(Z)Ljava/lang/String;

    move-result-object p1

    const-string v0, "source"

    const-string v1, "mod_page"

    const-string v2, "hideHandle"

    filled-new-array {v2, p1, v0, v1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->fields([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 471
    const-string v0, "INFO"

    const-string v1, "hook.drawer"

    const-string v2, "HIDE_HANDLE_APPLIED"

    invoke-static {v0, v1, v2, p1}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->event(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_5
    return p0

    .line 466
    :cond_6
    sget-boolean p0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->hideHandleHidden:Z

    return p0
.end method

.method private static assetVersion(Ljava/util/zip/ZipFile;)Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 44
    sget-object v1, Lcom/yefeng/majmax/hookprobe/ProbeModule;->VERSIONED_ASSETS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    .line 45
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "assets/liqi_config/"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 47
    invoke-virtual {p0, v5}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v4

    const/high16 v5, 0x100000

    .line 49
    :try_start_0
    invoke-static {v4, v5}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->readBounded(Ljava/io/InputStream;I)[B

    move-result-object v5

    .line 48
    invoke-static {v5}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->sha256([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v4, :cond_0

    .line 50
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    if-eqz v4, :cond_1

    .line 47
    :try_start_1
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_1
    throw p0

    .line 46
    :cond_2
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Module asset is missing: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 52
    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "lua7-"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 53
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 52
    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->sha256([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static catalogAsset(Ljava/util/zip/ZipFile;Ljava/lang/String;I)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 264
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "assets/unlock-catalog/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 266
    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p0

    .line 267
    :try_start_0
    invoke-static {p0, p2}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->readBounded(Ljava/io/InputStream;I)[B

    move-result-object p1

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->utf8([B)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    .line 268
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_0
    return-object p1

    :catchall_0
    move-exception p1

    if-eqz p0, :cond_1

    .line 266
    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p1

    .line 265
    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Missing bundled catalog"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private configure(Landroid/content/Context;)V
    .locals 13

    .line 184
    const-string v0, "MajsoulProbe"

    .line 0
    const-string v1, "Cannot create "

    .line 184
    sget-object v2, Lcom/yefeng/majmax/hookprobe/ProbeModule;->CONFIGURED:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    .line 185
    :cond_0
    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->start(Landroid/content/Context;)V

    .line 186
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "INFO"

    const-string v6, "hook.entry"

    const-string v7, "CONFIG_STARTED"

    invoke-static {v5, v6, v7, v2}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->event(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 189
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 190
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    goto :goto_0

    :cond_1
    move-object v2, p1

    :goto_0
    sput-object v2, Lcom/yefeng/majmax/hookprobe/ProbeModule;->gameProcessContext:Landroid/content/Context;

    .line 191
    sget-object v2, Lcom/yefeng/majmax/hookprobe/ProbeModule;->gameProcessContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/yefeng/majmax/hookprobe/manager/HideHandleSettings;->hidden(Landroid/content/Context;)Z

    move-result v2

    sput-boolean v2, Lcom/yefeng/majmax/hookprobe/ProbeModule;->hideHandleHidden:Z

    .line 193
    :try_start_0
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->nativeDrawerFlagReader()V

    .line 194
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->nativeDrawerRecords()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v2

    .line 197
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Drawer flag reader is unavailable: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    :goto_1
    sget-boolean v2, Lcom/yefeng/majmax/hookprobe/ProbeModule;->hideHandleHidden:Z

    .line 200
    invoke-static {v2}, Lcom/yefeng/majmax/hookprobe/manager/HideHandleSettings;->describe(Z)Ljava/lang/String;

    move-result-object v2

    const-string v7, "hideHandle"

    filled-new-array {v7, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->fields([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    .line 199
    const-string v7, "hook.drawer"

    const-string v8, "HIDE_HANDLE_READY"

    invoke-static {v5, v7, v8, v2}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->event(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 202
    :try_start_1
    new-instance v2, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v7

    const-string v8, "majsoulmax-hook"

    invoke-direct {v2, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 203
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-nez v7, :cond_3

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_2

    .line 204
    :cond_2
    new-instance p1, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 208
    :cond_3
    :goto_2
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->getModuleApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v7

    iget-object v7, v7, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v1, v7}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 209
    :try_start_2
    invoke-static {v1}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->assetVersion(Ljava/util/zip/ZipFile;)Ljava/lang/String;

    move-result-object v7

    .line 210
    new-instance v8, Ljava/io/File;

    const-string v9, ".asset-version"

    invoke-direct {v8, v2, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 211
    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v9

    if-eqz v9, :cond_4

    .line 212
    invoke-static {v8}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->readUtf8(Ljava/io/File;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    goto :goto_3

    :cond_4
    const-string v9, ""

    .line 213
    :goto_3
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_6

    .line 214
    sget-object v9, Lcom/yefeng/majmax/hookprobe/ProbeModule;->VERSIONED_ASSETS:[Ljava/lang/String;

    array-length v10, v9

    move v11, v3

    :goto_4
    if-ge v11, v10, :cond_5

    aget-object v12, v9, v11

    invoke-static {v1, v12, v2, v4}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->copyAsset(Ljava/util/zip/ZipFile;Ljava/lang/String;Ljava/io/File;Z)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_4

    .line 215
    :cond_5
    invoke-static {v8, v7}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->writeUtf8(Ljava/io/File;Ljava/lang/String;)V

    .line 217
    :cond_6
    sget-object v4, Lcom/yefeng/majmax/hookprobe/ProbeModule;->USER_ASSETS:[Ljava/lang/String;

    array-length v8, v4

    move v9, v3

    :goto_5
    if-ge v9, v8, :cond_7

    aget-object v10, v4, v9

    invoke-static {v1, v10, v2, v3}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->copyAsset(Ljava/util/zip/ZipFile;Ljava/lang/String;Ljava/io/File;Z)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_5

    .line 219
    :cond_7
    const-string v4, "max_data.yaml"

    invoke-static {v1, v4, v2, v3}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->copyAsset(Ljava/util/zip/ZipFile;Ljava/lang/String;Ljava/io/File;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 220
    :try_start_3
    invoke-static {p1, v1, v2}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->syncUnlockCatalog(Landroid/content/Context;Ljava/util/zip/ZipFile;Ljava/io/File;)Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    move-result-object v4
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_6

    .line 222
    :catch_0
    :try_start_4
    const-string v4, "WARN"

    const-string v8, "hook.catalog"

    const-string v9, "CATALOG_UNAVAILABLE"

    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    invoke-static {v4, v8, v9, v10}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->event(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    const/4 v4, 0x0

    .line 224
    :goto_6
    :try_start_5
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V

    .line 225
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->nativeConfigure(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_9

    if-eqz v4, :cond_8

    .line 227
    invoke-static {p1, v2, v4}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->reportCatalogApplied(Landroid/content/Context;Ljava/io/File;Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;)V

    .line 228
    :cond_8
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->startAiEndpointDiscovery(Landroid/content/Context;)V

    .line 229
    const-string p1, "CONFIGURED"

    const-string v1, "assetVersion"

    filled-new-array {v1, v7}, [Ljava/lang/Object;

    move-result-object v1

    .line 230
    invoke-static {v1}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->fields([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    .line 229
    invoke-static {v5, v6, p1, v1}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->event(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 231
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Rust Modder configured at "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x4

    invoke-virtual {p0, v1, v0, p1}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_8

    .line 226
    :cond_9
    new-instance p1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "nativeConfigure returned "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :catchall_1
    move-exception p1

    .line 208
    :try_start_6
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_7

    :catchall_2
    move-exception v1

    :try_start_7
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_7
    throw p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :catchall_3
    move-exception p1

    .line 233
    sget-object v1, Lcom/yefeng/majmax/hookprobe/ProbeModule;->CONFIGURED:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 234
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "ERROR"

    const-string v3, "CONFIG_FAILED"

    invoke-static {v2, v6, v3, v1}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->event(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    const/4 v1, 0x6

    .line 235
    const-string v2, "Cannot configure Rust Modder; traffic remains unmodified"

    invoke-virtual {p0, v1, v0, v2, p1}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_8
    return-void
.end method

.method private static copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x2000

    .line 514
    new-array v0, v0, [B

    .line 515
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x0

    .line 516
    invoke-virtual {p1, v0, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static copyAsset(Ljava/util/zip/ZipFile;Ljava/lang/String;Ljava/io/File;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 480
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-nez p3, :cond_0

    .line 481
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p3

    if-eqz p3, :cond_0

    return-void

    .line 482
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p3

    if-eqz p3, :cond_2

    .line 483
    invoke-virtual {p3}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {p3}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 484
    :cond_1
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Cannot create asset directory "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 486
    :cond_2
    :goto_0
    new-instance p3, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".tmp"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p3, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 487
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "assets/liqi_config/"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p2

    if-eqz p2, :cond_8

    .line 489
    invoke-virtual {p0, p2}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p0

    .line 490
    :try_start_0
    new-instance p1, Ljava/io/FileOutputStream;

    const/4 p2, 0x0

    invoke-direct {p1, p3, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 491
    :try_start_1
    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 492
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/FileDescriptor;->sync()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 493
    :try_start_2
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 494
    :cond_3
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_5

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result p0

    if-eqz p0, :cond_4

    goto :goto_1

    :cond_4
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Cannot replace "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 495
    :cond_5
    :goto_1
    invoke-virtual {p3, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_6

    return-void

    :cond_6
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Cannot install "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_0
    move-exception p2

    .line 489
    :try_start_3
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz p0, :cond_7

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_3
    throw p1

    .line 488
    :cond_8
    new-instance p0, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Module asset is missing: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static findOnCreate(Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchMethodException;
        }
    .end annotation

    move-object v0, p0

    :goto_0
    if-eqz v0, :cond_0

    .line 174
    const-class v1, Landroid/app/Activity;

    invoke-virtual {v1, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 177
    :try_start_0
    const-string v1, "onCreate"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Landroid/os/Bundle;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 175
    :catch_0
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_0

    .line 180
    :cond_0
    new-instance v0, Ljava/lang/NoSuchMethodException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ".onCreate"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static hideHandleHidden()Z
    .locals 1

    .line 436
    sget-boolean v0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->hideHandleHidden:Z

    return v0
.end method

.method private synthetic lambda$onPackageReady$1(Ljava/lang/Class;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 148
    invoke-interface {p2}, Lio/github/libxposed/api/XposedInterface$Chain;->getThisObject()Ljava/lang/Object;

    move-result-object v0

    .line 149
    invoke-virtual {p1, v0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    instance-of p1, v0, Landroid/content/Context;

    if-eqz p1, :cond_1

    check-cast v0, Landroid/content/Context;

    .line 152
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    instance-of v1, p1, Landroid/app/Application;

    if-eqz v1, :cond_0

    check-cast p1, Landroid/app/Application;

    .line 153
    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->register(Landroid/app/Application;)V

    .line 154
    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->register(Landroid/app/Application;)V

    .line 155
    sget-object v1, Lcom/yefeng/majmax/hookprobe/ProbeModule;->TOP_CONTROL_REGISTERED:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 156
    new-instance v1, Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-direct {v1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;-><init>()V

    invoke-virtual {v1, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->register(Landroid/app/Application;)V

    .line 157
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "INFO"

    const-string v2, "hook.entry"

    const-string v3, "TOP_CONTROL_READY"

    invoke-static {v1, v2, v3, p1}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->event(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 160
    :cond_0
    invoke-direct {p0, v0}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->configure(Landroid/content/Context;)V

    .line 162
    :cond_1
    invoke-interface {p2}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$startAiEndpointDiscovery$2(Landroid/content/Context;)V
    .locals 21

    .line 285
    const-string v0, "CAPTURE_ENDPOINT_LOST"

    const-string v1, "hook.capture"

    const/4 v2, 0x0

    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v4, Lcom/yefeng/majmax/hookprobe/ProbeModule;->AI_ENDPOINT_URI:Landroid/net/Uri;

    const-string v5, "endpoint"

    const/4 v6, 0x0

    invoke-virtual {v3, v4, v5, v6, v6}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v3

    .line 289
    new-instance v5, Lcom/yefeng/majmax/hookprobe/ProbeModule$$ExternalSyntheticLambda0;

    invoke-direct {v5}, Lcom/yefeng/majmax/hookprobe/ProbeModule$$ExternalSyntheticLambda0;-><init>()V

    move-object/from16 v7, p0

    invoke-static {v7, v3, v5}, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->request(Landroid/content/Context;Landroid/os/Bundle;Ljava/lang/Runnable;)Z

    move-result v5

    if-eqz v5, :cond_0

    return-void

    .line 291
    :cond_0
    invoke-static/range {p0 .. p0}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->syncOpponentNaming(Landroid/content/Context;)V

    .line 292
    invoke-static/range {p0 .. p0}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->syncHideHandle(Landroid/content/Context;)V

    if-nez v3, :cond_1

    move v5, v2

    goto :goto_0

    .line 293
    :cond_1
    const-string v5, "port"

    invoke-virtual {v3, v5, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    :goto_0
    if-nez v3, :cond_2

    move-object v3, v6

    goto :goto_1

    .line 294
    :cond_2
    const-string v8, "token"

    invoke-virtual {v3, v8}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 295
    :goto_1
    const-string v8, "INFO"

    if-lez v5, :cond_4

    const v9, 0xffff

    if-gt v5, v9, :cond_4

    if-eqz v3, :cond_4

    :try_start_1
    array-length v9, v3

    const/16 v10, 0x20

    if-ne v9, v10, :cond_4

    .line 296
    sget v9, Lcom/yefeng/majmax/hookprobe/ProbeModule;->aiEndpointPort:I

    if-ne v5, v9, :cond_3

    sget-object v9, Lcom/yefeng/majmax/hookprobe/ProbeModule;->aiEndpointToken:[B

    invoke-static {v3, v9}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v9

    if-nez v9, :cond_5

    .line 297
    :cond_3
    invoke-static {v5, v3}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->nativeCaptureEndpoint(I[B)V

    .line 298
    const-string v9, "CAPTURE_ENDPOINT_READY"

    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    invoke-static {v8, v1, v9, v10}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->event(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 299
    sget-object v8, Lcom/yefeng/majmax/hookprobe/ProbeModule;->aiEndpointToken:[B

    invoke-static {v8, v2}, Ljava/util/Arrays;->fill([BB)V

    .line 300
    sput v5, Lcom/yefeng/majmax/hookprobe/ProbeModule;->aiEndpointPort:I

    .line 301
    invoke-virtual {v3}, [B->clone()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    sput-object v3, Lcom/yefeng/majmax/hookprobe/ProbeModule;->aiEndpointToken:[B

    goto :goto_2

    .line 303
    :cond_4
    sget v3, Lcom/yefeng/majmax/hookprobe/ProbeModule;->aiEndpointPort:I

    if-eqz v3, :cond_5

    .line 304
    new-array v3, v2, [B

    invoke-static {v2, v3}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->nativeCaptureEndpoint(I[B)V

    .line 305
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-static {v8, v1, v0, v3}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->event(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 306
    sget-object v3, Lcom/yefeng/majmax/hookprobe/ProbeModule;->aiEndpointToken:[B

    invoke-static {v3, v2}, Ljava/util/Arrays;->fill([BB)V

    .line 307
    sput v2, Lcom/yefeng/majmax/hookprobe/ProbeModule;->aiEndpointPort:I

    .line 308
    new-array v3, v2, [B

    sput-object v3, Lcom/yefeng/majmax/hookprobe/ProbeModule;->aiEndpointToken:[B

    .line 310
    :cond_5
    :goto_2
    sget v3, Lcom/yefeng/majmax/hookprobe/ProbeModule;->aiEndpointPort:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v3, :cond_b

    .line 312
    :try_start_2
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 313
    const-string v5, "acks"

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->nativeAutoResults()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v5, v8}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 314
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string v7, "autoPoll"

    invoke-virtual {v5, v4, v7, v6, v3}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v3

    if-nez v3, :cond_6

    move-object v7, v6

    goto :goto_3

    .line 315
    :cond_6
    const-string v4, "command"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v7, v3

    :goto_3
    if-nez v7, :cond_7

    goto :goto_4

    .line 316
    :cond_7
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    :goto_4
    const-wide/16 v3, 0x0

    if-nez v6, :cond_8

    move-wide v8, v3

    goto :goto_5

    .line 317
    :cond_8
    const-string v5, "sourceGeneration"

    invoke-virtual {v6, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    :goto_5
    if-nez v6, :cond_9

    move-wide v10, v3

    goto :goto_6

    .line 318
    :cond_9
    const-string v5, "connection"

    const-string v10, "0"

    invoke-virtual {v6, v5, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v10

    :goto_6
    if-nez v6, :cond_a

    :goto_7
    move-wide v12, v3

    goto :goto_8

    .line 319
    :cond_a
    const-string v3, "sourceSequence"

    invoke-virtual {v6, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    goto :goto_7

    .line 317
    :goto_8
    invoke-static/range {v7 .. v13}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->nativeAutoCommand(Ljava/lang/String;JJJ)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_9

    :catchall_0
    const-wide/16 v17, 0x0

    const-wide/16 v19, 0x0

    const/4 v14, 0x0

    const-wide/16 v15, 0x0

    .line 323
    :try_start_3
    invoke-static/range {v14 .. v20}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->nativeAutoCommand(Ljava/lang/String;JJJ)V

    goto :goto_9

    :cond_b
    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    .line 326
    invoke-static/range {v3 .. v9}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->nativeAutoCommand(Ljava/lang/String;JJJ)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_9

    :catchall_1
    const-wide/16 v13, 0x0

    const-wide/16 v15, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    .line 329
    invoke-static/range {v10 .. v16}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->nativeAutoCommand(Ljava/lang/String;JJJ)V

    .line 330
    sget v3, Lcom/yefeng/majmax/hookprobe/ProbeModule;->aiEndpointPort:I

    if-eqz v3, :cond_c

    .line 331
    new-array v3, v2, [B

    invoke-static {v2, v3}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->nativeCaptureEndpoint(I[B)V

    .line 332
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "WARN"

    invoke-static {v4, v1, v0, v3}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->event(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 333
    sget-object v0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->aiEndpointToken:[B

    invoke-static {v0, v2}, Ljava/util/Arrays;->fill([BB)V

    .line 334
    sput v2, Lcom/yefeng/majmax/hookprobe/ProbeModule;->aiEndpointPort:I

    .line 335
    new-array v0, v2, [B

    sput-object v0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->aiEndpointToken:[B

    :cond_c
    :goto_9
    return-void
.end method

.method static synthetic lambda$static$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 61
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "majmax-ai-endpoint"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 62
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method public static moduleLanguageTag()Ljava/lang/String;
    .locals 1

    .line 441
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->explicitLanguageTag()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static native nativeApplyNaming([B)I
.end method

.method private static native nativeAutoCommand(Ljava/lang/String;JJJ)V
.end method

.method private static native nativeAutoResults()Ljava/lang/String;
.end method

.method private static native nativeCaptureEndpoint(I[B)V
.end method

.method private static native nativeConfigure(Ljava/lang/String;)I
.end method

.method private static native nativeDrawerFlagReader()V
.end method

.method private static native nativeDrawerRecords()V
.end method

.method private static readUtf8(Ljava/io/File;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 499
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 500
    :try_start_0
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 501
    :try_start_1
    invoke-static {v0, p0}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 502
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 503
    :try_start_2
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    return-object v1

    :catchall_0
    move-exception v1

    .line 499
    :try_start_3
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p0

    :try_start_5
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
.end method

.method private static reportCatalogApplied(Landroid/content/Context;Ljava/io/File;Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;)V
    .locals 5

    .line 272
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    new-instance v1, Ljava/io/File;

    const-string v2, "max_data.yaml"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/high16 p1, 0x80000

    .line 273
    :try_start_1
    invoke-static {v0, p1}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->readBounded(Ljava/io/InputStream;I)[B

    move-result-object p1

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->sha256([B)Ljava/lang/String;

    move-result-object p1

    .line 274
    iget-object v1, p2, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->yamlSha256:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v1, :cond_0

    .line 278
    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    .line 275
    :cond_0
    :try_start_3
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 276
    const-string v2, "version"

    iget-wide v3, p2, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->version:J

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    const-string p2, "sha256"

    invoke-virtual {v1, p2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 277
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object p1, Lcom/yefeng/majmax/hookprobe/ProbeModule;->AI_ENDPOINT_URI:Landroid/net/Uri;

    const-string p2, "catalogApplied"

    const/4 v2, 0x0

    invoke-virtual {p0, p1, p2, v2, v1}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 278
    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 272
    :try_start_5
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_6
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    :catch_0
    :goto_1
    return-void
.end method

.method private static startAiEndpointDiscovery(Landroid/content/Context;)V
    .locals 8

    .line 282
    sget-object v0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->AI_ENDPOINT_POLLING:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 283
    :cond_0
    sget-object v1, Lcom/yefeng/majmax/hookprobe/ProbeModule;->AI_ENDPOINT_EXECUTOR:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/yefeng/majmax/hookprobe/ProbeModule$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lcom/yefeng/majmax/hookprobe/ProbeModule$$ExternalSyntheticLambda3;-><init>(Landroid/content/Context;)V

    const-wide/16 v5, 0xfa

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x0

    invoke-interface/range {v1 .. v7}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    return-void
.end method

.method private static stopForTimedExit()V
    .locals 7

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    .line 344
    :try_start_0
    invoke-static/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->nativeAutoCommand(Ljava/lang/String;JJJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 v0, 0x0

    .line 345
    :try_start_1
    new-array v1, v0, [B

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->nativeCaptureEndpoint(I[B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 346
    :catchall_1
    sget-object v1, Lcom/yefeng/majmax/hookprobe/ProbeModule;->aiEndpointToken:[B

    invoke-static {v1, v0}, Ljava/util/Arrays;->fill([BB)V

    .line 347
    new-array v1, v0, [B

    sput-object v1, Lcom/yefeng/majmax/hookprobe/ProbeModule;->aiEndpointToken:[B

    .line 348
    sput v0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->aiEndpointPort:I

    .line 350
    sget-object v0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->AI_ENDPOINT_EXECUTOR:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    return-void
.end method

.method private static syncHideHandle(Landroid/content/Context;)V
    .locals 6

    .line 420
    :try_start_0
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/HideHandleSettings;->hidden(Landroid/content/Context;)Z

    move-result p0

    .line 421
    sget-boolean v0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->hideHandleHidden:Z

    if-ne p0, v0, :cond_0

    return-void

    .line 422
    :cond_0
    sput-boolean p0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->hideHandleHidden:Z

    .line 423
    const-string v0, "INFO"

    const-string v1, "hook.drawer"

    const-string v2, "HIDE_HANDLE_APPLIED"

    const-string v3, "hideHandle"

    .line 424
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/HideHandleSettings;->describe(Z)Ljava/lang/String;

    move-result-object p0

    const-string v4, "source"

    const-string v5, "drawer"

    filled-new-array {v3, p0, v4, v5}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->fields([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    .line 423
    invoke-static {v0, v1, v2, p0}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->event(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static syncOpponentNaming(Landroid/content/Context;)V
    .locals 6

    .line 376
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 377
    sget-wide v2, Lcom/yefeng/majmax/hookprobe/ProbeModule;->namingCheckedAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3e8

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    return-void

    .line 378
    :cond_0
    sput-wide v0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->namingCheckedAt:J

    .line 381
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->AI_ENDPOINT_URI:Landroid/net/Uri;

    const-string v1, "namingGet"

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2, v2}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_0

    .line 382
    :cond_1
    const-string v0, "naming"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 386
    :goto_0
    invoke-static {v2}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->patchForWire(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_4

    if-eqz v2, :cond_4

    .line 387
    sget-object v0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->appliedNaming:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    .line 390
    :cond_2
    :try_start_1
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->nativeApplyNaming([B)I

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_3

    .line 396
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Opponent naming patch rejected: status="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "MajsoulProbe"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 399
    :cond_3
    sput-object v2, Lcom/yefeng/majmax/hookprobe/ProbeModule;->appliedNaming:Ljava/lang/String;

    .line 401
    invoke-static {v2}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->modeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v2}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->slotsOf(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "mode"

    const-string v2, "slots"

    filled-new-array {v1, p0, v2, v0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->fields([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    .line 400
    const-string v0, "INFO"

    const-string v1, "hook.naming"

    const-string v2, "NAMING_APPLIED"

    invoke-static {v0, v1, v2, p0}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->event(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    :catchall_0
    :cond_4
    :goto_1
    return-void
.end method

.method private static syncUnlockCatalog(Landroid/content/Context;Ljava/util/zip/ZipFile;Ljava/io/File;)Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 240
    const-string v0, "manifest.json"

    const/16 v1, 0x4000

    invoke-static {p1, v0, v1}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->catalogAsset(Ljava/util/zip/ZipFile;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 241
    const-string v1, "unlock-data.json"

    const/high16 v2, 0x80000

    invoke-static {p1, v1, v2}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->catalogAsset(Ljava/util/zip/ZipFile;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x4f

    .line 242
    invoke-static {v0, p1, v1}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->parse(Ljava/lang/String;Ljava/lang/String;I)Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    move-result-object p1

    .line 244
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->AI_ENDPOINT_URI:Landroid/net/Uri;

    const-string v3, "unlockCatalog"

    const/4 v4, 0x0

    invoke-virtual {p0, v0, v3, v4, v4}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 246
    const-string v0, "payload"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v0

    if-eqz v0, :cond_1

    .line 247
    array-length v3, v0

    if-gt v3, v2, :cond_1

    .line 248
    const-string v2, "manifest"

    const-string v3, ""

    .line 249
    invoke-virtual {p0, v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->utf8([B)Ljava/lang/String;

    move-result-object v0

    .line 248
    invoke-static {p0, v0, v1}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->parse(Ljava/lang/String;Ljava/lang/String;I)Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    move-result-object p0

    .line 250
    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->version:J

    iget-wide v2, p1, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->version:J

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->version:J

    iget-wide v2, p1, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->version:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->sha256:Ljava/lang/String;

    iget-object v1, p1, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->sha256:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    move-object p1, p0

    goto :goto_0

    .line 247
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Invalid catalog payload"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 257
    :catch_0
    :cond_2
    :goto_0
    invoke-static {p2, p1}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogInstaller;->install(Ljava/io/File;Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 258
    const-string p0, "CATALOG_INSTALLED"

    goto :goto_1

    :cond_3
    const-string p0, "CATALOG_RETAINED"

    :goto_1
    iget p2, p1, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->skinCount:I

    .line 259
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "version_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p1, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->version:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "count"

    const-string v2, "reason"

    filled-new-array {v1, p2, v2, v0}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->fields([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    .line 258
    const-string v0, "INFO"

    const-string v1, "hook.catalog"

    invoke-static {v0, v1, p0, p2}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->event(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-object p1
.end method

.method private static writeUtf8(Ljava/io/File;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 507
    new-instance v0, Ljava/io/FileOutputStream;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 508
    :try_start_0
    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 509
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 510
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    return-void

    :catchall_0
    move-exception p0

    .line 507
    :try_start_1
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method


# virtual methods
.method public onModuleLoaded(Lio/github/libxposed/api/XposedModuleInterface$ModuleLoadedParam;)V
    .locals 5

    .line 116
    const-string v0, "hook.native"

    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$ModuleLoadedParam;->getProcessName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->hostPackage:Ljava/lang/String;

    .line 117
    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$ModuleLoadedParam;->isSystemServer()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->hostPackage:Ljava/lang/String;

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/GameClients;->supports(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->targetProcess:Z

    if-nez p1, :cond_1

    return-void

    .line 120
    :cond_1
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->getApiVersion()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v1, "moduleVersion"

    const-string v2, "0.9.8"

    const-string v3, "api"

    filled-new-array {v3, p1, v1, v2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->fields([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 119
    const-string v1, "INFO"

    const-string v2, "hook.entry"

    const-string v3, "MODULE_LOADED"

    invoke-static {v1, v2, v3, p1}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->event(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 121
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "API="

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->getApiVersion()I

    move-result v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " framework="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 122
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->getFrameworkName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->getFrameworkVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x4

    .line 121
    const-string v3, "MajsoulProbe"

    invoke-virtual {p0, v2, v3, p1}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    .line 124
    :try_start_0
    const-string p1, "majsoulmodder"

    invoke-static {p1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 125
    const-string p1, "majsoulprobe"

    invoke-static {p1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 126
    const-string p1, "NATIVE_LOADED"

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    invoke-static {v1, v0, p1, v4}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->event(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 127
    const-string p1, "Native Hook and Rust Modder loaded"

    invoke-virtual {p0, v2, v3, p1}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->log(ILjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 129
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "ERROR"

    const-string v4, "NATIVE_LOAD_FAILED"

    invoke-static {v2, v0, v4, v1}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->event(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    const/4 v0, 0x6

    .line 130
    const-string v1, "Cannot load native Hook libraries"

    invoke-virtual {p0, v0, v3, v1, p1}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_1
    return-void
.end method

.method public onPackageReady(Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;)V
    .locals 5

    .line 136
    const-string v0, "MajsoulProbe"

    const-string v1, "hook.entry"

    iget-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->targetProcess:Z

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->hostPackage:Ljava/lang/String;

    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;->isFirstPackage()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 139
    :cond_0
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->hostPackage:Ljava/lang/String;

    invoke-static {p0, v2}, Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat;->install(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    .line 141
    :try_start_0
    const-string v2, "com.soulgamechst.majsoul"

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/ProbeModule;->hostPackage:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 142
    const-string v2, "com.soulgamechst.mahjongsoulsdk.MainActivity"

    goto :goto_0

    .line 143
    :cond_1
    const-string v2, "com.yostar.sdk.bridge.YostarSDKPlayerAct"

    .line 144
    :goto_0
    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    .line 145
    invoke-virtual {p1, v2}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-class v2, Landroid/app/Activity;

    invoke-virtual {p1, v2}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object p1

    .line 146
    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->findOnCreate(Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 147
    invoke-virtual {p0, v2}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object v2

    new-instance v3, Lcom/yefeng/majmax/hookprobe/ProbeModule$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, p1}, Lcom/yefeng/majmax/hookprobe/ProbeModule$$ExternalSyntheticLambda1;-><init>(Lcom/yefeng/majmax/hookprobe/ProbeModule;Ljava/lang/Class;)V

    invoke-interface {v2, v3}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    .line 164
    const-string p1, "INFO"

    const-string v2, "ACTIVITY_HOOK_INSTALLED"

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-static {p1, v1, v2, v3}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->event(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 165
    const-string p1, "Game activity API 102 initialization hook installed"

    const/4 v2, 0x4

    invoke-virtual {p0, v2, v0, p1}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->log(ILjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 167
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "ERROR"

    const-string v4, "ACTIVITY_HOOK_FAILED"

    invoke-static {v3, v1, v4, v2}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->event(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    const/4 v1, 0x6

    .line 168
    const-string v2, "Activity entry changed; Rust Modder cannot be configured"

    invoke-virtual {p0, v1, v0, v2, p1}, Lcom/yefeng/majmax/hookprobe/ProbeModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    return-void
.end method
