.class public Lai/onnxruntime/telemetry/HttpClient;
.super Ljava/lang/Object;
.source "HttpClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lai/onnxruntime/telemetry/HttpClient$Configuration;,
        Lai/onnxruntime/telemetry/HttpClient$FutureShim;
    }
.end annotation


# static fields
.field private static final ANDROID_DEVICE_CLASS_PC:Ljava/lang/String; = "Android.PC"

.field private static final ANDROID_DEVICE_CLASS_PHONE:Ljava/lang/String; = "Android.Phone"

.field private static final MAX_HTTP_THREADS:I = 0x2


# instance fields
.field private m_callback:Lai/onnxruntime/telemetry/ConnectivityCallback;

.field private m_connectivityManager:Landroid/net/ConnectivityManager;

.field private final m_context:Landroid/content/Context;

.field private final m_executor:Ljava/util/concurrent/ExecutorService;

.field private m_power_receiver:Lai/onnxruntime/telemetry/PowerInfoReceiver;

.field private final m_requestFactory:Lai/onnxruntime/telemetry/HttpClientRequest$Factory;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 210
    new-instance v0, Lai/onnxruntime/telemetry/HttpClientRequest$Factory$AndroidUrlConnection;

    invoke-direct {v0}, Lai/onnxruntime/telemetry/HttpClientRequest$Factory$AndroidUrlConnection;-><init>()V

    new-instance v1, Lai/onnxruntime/telemetry/HttpClient$Configuration$Default;

    invoke-direct {v1}, Lai/onnxruntime/telemetry/HttpClient$Configuration$Default;-><init>()V

    invoke-direct {p0, p1, v0, v1}, Lai/onnxruntime/telemetry/HttpClient;-><init>(Landroid/content/Context;Lai/onnxruntime/telemetry/HttpClientRequest$Factory;Lai/onnxruntime/telemetry/HttpClient$Configuration;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lai/onnxruntime/telemetry/HttpClientRequest$Factory;)V
    .locals 1

    .line 214
    new-instance v0, Lai/onnxruntime/telemetry/HttpClient$Configuration$Default;

    invoke-direct {v0}, Lai/onnxruntime/telemetry/HttpClient$Configuration$Default;-><init>()V

    invoke-direct {p0, p1, p2, v0}, Lai/onnxruntime/telemetry/HttpClient;-><init>(Landroid/content/Context;Lai/onnxruntime/telemetry/HttpClientRequest$Factory;Lai/onnxruntime/telemetry/HttpClient$Configuration;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lai/onnxruntime/telemetry/HttpClientRequest$Factory;Lai/onnxruntime/telemetry/HttpClient$Configuration;)V
    .locals 1

    .line 217
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 218
    iput-object p1, p0, Lai/onnxruntime/telemetry/HttpClient;->m_context:Landroid/content/Context;

    .line 219
    iput-object p2, p0, Lai/onnxruntime/telemetry/HttpClient;->m_requestFactory:Lai/onnxruntime/telemetry/HttpClientRequest$Factory;

    .line 220
    const-string/jumbo p2, "java.io.tmpdir"

    invoke-static {p2}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 221
    invoke-virtual {p0, p2}, Lai/onnxruntime/telemetry/HttpClient;->setCacheFilePath(Ljava/lang/String;)V

    .line 222
    invoke-interface {p3}, Lai/onnxruntime/telemetry/HttpClient$Configuration;->isInitializeDeviceInfo()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 223
    invoke-direct {p0, p1}, Lai/onnxruntime/telemetry/HttpClient;->calculateID(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    sget-object p3, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {p0, p2, p3, v0}, Lai/onnxruntime/telemetry/HttpClient;->setDeviceInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 225
    :cond_0
    invoke-direct {p0, p1}, Lai/onnxruntime/telemetry/HttpClient;->calculateAndSetSystemInfo(Landroid/content/Context;)V

    .line 226
    invoke-virtual {p0}, Lai/onnxruntime/telemetry/HttpClient;->createExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p2

    iput-object p2, p0, Lai/onnxruntime/telemetry/HttpClient;->m_executor:Ljava/util/concurrent/ExecutorService;

    .line 227
    invoke-virtual {p0}, Lai/onnxruntime/telemetry/HttpClient;->createClientInstance()V

    .line 229
    invoke-virtual {p0}, Lai/onnxruntime/telemetry/HttpClient;->hasConnectivityManager()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 230
    const-string/jumbo p2, "android.permission.ACCESS_NETWORK_STATE"

    invoke-virtual {p1, p2}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p2

    if-nez p2, :cond_1

    .line 233
    :try_start_0
    const-string/jumbo p2, "connectivity"

    .line 234
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/ConnectivityManager;

    iput-object p2, p0, Lai/onnxruntime/telemetry/HttpClient;->m_connectivityManager:Landroid/net/ConnectivityManager;

    if-eqz p2, :cond_1

    .line 236
    invoke-virtual {p2}, Landroid/net/ConnectivityManager;->isActiveNetworkMetered()Z

    move-result p2

    .line 237
    new-instance p3, Lai/onnxruntime/telemetry/ConnectivityCallback;

    invoke-direct {p3, p0, p2}, Lai/onnxruntime/telemetry/ConnectivityCallback;-><init>(Lai/onnxruntime/telemetry/HttpClient;Z)V

    iput-object p3, p0, Lai/onnxruntime/telemetry/HttpClient;->m_callback:Lai/onnxruntime/telemetry/ConnectivityCallback;

    .line 238
    invoke-virtual {p0, p2}, Lai/onnxruntime/telemetry/HttpClient;->onCostChange(Z)V

    .line 239
    iget-object p2, p0, Lai/onnxruntime/telemetry/HttpClient;->m_connectivityManager:Landroid/net/ConnectivityManager;

    iget-object p3, p0, Lai/onnxruntime/telemetry/HttpClient;->m_callback:Lai/onnxruntime/telemetry/ConnectivityCallback;

    invoke-virtual {p2, p3}, Landroid/net/ConnectivityManager;->registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 256
    :catch_0
    :cond_1
    new-instance p2, Lai/onnxruntime/telemetry/PowerInfoReceiver;

    invoke-direct {p2, p0}, Lai/onnxruntime/telemetry/PowerInfoReceiver;-><init>(Lai/onnxruntime/telemetry/HttpClient;)V

    iput-object p2, p0, Lai/onnxruntime/telemetry/HttpClient;->m_power_receiver:Lai/onnxruntime/telemetry/PowerInfoReceiver;

    .line 257
    new-instance p2, Landroid/content/IntentFilter;

    const-string/jumbo p3, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {p2, p3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 258
    iget-object p3, p0, Lai/onnxruntime/telemetry/HttpClient;->m_power_receiver:Lai/onnxruntime/telemetry/PowerInfoReceiver;

    invoke-virtual {p1, p3, p2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 260
    iget-object p0, p0, Lai/onnxruntime/telemetry/HttpClient;->m_power_receiver:Lai/onnxruntime/telemetry/PowerInfoReceiver;

    invoke-virtual {p0, p1, p2}, Lai/onnxruntime/telemetry/PowerInfoReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V

    :cond_2
    return-void
.end method

.method private calculateAndSetSystemInfo(Landroid/content/Context;)V
    .locals 10

    .line 281
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 284
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_0

    .line 289
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 290
    iget-object v1, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    goto :goto_1

    .line 292
    :cond_0
    const-string v1, ""

    :goto_1
    move-object v4, v1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget-object v1, v1, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-static {v1}, Lai/onnxruntime/telemetry/HttpClient;->getLanguageTag(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 294
    invoke-static {}, Lai/onnxruntime/telemetry/HttpClient;->getTimeZone()Ljava/lang/String;

    move-result-object v8

    .line 296
    invoke-direct {p0, p1}, Lai/onnxruntime/telemetry/HttpClient;->getDeviceClass(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v9

    .line 298
    sget-object p1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    if-nez p1, :cond_1

    .line 300
    const-string p1, "GECOS III"

    :cond_1
    move-object v6, p1

    .line 302
    sget-object p1, Landroid/os/Build$VERSION;->INCREMENTAL:Ljava/lang/String;

    filled-new-array {v6, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "%s %s"

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 303
    const-string p1, "A:%s"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 304
    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    move-object v2, p0

    .line 303
    invoke-virtual/range {v2 .. v9}, Lai/onnxruntime/telemetry/HttpClient;->setSystemInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private calculateID(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 317
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 320
    :try_start_0
    const-string/jumbo p1, "android_id"

    invoke-static {p0, p1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 322
    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    if-nez p0, :cond_0

    .line 325
    const-string p0, ""

    return-object p0

    .line 327
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "a:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getDeviceClass(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 332
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    const/4 p1, 0x3

    invoke-virtual {p0, p1}, Landroid/content/res/Configuration;->isLayoutSizeAtLeast(I)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 333
    const-string p0, "Android.PC"

    return-object p0

    .line 335
    :cond_0
    const-string p0, "Android.Phone"

    return-object p0
.end method

.method private static getLanguageTag(Ljava/util/Locale;)Ljava/lang/String;
    .locals 0

    .line 267
    invoke-virtual {p0}, Ljava/util/Locale;->toLanguageTag()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getTimeZone()Ljava/lang/String;
    .locals 4

    .line 273
    const-string v0, "GMT"

    .line 274
    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    .line 275
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string/jumbo v2, "Z"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {v1, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 276
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    .line 277
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v1, v1, -0x2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x3a

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public native createClientInstance()V
.end method

.method protected createExecutor()Ljava/util/concurrent/ExecutorService;
    .locals 0

    const/4 p0, 0x2

    .line 340
    invoke-static {p0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object p0

    return-object p0
.end method

.method public createTask(Ljava/lang/String;Ljava/lang/String;[BLjava/lang/String;[I[B)Ljava/util/concurrent/FutureTask;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[B",
            "Ljava/lang/String;",
            "[I[B)",
            "Ljava/util/concurrent/FutureTask<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 395
    :try_start_0
    new-instance v6, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;

    invoke-direct {v6, p5, p6}, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;-><init>([I[B)V

    .line 396
    iget-object v0, p0, Lai/onnxruntime/telemetry/HttpClient;->m_requestFactory:Lai/onnxruntime/telemetry/HttpClientRequest$Factory;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-interface/range {v0 .. v6}, Lai/onnxruntime/telemetry/HttpClientRequest$Factory;->create(Lai/onnxruntime/telemetry/HttpClient;Ljava/lang/String;Ljava/lang/String;[BLjava/lang/String;Lai/onnxruntime/telemetry/HttpClientRequest$Headers;)Lai/onnxruntime/telemetry/HttpClientRequest;

    move-result-object p0

    .line 397
    new-instance p1, Lai/onnxruntime/telemetry/HttpClient$FutureShim;

    invoke-direct {p1, p0}, Lai/onnxruntime/telemetry/HttpClient$FutureShim;-><init>(Lai/onnxruntime/telemetry/HttpClientRequest;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public native deleteClientInstance()V
.end method

.method public native dispatchCallback(Ljava/lang/String;I[Ljava/lang/Object;[B)V
.end method

.method public executeTask(Ljava/util/concurrent/FutureTask;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/FutureTask<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 405
    iget-object p0, p0, Lai/onnxruntime/telemetry/HttpClient;->m_executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public finalize()V
    .locals 3

    .line 349
    iget-object v0, p0, Lai/onnxruntime/telemetry/HttpClient;->m_callback:Lai/onnxruntime/telemetry/ConnectivityCallback;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 350
    iget-object v2, p0, Lai/onnxruntime/telemetry/HttpClient;->m_connectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v2, v0}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 351
    iput-object v1, p0, Lai/onnxruntime/telemetry/HttpClient;->m_callback:Lai/onnxruntime/telemetry/ConnectivityCallback;

    .line 353
    :cond_0
    iget-object v0, p0, Lai/onnxruntime/telemetry/HttpClient;->m_context:Landroid/content/Context;

    iget-object v2, p0, Lai/onnxruntime/telemetry/HttpClient;->m_power_receiver:Lai/onnxruntime/telemetry/PowerInfoReceiver;

    invoke-virtual {v0, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 354
    iput-object v1, p0, Lai/onnxruntime/telemetry/HttpClient;->m_power_receiver:Lai/onnxruntime/telemetry/PowerInfoReceiver;

    .line 355
    invoke-virtual {p0}, Lai/onnxruntime/telemetry/HttpClient;->deleteClientInstance()V

    .line 356
    iget-object p0, p0, Lai/onnxruntime/telemetry/HttpClient;->m_executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    return-void
.end method

.method protected hasConnectivityManager()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public newUrl(Ljava/lang/String;)Ljava/net/URL;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/MalformedURLException;
        }
    .end annotation

    .line 360
    new-instance p0, Ljava/net/URL;

    invoke-direct {p0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    return-object p0
.end method

.method public native onCostChange(Z)V
.end method

.method public native onPowerChange(ZZ)V
.end method

.method public native setCacheFilePath(Ljava/lang/String;)V
.end method

.method public native setDeviceInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public native setSystemInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end method
