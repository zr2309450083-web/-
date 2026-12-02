.class final Lcom/yefeng/majmax/hookprobe/GameDisplayGate;
.super Ljava/lang/Object;
.source "GameDisplayGate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;,
        Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Listener;
    }
.end annotation


# static fields
.field private static final ENDPOINT:Landroid/net/Uri;

.field static final RETRY_DELAYS_MS:[J

.field static final SOURCE_SELECTION:I = 0x2

.field static final SOURCE_SERVICE:I = 0x1

.field static final SOURCE_UNKNOWN:I


# instance fields
.field private attempt:I

.field private decided:Z

.field private handedOver:Z

.field private volatile lastContext:Landroid/content/Context;

.field private final listener:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Listener;

.field private final lock:Ljava/lang/Object;

.field private final main:Landroid/os/Handler;

.field private mode:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

.field private nonce:Ljava/lang/String;

.field private overlayError:Ljava/lang/String;

.field private final querying:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private retryArmed:Z

.field private final retryTick:Ljava/lang/Runnable;

.field private source:I


# direct methods
.method public static synthetic $r8$lambda$cpe2gYlypgQgNF4Kg_3ndRVuMQI(Lcom/yefeng/majmax/hookprobe/GameDisplayGate;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->lambda$requestMode$2(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic $r8$lambda$gaJpfgq_OsiMbRqaDiY-JWTlT8w(Lcom/yefeng/majmax/hookprobe/GameDisplayGate;Landroid/os/Bundle;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->lambda$requestMode$1(Landroid/os/Bundle;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetlastContext(Lcom/yefeng/majmax/hookprobe/GameDisplayGate;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->lastContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlock(Lcom/yefeng/majmax/hookprobe/GameDisplayGate;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->lock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputretryArmed(Lcom/yefeng/majmax/hookprobe/GameDisplayGate;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->retryArmed:Z

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 57
    const-string v0, "content://com.yefeng.majmax.hookprobe.ai/capture"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->ENDPOINT:Landroid/net/Uri;

    const/4 v0, 0x4

    .line 60
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->RETRY_DELAYS_MS:[J

    return-void

    nop

    :array_0
    .array-data 8
        0x1f4
        0x3e8
        0x7d0
        0xfa0
    .end array-data
.end method

.method constructor <init>(Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Listener;)V
    .locals 1

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->querying:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 66
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->lock:Ljava/lang/Object;

    .line 68
    sget-object v0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;->UNKNOWN:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->mode:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    const/4 v0, 0x0

    .line 69
    iput v0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->source:I

    .line 70
    const-string v0, ""

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->nonce:Ljava/lang/String;

    .line 71
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->overlayError:Ljava/lang/String;

    .line 79
    new-instance v0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$1;

    invoke-direct {v0, p0}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$1;-><init>(Lcom/yefeng/majmax/hookprobe/GameDisplayGate;)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->retryTick:Ljava/lang/Runnable;

    .line 91
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->listener:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Listener;

    .line 92
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->main:Landroid/os/Handler;

    return-void
.end method

.method static forHook(Ljava/lang/Runnable;)Lcom/yefeng/majmax/hookprobe/GameDisplayGate;
    .locals 2

    .line 100
    new-instance v0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;

    new-instance v1, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;)V

    invoke-direct {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;-><init>(Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Listener;)V

    return-object v0
.end method

.method static synthetic lambda$forHook$0(Ljava/lang/Runnable;)V
    .locals 0

    .line 100
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private synthetic lambda$requestMode$1(Landroid/os/Bundle;)V
    .locals 2

    .line 162
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->querying:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    if-eqz p1, :cond_0

    .line 163
    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->apply(Landroid/os/Bundle;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 164
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->maybeHandOver()V

    goto :goto_0

    .line 166
    :cond_0
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->scheduleRetry()V

    :goto_0
    return-void
.end method

.method private synthetic lambda$requestMode$2(Landroid/content/Context;)V
    .locals 4

    const/4 v0, 0x0

    .line 156
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    sget-object v1, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->ENDPOINT:Landroid/net/Uri;

    const-string v2, "displayMode"

    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    .line 161
    :catch_0
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->main:Landroid/os/Handler;

    new-instance v1, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$$ExternalSyntheticLambda1;-><init>(Lcom/yefeng/majmax/hookprobe/GameDisplayGate;Landroid/os/Bundle;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private maybeHandOver()V
    .locals 3

    .line 248
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 249
    :try_start_0
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->handedOver:Z

    if-nez v1, :cond_1

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->decided:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->mode:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    sget-object v2, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;->HOOK:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    .line 250
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->handedOver:Z

    .line 251
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 252
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->listener:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Listener;

    invoke-interface {p0}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Listener;->onHookModeConfirmed()V

    return-void

    .line 249
    :cond_1
    :goto_0
    :try_start_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    .line 251
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private scheduleRetry()V
    .locals 6

    .line 236
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 237
    :try_start_0
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->decided:Z

    if-nez v1, :cond_2

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->retryArmed:Z

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->lastContext:Landroid/content/Context;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    .line 238
    iput-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->retryArmed:Z

    .line 239
    iget v2, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->attempt:I

    sget-object v3, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->RETRY_DELAYS_MS:[J

    array-length v4, v3

    sub-int/2addr v4, v1

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 240
    aget-wide v4, v3, v2

    .line 241
    iget v2, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->attempt:I

    array-length v3, v3

    if-ge v2, v3, :cond_1

    add-int/2addr v2, v1

    iput v2, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->attempt:I

    .line 242
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 243
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->retryTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 244
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->main:Landroid/os/Handler;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->retryTick:Ljava/lang/Runnable;

    invoke-virtual {v0, p0, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 237
    :cond_2
    :goto_0
    :try_start_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    .line 242
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private updateOverlayErrorLocked(Landroid/os/Bundle;)V
    .locals 2

    .line 229
    const-string v0, "overlayError"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    move-object v1, p1

    .line 230
    :goto_0
    iput-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->overlayError:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method apply(Landroid/os/Bundle;)Z
    .locals 14

    const-string v0, "mode="

    if-nez p1, :cond_0

    .line 189
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->isDecided()Z

    move-result p0

    return p0

    .line 190
    :cond_0
    const-string v1, "unreachable"

    const-string v2, "state"

    const-string v3, ""

    invoke-virtual {p1, v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->isDecided()Z

    move-result p0

    return p0

    .line 191
    :cond_1
    const-string v1, "mode"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2

    .line 192
    const-string v1, "displayMode"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_2
    if-nez v1, :cond_3

    .line 193
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->isDecided()Z

    move-result p0

    return p0

    .line 195
    :cond_3
    const-string v2, "overlay"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    sget-object v2, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;->OVERLAY:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    goto :goto_0

    .line 196
    :cond_4
    const-string v2, "hook"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    sget-object v2, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;->HOOK:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    .line 198
    :goto_0
    const-string v3, "displaySource"

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_5

    .line 199
    const-string v5, "displaySource"

    invoke-virtual {p1, v5, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    goto :goto_1

    :cond_5
    const/4 v5, -0x1

    :goto_1
    if-eqz v3, :cond_6

    if-nez v5, :cond_6

    .line 203
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->isDecided()Z

    move-result p0

    return p0

    .line 205
    :cond_6
    const-string v6, "displayNonce"

    const-string v7, ""

    invoke-virtual {p1, v6, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_7

    .line 206
    const-string v6, ""

    .line 207
    :cond_7
    iget-object v7, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->lock:Ljava/lang/Object;

    monitor-enter v7

    .line 211
    :try_start_0
    iget-boolean v8, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->decided:Z

    const/4 v9, 0x1

    if-eqz v8, :cond_8

    .line 212
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->updateOverlayErrorLocked(Landroid/os/Bundle;)V

    .line 213
    monitor-exit v7

    return v9

    .line 215
    :cond_8
    const-string v8, "INFO"

    const-string v10, "hook.display"

    const-string v11, "DISPLAY_DECIDED"

    const-string v12, "reason"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " source="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v12, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 216
    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->fields([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 215
    invoke-static {v8, v10, v11, v0}, Lcom/yefeng/majmax/hookprobe/HookDiagnostics;->event(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 217
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->mode:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    .line 218
    iput-object v6, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->nonce:Ljava/lang/String;

    if-eqz v3, :cond_9

    goto :goto_2

    :cond_9
    move v5, v4

    .line 219
    :goto_2
    iput v5, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->source:I

    .line 220
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->updateOverlayErrorLocked(Landroid/os/Bundle;)V

    .line 221
    iput-boolean v9, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->decided:Z

    .line 222
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->managerAvailable()V

    .line 223
    iput v4, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->attempt:I

    .line 224
    monitor-exit v7

    return v9

    :catchall_0
    move-exception p0

    .line 225
    monitor-exit v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 197
    :cond_a
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->isDecided()Z

    move-result p0

    return p0
.end method

.method describe()Ljava/lang/String;
    .locals 4

    const-string v0, "mode="

    .line 257
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->lock:Ljava/lang/Object;

    monitor-enter v1

    .line 258
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 259
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->mode:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;->name()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 260
    const-string v0, ";source="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->source:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 261
    const-string v0, ";decided="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v3, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->decided:Z

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 262
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->overlayError:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, ";error="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->overlayError:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 263
    :cond_0
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    monitor-exit v1

    return-object p0

    :catchall_0
    move-exception p0

    .line 264
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method getMode()Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->mode:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method getOverlayError()Ljava/lang/String;
    .locals 1

    .line 112
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->overlayError:Ljava/lang/String;

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method getSource()I
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->source:I

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method hookSelected()Z
    .locals 2

    .line 122
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->decided:Z

    if-eqz v1, :cond_0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->mode:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    sget-object v1, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;->HOOK:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    if-ne p0, v1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method isDecided()Z
    .locals 1

    .line 117
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->decided:Z

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method overlaySelected()Z
    .locals 2

    .line 130
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->decided:Z

    if-eqz v1, :cond_0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->mode:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    sget-object v1, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;->OVERLAY:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    if-ne p0, v1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method requestMode(Landroid/content/Context;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    .line 144
    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->lastContext:Landroid/content/Context;

    .line 146
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->lock:Ljava/lang/Object;

    monitor-enter p1

    :try_start_0
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->decided:Z

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    .line 148
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->maybeHandOver()V

    return-void

    .line 151
    :cond_1
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->querying:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p1

    if-nez p1, :cond_2

    return-void

    .line 152
    :cond_2
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate;->lastContext:Landroid/content/Context;

    .line 153
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, p1}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$$ExternalSyntheticLambda2;-><init>(Lcom/yefeng/majmax/hookprobe/GameDisplayGate;Landroid/content/Context;)V

    const-string p0, "majmax-display-mode"

    invoke-direct {v0, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 170
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 171
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    :catchall_0
    move-exception p0

    .line 146
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method
