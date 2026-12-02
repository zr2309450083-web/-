.class final Lcom/yefeng/majmax/hookprobe/HookDiagnostics;
.super Ljava/lang/Object;
.source "HookDiagnostics.java"


# static fields
.field private static final QUEUE:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private static final SEQUENCE:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final SESSION:Ljava/lang/String;

.field private static final URI:Landroid/net/Uri;

.field private static final WRITER:Ljava/util/concurrent/ScheduledExecutorService;

.field private static volatile appContext:Landroid/content/Context;

.field private static dropped:J

.field private static scheduled:Z


# direct methods
.method public static synthetic $r8$lambda$-hr7zvU8903IIKLgGBI3K6K-rss()V
    .locals 0

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->flush()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 23
    const-string v0, "content://com.yefeng.majmax.hookprobe.ai/capture"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->URI:Landroid/net/Uri;

    .line 24
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->SESSION:Ljava/lang/String;

    .line 25
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->SEQUENCE:Ljava/util/concurrent/atomic/AtomicLong;

    .line 26
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->QUEUE:Ljava/util/ArrayDeque;

    .line 27
    new-instance v0, Lcom/yefeng/majmax/hookprobe/HookDiagnostics$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->WRITER:Ljava/util/concurrent/ScheduledExecutorService;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static declared-synchronized event(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 6

    const-class v0, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;

    monitor-enter v0

    .line 56
    :try_start_0
    sget-object v1, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->QUEUE:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->size()I

    move-result v2

    const/16 v3, 0x80

    if-lt v2, v3, :cond_0

    .line 57
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    .line 58
    sget-wide v2, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->dropped:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    sput-wide v2, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->dropped:J

    .line 60
    :cond_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 62
    :try_start_1
    const-string v3, "schema"

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 63
    const-string v3, "timeUtcMs"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 64
    const-string v3, "session"

    sget-object v4, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->SESSION:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 65
    const-string v3, "seq"

    sget-object v4, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->SEQUENCE:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v4

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 66
    const-string v3, "level"

    invoke-virtual {v2, v3, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 67
    const-string p0, "component"

    invoke-virtual {v2, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 68
    const-string p0, "code"

    invoke-virtual {v2, p0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 69
    const-string p0, "fields"

    if-nez p3, :cond_1

    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    :cond_1
    invoke-virtual {v2, p0, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 70
    invoke-virtual {v1, v2}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 74
    :try_start_2
    sget-object p0, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->appContext:Landroid/content/Context;

    if-eqz p0, :cond_2

    sget-boolean p0, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->scheduled:Z

    if-nez p0, :cond_2

    sget-object p0, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->appContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->start(Landroid/content/Context;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 75
    :cond_2
    monitor-exit v0

    return-void

    .line 72
    :catch_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method static varargs fields([Ljava/lang/Object;)Lorg/json/JSONObject;
    .locals 4

    .line 39
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const/4 v1, 0x0

    :goto_0
    add-int/lit8 v2, v1, 0x1

    .line 41
    :try_start_0
    array-length v3, p0

    if-ge v2, v3, :cond_0

    aget-object v3, p0, v1

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    aget-object v2, p0, v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    :catch_0
    :cond_0
    return-object v0
.end method

.method private static flush()V
    .locals 10

    .line 78
    sget-object v0, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->appContext:Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    .line 81
    :cond_0
    const-class v1, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;

    monitor-enter v1

    .line 82
    :try_start_0
    sget-wide v2, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->dropped:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_1

    sget-object v2, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->QUEUE:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->size()I

    move-result v2

    const/16 v3, 0x80

    if-ge v2, v3, :cond_1

    .line 83
    sget-wide v2, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->dropped:J

    .line 84
    sput-wide v4, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->dropped:J

    .line 85
    const-string v6, "WARN"

    const-string v7, "hook.capture"

    const-string v8, "LOG_DROPPED"

    const-string v9, "count"

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v9, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->fields([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v6, v7, v8, v2}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->event(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 87
    :cond_1
    sget-object v2, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->QUEUE:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    monitor-exit v1

    return-void

    .line 88
    :cond_2
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 89
    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->persist(Landroid/content/Context;)V

    .line 90
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 92
    :try_start_1
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    const/4 v2, 0x0

    .line 93
    :goto_0
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    const/16 v7, 0x40

    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    if-ge v2, v6, :cond_3

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 94
    :cond_3
    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    array-length v2, v2

    const/high16 v3, 0x10000

    if-le v2, v3, :cond_4

    return-void

    .line 95
    :cond_4
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 96
    const-string v3, "records"

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v3, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->URI:Landroid/net/Uri;

    const-string v6, "hookDiagnostics"

    const/4 v7, 0x0

    invoke-virtual {v1, v3, v6, v7, v2}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v1

    const-wide/16 v2, -0x1

    if-nez v1, :cond_5

    goto :goto_1

    .line 98
    :cond_5
    const-string v6, "ackSeq"

    invoke-virtual {v1, v6, v2, v3}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    :goto_1
    cmp-long v1, v2, v4

    if-gez v1, :cond_6

    return-void

    .line 100
    :cond_6
    const-class v1, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;

    monitor-enter v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 101
    :goto_2
    :try_start_2
    sget-object v4, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->QUEUE:Ljava/util/ArrayDeque;

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_7

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/json/JSONObject;

    const-string v6, "seq"

    const-wide v7, 0x7fffffffffffffffL

    invoke-virtual {v5, v6, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    cmp-long v5, v5, v2

    if-gtz v5, :cond_7

    .line 102
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    goto :goto_2

    .line 104
    :cond_7
    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->persist(Landroid/content/Context;)V

    .line 105
    monitor-exit v1

    goto :goto_3

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    :goto_3
    return-void

    :catchall_2
    move-exception v0

    .line 90
    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    throw v0
.end method

.method static synthetic lambda$static$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 28
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "majmax-hook-diagnostics"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 29
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method private static loadSpool()V
    .locals 11

    .line 112
    sget-object v0, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->appContext:Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    .line 114
    :cond_0
    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->spool(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 115
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    .line 117
    :cond_1
    :try_start_0
    new-instance v1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    invoke-static {v2}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 118
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 119
    const-class v1, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v3, 0x0

    .line 120
    :goto_0
    :try_start_1
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_3

    sget-object v4, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->QUEUE:Ljava/util/ArrayDeque;

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->size()I

    move-result v5

    const/16 v6, 0x80

    if-ge v5, v6, :cond_3

    .line 121
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 122
    const-string v6, "schema"

    const/4 v7, -0x1

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    const/4 v7, 0x1

    if-ne v6, v7, :cond_2

    .line 123
    invoke-virtual {v4, v5}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 124
    sget-object v4, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->SEQUENCE:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v6

    const-string v8, "seq"

    const-wide/16 v9, 0x0

    invoke-virtual {v5, v8, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 127
    :cond_3
    monitor-exit v1

    goto :goto_1

    :catchall_0
    move-exception v2

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 128
    :catchall_1
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :goto_1
    return-void
.end method

.method private static persist(Landroid/content/Context;)V
    .locals 7

    .line 133
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 134
    sget-object v1, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->QUEUE:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 135
    :cond_0
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->spool(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    .line 136
    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v3, "hook-diagnostics.tmp"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 137
    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/nio/file/OpenOption;

    invoke-static {p0, v0, v4}, Ljava/nio/file/Files;->write(Ljava/nio/file/Path;[B[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x1

    .line 139
    :try_start_1
    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v4

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/nio/file/CopyOption;

    sget-object v6, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v6, v5, v3

    sget-object v6, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    aput-object v6, v5, p0

    invoke-static {v0, v4, v5}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    :try_end_1
    .catch Ljava/nio/file/AtomicMoveNotSupportedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 143
    :catch_0
    :try_start_2
    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    new-array p0, p0, [Ljava/nio/file/CopyOption;

    sget-object v2, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v2, p0, v3

    invoke-static {v0, v1, p0}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    :goto_1
    return-void
.end method

.method private static spool(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 150
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "hook-diagnostics.json"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static declared-synchronized start(Landroid/content/Context;)V
    .locals 8

    const-class v0, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;

    monitor-enter v0

    .line 47
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->appContext:Landroid/content/Context;

    .line 48
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->loadSpool()V

    .line 49
    sget-boolean p0, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->scheduled:Z

    if-nez p0, :cond_0

    const/4 p0, 0x1

    .line 50
    sput-boolean p0, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->scheduled:Z

    .line 51
    sget-object v1, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->WRITER:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/yefeng/majmax/hookprobe/HookDiagnostics$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics$$ExternalSyntheticLambda0;-><init>()V

    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x2

    invoke-interface/range {v1 .. v7}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 53
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method
