.class public final Lcom/yefeng/majmax/hookprobe/manager/AiEndpointProvider;
.super Landroid/content/ContentProvider;
.source "AiEndpointProvider.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAiEndpointProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AiEndpointProvider.kt\ncom/yefeng/majmax/hookprobe/manager/AiEndpointProvider\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,738:1\n1#2:739\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\u0008\u0007\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u0004\u001a\u00020\u0005H\u0016J&\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0008\u0010\n\u001a\u0004\u0018\u00010\t2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0007H\u0016J.\u0010\u000c\u001a\u0004\u0018\u00010\u00072\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u0008\u001a\u00020\t2\u0008\u0010\n\u001a\u0004\u0018\u00010\t2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0007H\u0002JO\u0010\u000f\u001a\u0004\u0018\u00010\u00102\u0006\u0010\u0011\u001a\u00020\u00122\u0010\u0010\u0013\u001a\u000c\u0012\u0006\u0008\u0001\u0012\u00020\t\u0018\u00010\u00142\u0008\u0010\u0015\u001a\u0004\u0018\u00010\t2\u0010\u0010\u0016\u001a\u000c\u0012\u0006\u0008\u0001\u0012\u00020\t\u0018\u00010\u00142\u0008\u0010\u0017\u001a\u0004\u0018\u00010\tH\u0016\u00a2\u0006\u0002\u0010\u0018J\u0012\u0010\u0019\u001a\u0004\u0018\u00010\t2\u0006\u0010\u0011\u001a\u00020\u0012H\u0016J\u001c\u0010\u001a\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u0011\u001a\u00020\u00122\u0008\u0010\u001b\u001a\u0004\u0018\u00010\u001cH\u0016J1\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u0011\u001a\u00020\u00122\u0008\u0010\u0015\u001a\u0004\u0018\u00010\t2\u0010\u0010\u0016\u001a\u000c\u0012\u0006\u0008\u0001\u0012\u00020\t\u0018\u00010\u0014H\u0016\u00a2\u0006\u0002\u0010\u001fJ;\u0010 \u001a\u00020\u001e2\u0006\u0010\u0011\u001a\u00020\u00122\u0008\u0010\u001b\u001a\u0004\u0018\u00010\u001c2\u0008\u0010\u0015\u001a\u0004\u0018\u00010\t2\u0010\u0010\u0016\u001a\u000c\u0012\u0006\u0008\u0001\u0012\u00020\t\u0018\u00010\u0014H\u0016\u00a2\u0006\u0002\u0010!\u00a8\u0006\""
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/AiEndpointProvider;",
        "Landroid/content/ContentProvider;",
        "<init>",
        "()V",
        "onCreate",
        "",
        "call",
        "Landroid/os/Bundle;",
        "method",
        "",
        "arg",
        "extras",
        "callAuthenticated",
        "app",
        "Landroid/content/Context;",
        "query",
        "Landroid/database/Cursor;",
        "uri",
        "Landroid/net/Uri;",
        "projection",
        "",
        "selection",
        "selectionArgs",
        "sortOrder",
        "(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;",
        "getType",
        "insert",
        "values",
        "Landroid/content/ContentValues;",
        "delete",
        "",
        "(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I",
        "update",
        "(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I",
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


