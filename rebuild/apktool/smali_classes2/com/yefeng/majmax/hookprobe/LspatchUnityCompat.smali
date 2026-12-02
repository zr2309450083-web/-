.class final Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat;
.super Ljava/lang/Object;
.source "LspatchUnityCompat.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "MajsoulProbe"


# instance fields
.field private final module:Lio/github/libxposed/api/XposedModule;

.field private originDirectory:Landroid/os/ParcelFileDescriptor;

.field private final packageName:Ljava/lang/String;

.field private final reportedFailure:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private unityCodePath:Ljava/lang/String;


# direct methods
.method private constructor <init>(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat;->reportedFailure:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 29
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat;->module:Lio/github/libxposed/api/XposedModule;

    .line 30
    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat;->packageName:Ljava/lang/String;

    return-void
.end method

.method private declared-synchronized codePath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    const-string v0, "LSPatch Unity APK alias: "

    const-string v1, "/proc/self/fd/"

    monitor-enter p0

    .line 66
    :try_start_0
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat;->unityCodePath:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-eqz v2, :cond_0

    monitor-exit p0

    return-object v2

    :cond_0
    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 69
    :try_start_1
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 70
    new-instance v5, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p1

    const-string v6, "lspatch/origin"

    invoke-direct {v5, p1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 71
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    const-string v6, ".apk"

    invoke-virtual {p1, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 72
    invoke-virtual {v5}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {v4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto/16 :goto_0

    .line 75
    :cond_1
    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    sget v5, Landroid/system/OsConstants;->O_RDONLY:I

    sget v6, Landroid/system/OsConstants;->O_CLOEXEC:I

    or-int/2addr v5, v6

    invoke-static {p1, v5, v2}, Landroid/system/Os;->open(Ljava/lang/String;II)Ljava/io/FileDescriptor;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 78
    :try_start_2
    invoke-static {p1}, Landroid/os/ParcelFileDescriptor;->dup(Ljava/io/FileDescriptor;)Landroid/os/ParcelFileDescriptor;

    move-result-object v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 80
    :try_start_3
    invoke-static {p1}, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V

    .line 82
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Landroid/os/ParcelFileDescriptor;->getFd()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "/"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 83
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 89
    iput-object v5, p0, Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat;->originDirectory:Landroid/os/ParcelFileDescriptor;

    .line 90
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat;->unityCodePath:Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 92
    :try_start_4
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat;->module:Lio/github/libxposed/api/XposedModule;

    const-string v4, "MajsoulProbe"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " -> "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x4

    invoke-virtual {v1, v5, v4, v0}, Lio/github/libxposed/api/XposedModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    .line 93
    const-string v0, "INFO"

    const-string v1, "hook.compat"

    const-string v4, "LSPATCH_UNITY_APK_ALIAS_READY"

    const-string v5, "package"

    iget-object v6, p0, Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat;->packageName:Ljava/lang/String;

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    .line 94
    invoke-static {v5}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->fields([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    .line 93
    invoke-static {v0, v1, v4, v5}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->event(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 95
    monitor-exit p0

    return-object p1

    .line 83
    :cond_2
    :try_start_5
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Original APK alias is unreadable"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :catchall_0
    move-exception p1

    move-object v3, v5

    goto :goto_2

    :catch_0
    move-exception p1

    move-object v3, v5

    goto :goto_1

    :catchall_1
    move-exception v0

    .line 80
    :try_start_6
    invoke-static {p1}, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V

    .line 81
    throw v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 73
    :cond_3
    :goto_0
    monitor-exit p0

    return-object p2

    :catchall_2
    move-exception p1

    goto :goto_2

    :catch_1
    move-exception p1

    .line 97
    :goto_1
    :try_start_7
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat;->reportedFailure:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 98
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat;->module:Lio/github/libxposed/api/XposedModule;

    const-string v1, "MajsoulProbe"

    const-string v2, "Cannot prepare original APK alias for Unity"

    const/4 v4, 0x5

    invoke-virtual {v0, v4, v1, v2, p1}, Lio/github/libxposed/api/XposedModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :cond_4
    if-eqz v3, :cond_5

    .line 104
    :try_start_8
    invoke-virtual {v3}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_2
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 100
    :catch_2
    :cond_5
    monitor-exit p0

    return-object p2

    :goto_2
    if-eqz v3, :cond_6

    .line 104
    :try_start_9
    invoke-virtual {v3}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_3
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 108
    :catch_3
    :cond_6
    :try_start_a
    throw p1

    :catchall_3
    move-exception p1

    monitor-exit p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    throw p1
.end method

.method static install(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V
    .locals 4

    .line 34
    new-instance v0, Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat;

    invoke-direct {v0, p0, p1}, Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat;-><init>(Lio/github/libxposed/api/XposedModule;Ljava/lang/String;)V

    .line 36
    :try_start_0
    const-string v1, "android.app.ContextImpl"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getPackageCodePath"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    .line 37
    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 38
    invoke-virtual {p0, v1}, Lio/github/libxposed/api/XposedModule;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object v1

    new-instance v2, Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1, v0}, Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat;)V

    invoke-interface {v1, v2}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 50
    const-string v0, "MajsoulProbe"

    const-string v1, "Cannot install LSPatch Unity compatibility hook"

    const/4 v2, 0x5

    invoke-virtual {p0, v2, v0, v1, p1}, Lio/github/libxposed/api/XposedModule;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method private static isUnityNativeRender()Z
    .locals 7

    .line 55
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 56
    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->isNativeMethod()Z

    move-result v5

    if-eqz v5, :cond_0

    const-string v5, "com.unity3d.player.UnityPlayer"

    .line 57
    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const-string v5, "nativeRender"

    .line 58
    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method static synthetic lambda$install$0(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 39
    invoke-interface {p2}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object v0

    .line 40
    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_1

    move-object v1, v0

    check-cast v1, Ljava/lang/String;

    const-string v2, "/cache/lspatch/origin/"

    .line 41
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 42
    invoke-interface {p2}, Lio/github/libxposed/api/XposedInterface$Chain;->getThisObject()Ljava/lang/Object;

    move-result-object p2

    instance-of v2, p2, Landroid/content/Context;

    if-eqz v2, :cond_1

    check-cast p2, Landroid/content/Context;

    .line 43
    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 44
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat;->isUnityNativeRender()Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    .line 47
    :cond_0
    invoke-direct {p1, p2, v1}, Lcom/yefeng/majmax/hookprobe/LspatchUnityCompat;->codePath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    return-object v0
.end method