# direct methods
.method public static synthetic $r8$lambda$CK33n_YnC11IryR27x6tQ0vVthg(Lcom/yefeng/majmax/hookprobe/manager/AiEndpointProvider;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/yefeng/majmax/hookprobe/manager/AiEndpointProvider;->call$lambda$0(Lcom/yefeng/majmax/hookprobe/manager/AiEndpointProvider;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 79
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    return-void
.end method

.method private static final call$lambda$0(Lcom/yefeng/majmax/hookprobe/manager/AiEndpointProvider;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 0

    .line 93
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->noteGameHeartbeat()V

    .line 94
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/yefeng/majmax/hookprobe/manager/AiEndpointProvider;->callAuthenticated(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method private final callAuthenticated(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 6

    .line 107
    const-string p3, "hours"

    const-string v0, "unlockCatalog"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 108
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/UnlockCatalogStore;->repo(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;

    move-result-object p0

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/CatalogRepository;->current()Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    move-result-object p0

    .line 109
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 110
    const-string p2, "manifest"

    iget-object p3, p0, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->manifest:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->payload:Ljava/lang/String;

    const-string p2, "payload"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p3, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, p3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    const-string p3, "getBytes(...)"

    invoke-static {p0, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2, p0}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    return-object p1

    .line 114
    :cond_0
    const-string v0, "catalogApplied"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_4

    .line 115
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;

    const-wide/16 p2, 0x0

    if-eqz p4, :cond_1

    const-string v0, "version"

    invoke-virtual {p4, v0, p2, p3}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide p2

    :cond_1
    if-eqz p4, :cond_3

    const-string v0, "sha256"

    invoke-virtual {p4, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    if-nez p4, :cond_2

    goto :goto_0

    :cond_2
    move-object v1, p4

    :cond_3
    :goto_0
    invoke-virtual {p0, p1, p2, p3, v1}, Lcom/yefeng/majmax/hookprobe/manager/CatalogUpdates;->applied(Landroid/content/Context;JLjava/lang/String;)V

    .line 116
    sget-object p0, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    return-object p0

    .line 118
    :cond_4
    const-string v0, "hookDiagnostics"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    if-eqz p4, :cond_5

    .line 119
    const-string p0, "records"

    invoke-virtual {p4, p0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_5

    .line 120
    sget-object p2, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    invoke-virtual {p2, p1, p0}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->acceptHookBatch(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide p0

    .line 121
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    const-string p3, "ackSeq"

    invoke-virtual {p2, p3, p0, p1}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    return-object p2

    .line 119
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Missing diagnostics batch"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 123
    :cond_6
    const-string v0, "timedExitAck"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    if-eqz p4, :cond_8

    .line 124
    const-string p0, "id"

    invoke-virtual {p4, p0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_7

    goto :goto_1

    :cond_7
    move-object v1, p0

    .line 125
    :cond_8
    :goto_1
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    sget-object p2, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result p3

    invoke-virtual {p2, p1, v1, p3}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->acceptExit(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result p1

    const-string p2, "exit"

    invoke-virtual {p0, p2, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-object p0

    .line 127
    :cond_9
    const-string v0, "autoPoll"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_b

    .line 128
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    .line 129
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->Companion:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;

    if-eqz p4, :cond_a

    const-string p2, "acks"

    invoke-virtual {p4, p2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_a
    invoke-virtual {p1, v1}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;->autoPoll$MajsoulHookProbe_arm64Release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "command"

    invoke-virtual {p0, p2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    .line 132
    :cond_b
    const-string v0, "autoStatus"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "autoSet"

    const-string v3, "Missing enabled"

    const-string v4, "enabled"

    if-nez v0, :cond_3e

    invoke-static {p2, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    goto/16 :goto_18

    .line 142
    :cond_c
    const-string v0, "randomnessGet"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "randomnessSet"

    const/4 v5, -0x1

    if-nez v0, :cond_3a

    invoke-static {p2, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto/16 :goto_16

    .line 151
    :cond_d
    const-string v0, "delayGet"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "delaySet"

    if-nez v0, :cond_35

    invoke-static {p2, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto/16 :goto_13

    .line 163
    :cond_e
    const-string v0, "timedLockSet"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2f

    const-string v2, "timedLockGet"

    invoke-static {p2, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    goto/16 :goto_e

    .line 179
    :cond_f
    const-string p3, "rematchSet"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_12

    if-eqz p4, :cond_11

    .line 183
    invoke-virtual {p4, v4}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_10

    goto :goto_2

    :cond_10
    move-object p4, v1

    :goto_2
    if-eqz p4, :cond_11

    invoke-virtual {p4, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    .line 185
    sget-object p2, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->Companion:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;

    invoke-virtual {p2, p1, p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;->publishRematch$MajsoulHookProbe_arm64Release(Landroid/content/Context;Z)V

    .line 186
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->status()Landroid/os/Bundle;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->withDisplayMode(Landroid/content/Context;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiEndpointProviderKt;->putUiLanguage(Landroid/os/Bundle;Landroid/content/Context;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0

    .line 184
    :cond_11
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 188
    :cond_12
    const-string p3, "panelSet"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_15

    if-eqz p4, :cond_14

    .line 195
    invoke-virtual {p4, v4}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_13

    goto :goto_3

    :cond_13
    move-object p4, v1

    :goto_3
    if-eqz p4, :cond_14

    invoke-virtual {p4, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    .line 197
    invoke-static {p1, p0}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelSettings;->save(Landroid/content/Context;Z)Z

    .line 198
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->status()Landroid/os/Bundle;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->withDisplayMode(Landroid/content/Context;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiEndpointProviderKt;->putUiLanguage(Landroid/os/Bundle;Landroid/content/Context;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0

    .line 196
    :cond_14
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 200
    :cond_15
    const-string p3, "namingGet"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_16

    .line 204
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    .line 205
    sget-object p2, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings;

    invoke-virtual {p2, p1}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings;->read(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->toJson()Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "naming"

    invoke-virtual {p0, p2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    .line 208
    :cond_16
    const-string p3, "namingSet"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    const-string v0, "mode"

    if-eqz p3, :cond_1d

    if-eqz p4, :cond_17

    .line 215
    invoke-virtual {p4, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_4

    :cond_17
    move-object p0, v1

    :goto_4
    if-eqz p4, :cond_18

    .line 216
    const-string p2, "names"

    invoke-virtual {p4, p2}, Landroid/os/Bundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_18

    invoke-static {p2}, Lkotlin/collections/ArraysKt;->toList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    goto :goto_5

    :cond_18
    move-object p2, v1

    :goto_5
    if-eqz p4, :cond_1a

    .line 217
    const-string p3, "forceRefresh"

    invoke-virtual {p4, p3}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_6

    :cond_19
    move-object p4, v1

    :goto_6
    if-eqz p4, :cond_1a

    invoke-virtual {p4, p3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p3

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    :cond_1a
    if-nez p0, :cond_1c

    if-nez p2, :cond_1c

    if-eqz v1, :cond_1b

    goto :goto_7

    .line 218
    :cond_1b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Missing naming patch"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 219
    :cond_1c
    :goto_7
    sget-object p3, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings;

    invoke-virtual {p3, p1, p0, p2, v1}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings;->applyPatch(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/lang/Boolean;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    .line 220
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->status()Landroid/os/Bundle;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->withDisplayMode(Landroid/content/Context;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiEndpointProviderKt;->putUiLanguage(Landroid/os/Bundle;Landroid/content/Context;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0

    .line 222
    :cond_1d
    const-string p3, "displayMode"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    const/4 p4, 0x0

    if-nez p3, :cond_28

    const-string p3, "runMode"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1e

    goto/16 :goto_8

    .line 248
    :cond_1e
    const-string p0, "hintSnapshot"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->Companion:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;->hintSnapshot$MajsoulHookProbe_arm64Release()Landroid/os/Bundle;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiEndpointProviderKt;->putUiLanguage(Landroid/os/Bundle;Landroid/content/Context;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0

    .line 249
    :cond_1f
    const-string p0, "assistFollowHost"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    const-string p3, "state"

    if-eqz p0, :cond_20

    .line 254
    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->followHost(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 255
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->status()Landroid/os/Bundle;

    move-result-object p2

    invoke-virtual {p2, p3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->withDisplayMode(Landroid/content/Context;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    .line 256
    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiEndpointProviderKt;->putUiLanguage(Landroid/os/Bundle;Landroid/content/Context;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0

    .line 258
    :cond_20
    const-string p0, "assistLaunch"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    const-string v0, "restricted"

    const-string v2, "token"

    if-eqz p0, :cond_21

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->status()Landroid/os/Bundle;

    move-result-object p0

    .line 259
    invoke-virtual {p0, p3, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 260
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->issueToken()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, v2, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 258
    invoke-static {p1, p0}, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->withDisplayMode(Landroid/content/Context;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    .line 261
    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiEndpointProviderKt;->putUiLanguage(Landroid/os/Bundle;Landroid/content/Context;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0

    .line 262
    :cond_21
    const-string p0, "assistStart"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_24

    .line 265
    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->start(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 266
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->status()Landroid/os/Bundle;

    move-result-object p2

    .line 267
    invoke-virtual {p2, p3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 268
    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_22

    const-string p3, "forbidden"

    invoke-static {p0, p3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_23

    .line 272
    :cond_22
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->issueToken()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, v2, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 266
    :cond_23
    invoke-static {p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->withDisplayMode(Landroid/content/Context;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    .line 274
    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiEndpointProviderKt;->putUiLanguage(Landroid/os/Bundle;Landroid/content/Context;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0

    .line 276
    :cond_24
    const-string p0, "endpoint"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_25

    return-object v1

    .line 277
    :cond_25
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->Companion:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;->currentEndpoint$MajsoulHookProbe_arm64Release()Lcom/yefeng/majmax/hookprobe/manager/CaptureEndpoint;

    move-result-object p0

    .line 278
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    .line 279
    sget-object p3, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v0

    invoke-virtual {p3, p1, v0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->pendingExitId(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p1

    const-string p3, "timedExitId"

    invoke-virtual {p2, p3, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p0, :cond_26

    .line 280
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/CaptureEndpoint;->getPort()I

    move-result p4

    :cond_26
    const-string p1, "port"

    invoke-virtual {p2, p1, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    if-eqz p0, :cond_27

    .line 281
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/CaptureEndpoint;->getToken()[B

    move-result-object p0

    invoke-virtual {p2, v2, p0}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    :cond_27
    return-object p2

    .line 229
    :cond_28
    :goto_8
    :try_start_0
    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/AiEndpointProvider;

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->readDisplaySnapshot$MajsoulHookProbe_arm64Release(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_9

    :catchall_0
    move-exception p0

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_9
    invoke-static {p0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_29

    goto :goto_a

    :cond_29
    move-object v1, p0

    :goto_a
    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;

    .line 230
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    if-eqz v1, :cond_2c

    .line 232
    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->getSource()I

    move-result p2

    if-nez p2, :cond_2a

    goto :goto_b

    .line 236
    :cond_2a
    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->getMode()Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    move-result-object p2

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;->getWire()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, v0, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 237
    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->getMode()Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    move-result-object p2

    sget-object p3, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;->OVERLAY:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    if-ne p2, p3, :cond_2b

    const/4 p4, 0x1

    :cond_2b
    const-string p2, "overlay"

    invoke-virtual {p0, p2, p4}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 238
    const-string p2, "overlayReady"

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->getOverlayReady()Z

    move-result p3

    invoke-virtual {p0, p2, p3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 239
    const-string p2, "source"

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->getSource()I

    move-result p3

    invoke-virtual {p0, p2, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 240
    const-string p2, "nonce"

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->getNonce()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p2, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->getOverlayError()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_2d

    const-string p2, "overlayError"

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;->getOverlayError()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p2, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_c

    .line 233
    :cond_2c
    :goto_b
    const-string p2, "source"

    invoke-virtual {p0, p2, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 234
    const-string p2, "overlayError"

    const-string p3, "display_mode_unavailable"

    invoke-virtual {p0, p2, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 244
    :cond_2d
    :goto_c
    :try_start_1
    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object p2, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayModeSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayModeSettings;

    invoke-virtual {p2, p1}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayModeSettings;->read(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;->getWire()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_d

    :catchall_1
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 245
    :goto_d
    sget-object p2, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;->HOOK:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;->getWire()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2e

    move-object p1, p2

    :cond_2e
    check-cast p1, Ljava/lang/String;

    .line 243
    const-string p2, "selected"

    invoke-virtual {p0, p2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    .line 165
    :cond_2f
    :goto_e
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 167
    :try_start_2
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->snapshot(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    move-result-object p0

    .line 168
    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_34

    if-eqz p4, :cond_33

    .line 170
    sget-object p2, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;

    .line 171
    invoke-virtual {p4, p3}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-virtual {p4, p3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p3

    goto :goto_f

    :cond_30
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getHours()I

    move-result p3

    .line 172
    :goto_f
    const-string v0, "minutes"

    invoke-virtual {p4, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_31

    const-string v0, "minutes"

    invoke-virtual {p4, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    goto :goto_10

    :cond_31
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getMinutes()I

    move-result v0

    .line 173
    :goto_10
    invoke-virtual {p4, v4}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_32

    invoke-virtual {p4, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    goto :goto_11

    :cond_32
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;->getEnabled()Z

    move-result p0

    .line 170
    :goto_11
    invoke-virtual {p2, p1, p3, v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->configure(Landroid/content/Context;IIZ)Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;

    move-result-object p0

    goto :goto_12

    .line 169
    :cond_33
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Missing timer settings"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 175
    :cond_34
    :goto_12
    sget-object p2, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;

    .line 176
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->status()Landroid/os/Bundle;

    move-result-object p3

    invoke-static {p1, p3}, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->withDisplayMode(Landroid/content/Context;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p3

    invoke-static {p3, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiEndpointProviderKt;->putUiLanguage(Landroid/os/Bundle;Landroid/content/Context;)Landroid/os/Bundle;

    move-result-object p3

    .line 175
    invoke-virtual {p2, p1, p3, p0}, Lcom/yefeng/majmax/hookprobe/manager/TimedLockSettings;->putBundle(Landroid/content/Context;Landroid/os/Bundle;Lcom/yefeng/majmax/hookprobe/manager/TimedLockSnapshot;)Landroid/os/Bundle;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 177
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_2
    move-exception p0

    .line 175
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p0

    .line 152
    :cond_35
    :goto_13
    invoke-static {p2, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    const-string p2, "maxTenths"

    const-string p3, "minTenths"

    if-eqz p0, :cond_39

    if-eqz p4, :cond_36

    .line 153
    invoke-virtual {p4, p3, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p0

    goto :goto_14

    :cond_36
    move p0, v5

    :goto_14
    if-eqz p4, :cond_37

    .line 154
    invoke-virtual {p4, p2, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    :cond_37
    if-ltz p0, :cond_38

    const/16 p4, 0x33

    if-ge p0, p4, :cond_38

    if-gt p0, v5, :cond_38

    if-ge v5, p4, :cond_38

    .line 156
    new-instance p4, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;

    invoke-direct {p4, p0, v5}, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;-><init>(II)V

    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelaySettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AutoDelaySettings;

    invoke-virtual {p0, p1, p4}, Lcom/yefeng/majmax/hookprobe/manager/AutoDelaySettings;->save(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;)V

    goto :goto_15

    .line 155
    :cond_38
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid delay range"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 157
    :cond_39
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/AutoDelaySettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AutoDelaySettings;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AutoDelaySettings;->read(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;

    move-result-object p4

    .line 158
    :goto_15
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    .line 159
    invoke-virtual {p4}, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->getMinTenths()I

    move-result p1

    invoke-virtual {p0, p3, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 160
    invoke-virtual {p4}, Lcom/yefeng/majmax/hookprobe/manager/AutoDelayRange;->getMaxTenths()I

    move-result p1

    invoke-virtual {p0, p2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object p0

    .line 143
    :cond_3a
    :goto_16
    invoke-static {p2, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    const-string p2, "level"

    if-eqz p0, :cond_3d

    if-eqz p4, :cond_3b

    .line 144
    invoke-virtual {p4, p2, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    :cond_3b
    if-ltz v5, :cond_3c

    const/16 p0, 0xb

    if-ge v5, p0, :cond_3c

    .line 146
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/RandomnessSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/RandomnessSettings;

    invoke-virtual {p0, p1, v5}, Lcom/yefeng/majmax/hookprobe/manager/RandomnessSettings;->write(Landroid/content/Context;I)V

    goto :goto_17

    .line 145
    :cond_3c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid randomness level"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 148
    :cond_3d
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/RandomnessSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/RandomnessSettings;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/RandomnessSettings;->read(Landroid/content/Context;)I

    move-result v5

    .line 149
    :goto_17
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {p0, p2, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object p0

    .line 133
    :cond_3e
    :goto_18
    invoke-static {p2, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_41

    if-eqz p4, :cond_40

    .line 136
    invoke-virtual {p4, v4}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3f

    goto :goto_19

    :cond_3f
    move-object p4, v1

    :goto_19
    if-eqz p4, :cond_40

    invoke-virtual {p4, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    .line 138
    sget-object p2, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->Companion:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;

    invoke-virtual {p2, p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;->setAutoEnabled$MajsoulHookProbe_arm64Release(Z)Ljava/lang/Boolean;

    goto :goto_1a

    .line 137
    :cond_40
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 140
    :cond_41
    :goto_1a
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->status()Landroid/os/Bundle;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/yefeng/majmax/hookprobe/manager/AssistLaunch;->withDisplayMode(Landroid/content/Context;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiEndpointProviderKt;->putUiLanguage(Landroid/os/Bundle;Landroid/content/Context;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 15

    move-object/from16 v3, p1

    const-string v0, "method"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 83
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiEndpointProvider;->getContext()Landroid/content/Context;

    move-result-object v6

    if-eqz v6, :cond_5

    .line 84
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {v6, v0}, Lcom/yefeng/majmax/hookprobe/GameClients;->packageForUid(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_4

    .line 86
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsAccess;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsAccess;

    invoke-virtual {v0, v6, v7}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsAccess;->grantToGame(Landroid/content/Context;Ljava/lang/String;)V

    const/16 v0, 0x8

    .line 87
    new-array v0, v0, [Ljava/lang/String;

    const/4 v8, 0x0

    const-string v1, "endpoint"

    aput-object v1, v0, v8

    const-string v2, "autoPoll"

    const/4 v4, 0x1

    aput-object v2, v0, v4

    const-string v2, "hintSnapshot"

    const/4 v5, 0x2

    aput-object v2, v0, v5

    const-string v2, "autoStatus"

    const/4 v9, 0x3

    aput-object v2, v0, v9

    const/4 v2, 0x4

    const-string v10, "autoSet"

    aput-object v10, v0, v2

    const/4 v11, 0x5

    .line 88
    const-string v12, "assistFollowHost"

    aput-object v12, v0, v11

    const/4 v11, 0x6

    const-string v13, "assistLaunch"

    aput-object v13, v0, v11

    const/4 v11, 0x7

    const-string v14, "assistStart"

    aput-object v14, v0, v11

    .line 87
    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 90
    new-array v0, v2, [Ljava/lang/String;

    aput-object v12, v0, v8

    aput-object v13, v0, v4

    aput-object v14, v0, v5

    aput-object v10, v0, v9

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    .line 91
    sget-object v10, Lcom/yefeng/majmax/hookprobe/manager/HostClients;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/HostClients;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz v9, :cond_0

    goto :goto_0

    :cond_0
    move v11, v8

    goto :goto_1

    :cond_1
    :goto_0
    move v11, v4

    :goto_1
    new-instance v12, Lcom/yefeng/majmax/hookprobe/manager/AiEndpointProvider$$ExternalSyntheticLambda0;

    move-object v0, v12

    move-object v1, p0

    move-object v2, v6

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/AiEndpointProvider$$ExternalSyntheticLambda0;-><init>(Lcom/yefeng/majmax/hookprobe/manager/AiEndpointProvider;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)V

    move-object v1, v10

    move-object v3, v7

    move v4, v11

    move v5, v9

    move-object v6, v12

    invoke-virtual/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/HostClients;->withOwner(Landroid/content/Context;Ljava/lang/String;ZZLkotlin/jvm/functions/Function0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Bundle;

    if-nez v0, :cond_2

    .line 95
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 96
    const-string v1, "running"

    invoke-virtual {v0, v1, v8}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 97
    const-string v1, "available"

    invoke-virtual {v0, v1, v8}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 98
    const-string v1, "enabled"

    invoke-virtual {v0, v1, v8}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 99
    const-string v1, "state"

    const-string v2, "unavailable"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-object v0

    :cond_3
    move-object v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    .line 103
    invoke-direct {p0, v6, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/AiEndpointProvider;->callAuthenticated(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    return-object v0

    .line 85
    :cond_4
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Only a supported game UID may request the local AI endpoint"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 83
    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Required value was null."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 0

    const-string p0, "uri"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 0

    const-string p0, "uri"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 0

    const-string p0, "uri"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public onCreate()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 0

    const-string p0, "uri"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 0

    const-string p0, "uri"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method
