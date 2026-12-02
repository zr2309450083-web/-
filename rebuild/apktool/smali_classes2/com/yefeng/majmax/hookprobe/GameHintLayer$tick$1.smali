.class public final Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1;
.super Ljava/lang/Object;
.source "GameHintLayer.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/GameHintLayer;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGameHintLayer.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GameHintLayer.kt\ncom/yefeng/majmax/hookprobe/GameHintLayer$tick$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,285:1\n1#2:286\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004\u00b2\u0006\u000c\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u008a\u0084\u0002"
    }
    d2 = {
        "com/yefeng/majmax/hookprobe/GameHintLayer$tick$1",
        "Ljava/lang/Runnable;",
        "run",
        "",
        "MajsoulHookProbe_arm64Release",
        "parsedResult",
        "Lorg/json/JSONObject;"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yefeng/majmax/hookprobe/GameHintLayer;


# direct methods
.method public static synthetic $r8$lambda$EjbX6rmhZqxVglsrLcxdXFP_pyM(Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1;Lcom/yefeng/majmax/hookprobe/GameHintLayer;Landroid/content/Context;ILandroid/view/ViewGroup;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1;->run$lambda$13(Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1;Lcom/yefeng/majmax/hookprobe/GameHintLayer;Landroid/content/Context;ILandroid/view/ViewGroup;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Nes_pPKaLZj67fdBROKmIpU9czk(Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 0

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1;->run$lambda$13$lambda$12$lambda$2(Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$R4RbwsyV8DliJ-wkF2qw0SKkFFQ(Lcom/yefeng/majmax/hookprobe/GameHintLayer;ILandroid/view/ViewGroup;Landroid/os/Bundle;Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1;->run$lambda$13$lambda$12(Lcom/yefeng/majmax/hookprobe/GameHintLayer;ILandroid/view/ViewGroup;Landroid/os/Bundle;Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1;)V

    return-void
.end method

.method constructor <init>(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)V
    .locals 0

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1;->this$0:Lcom/yefeng/majmax/hookprobe/GameHintLayer;

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final run$lambda$13(Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1;Lcom/yefeng/majmax/hookprobe/GameHintLayer;Landroid/content/Context;ILandroid/view/ViewGroup;)V
    .locals 7

    const/4 v0, 0x0

    .line 75
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 76
    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$getUri$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "hintSnapshot"

    invoke-virtual {p2, v1, v2, v0, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p2

    .line 75
    invoke-static {p2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p2

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 77
    :goto_0
    invoke-static {p2}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    move-object v0, p2

    :goto_1
    move-object v5, v0

    check-cast v5, Landroid/os/Bundle;

    .line 78
    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$getMain$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1$$ExternalSyntheticLambda2;

    move-object v1, v0

    move-object v2, p1

    move v3, p3

    move-object v4, p4

    move-object v6, p0

    invoke-direct/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1$$ExternalSyntheticLambda2;-><init>(Lcom/yefeng/majmax/hookprobe/GameHintLayer;ILandroid/view/ViewGroup;Landroid/os/Bundle;Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final run$lambda$13$lambda$12(Lcom/yefeng/majmax/hookprobe/GameHintLayer;ILandroid/view/ViewGroup;Landroid/os/Bundle;Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1;)V
    .locals 8

    .line 79
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$getBusy$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 80
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$getGeneration$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)I

    move-result v0

    if-ne p1, v0, :cond_1a

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$getHost$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)Landroid/view/ViewGroup;

    move-result-object p1

    if-eq p1, p2, :cond_0

    goto/16 :goto_a

    .line 83
    :cond_0
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$getPresentationEnabled$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)Z

    move-result p1

    if-eqz p1, :cond_19

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$allowed(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)Z

    move-result p1

    if-eqz p1, :cond_19

    const/4 p1, 0x1

    if-eqz p3, :cond_1

    const-string p2, "overlayMode"

    invoke-virtual {p3, p2, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    if-ne p2, p1, :cond_1

    goto/16 :goto_9

    :cond_1
    if-eqz p3, :cond_2

    .line 87
    const-string p2, "runMode"

    invoke-virtual {p3, p2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "overlay"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 88
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$clearSurfaces(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)V

    return-void

    .line 91
    :cond_2
    const-string p2, "put(...)"

    const-string v0, "waiting"

    const-string v2, "status"

    const-string v3, ""

    const/4 v4, 0x0

    if-nez p3, :cond_5

    .line 92
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$getPanel$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p1, v4, v1}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;->update(Lorg/json/JSONObject;Z)V

    .line 93
    :cond_3
    invoke-static {p0, v4}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$setPreviousPanelResult$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;Ljava/lang/String;)V

    .line 97
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$getBadge$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    move-result-object p1

    if-eqz p1, :cond_4

    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p3, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p3

    invoke-static {p3, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->update(Lorg/json/JSONObject;)V

    .line 98
    :cond_4
    invoke-static {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$setPreviousResult$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;Ljava/lang/String;)V

    .line 99
    invoke-static {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$setPreviousCoords$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;Ljava/lang/String;)V

    .line 100
    invoke-static {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$setPreviousButtons$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;Ljava/lang/String;)V

    return-void

    .line 105
    :cond_5
    invoke-static {p3}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->replyTag(Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object v5

    .line 106
    invoke-static {p0, v5}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$syncLanguage(Lcom/yefeng/majmax/hookprobe/GameHintLayer;Ljava/lang/String;)Z

    move-result v5

    .line 107
    const-string v6, "running"

    invoke-virtual {p3, v6}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    if-eq v6, p1, :cond_8

    .line 108
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$getPanel$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1, v4, v1}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;->update(Lorg/json/JSONObject;Z)V

    .line 109
    :cond_6
    invoke-static {p0, v4}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$setPreviousPanelResult$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;Ljava/lang/String;)V

    .line 110
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$getBadge$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    move-result-object p1

    if-eqz p1, :cond_7

    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p3, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p3

    invoke-static {p3, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->update(Lorg/json/JSONObject;)V

    .line 111
    :cond_7
    invoke-static {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$setPreviousResult$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;Ljava/lang/String;)V

    .line 112
    invoke-static {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$setPreviousCoords$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;Ljava/lang/String;)V

    .line 113
    invoke-static {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$setPreviousButtons$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;Ljava/lang/String;)V

    goto/16 :goto_8

    .line 115
    :cond_8
    const-string p2, "result"

    invoke-virtual {p3, p2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_9

    move-object p2, v3

    .line 116
    :cond_9
    const-string v0, "recommendationPanel"

    invoke-virtual {p3, v0, p1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 117
    new-instance v0, Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1$$ExternalSyntheticLambda1;

    invoke-direct {v0, p4, p2}, Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1$$ExternalSyntheticLambda1;-><init>(Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1;Ljava/lang/String;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p4

    .line 118
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$getPreviousPanelResult$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$getPreviousPanelEnabled$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)Z

    move-result v0

    if-ne p1, v0, :cond_a

    if-eqz v5, :cond_c

    .line 119
    :cond_a
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$getPanel$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-static {p4}, Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1;->run$lambda$13$lambda$12$lambda$3(Lkotlin/Lazy;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;->update(Lorg/json/JSONObject;Z)V

    .line 120
    :cond_b
    invoke-static {p0, p2}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$setPreviousPanelResult$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;Ljava/lang/String;)V

    .line 121
    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$setPreviousPanelEnabled$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;Z)V

    .line 123
    :cond_c
    const-string p1, "coords"

    invoke-virtual {p3, p1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_d

    move-object p1, v3

    .line 124
    :cond_d
    const-string v0, "buttons"

    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_e

    goto :goto_0

    :cond_e
    move-object v3, v0

    .line 125
    :goto_0
    const-string v0, "sourceW"

    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 126
    const-string v1, "sourceH"

    invoke-virtual {p3, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 127
    const-string v2, "buttonSourceW"

    invoke-virtual {p3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 128
    const-string v5, "buttonSourceH"

    invoke-virtual {p3, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p3

    .line 129
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "x"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 130
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 132
    move-object v7, p2

    check-cast v7, Ljava/lang/CharSequence;

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-lez v7, :cond_10

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$getPreviousResult$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)Ljava/lang/String;

    move-result-object v7

    invoke-static {p2, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_10

    .line 133
    invoke-static {p4}, Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1;->run$lambda$13$lambda$12$lambda$3(Lkotlin/Lazy;)Lorg/json/JSONObject;

    move-result-object p4

    if-eqz p4, :cond_10

    .line 135
    :try_start_0
    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$getBadge$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    move-result-object v7

    if-eqz v7, :cond_f

    invoke-virtual {v7, p4}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->update(Lorg/json/JSONObject;)V

    sget-object p4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_1

    :cond_f
    move-object p4, v4

    :goto_1
    invoke-static {p4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p4

    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p4}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p4

    invoke-static {p4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    :goto_2
    invoke-static {p4}, Lkotlin/Result;->isSuccess-impl(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_10

    check-cast p4, Lkotlin/Unit;

    .line 136
    invoke-static {p0, p2}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$setPreviousResult$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;Ljava/lang/String;)V

    .line 140
    :cond_10
    move-object p2, p1

    check-cast p2, Ljava/lang/CharSequence;

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p2

    if-lez p2, :cond_14

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$getPreviousCoords$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_11

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$getPreviousSource$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v5, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_14

    .line 141
    :cond_11
    :try_start_1
    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    new-instance p2, Lorg/json/JSONArray;

    invoke-direct {p2, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p2

    sget-object p4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    :goto_3
    invoke-static {p2}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_12

    move-object p2, v4

    :cond_12
    check-cast p2, Lorg/json/JSONArray;

    if-eqz p2, :cond_14

    .line 143
    :try_start_2
    sget-object p4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$getBadge$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    move-result-object p4

    if-eqz p4, :cond_13

    invoke-virtual {p4, p2, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->updateHookedCoords(Lorg/json/JSONArray;II)V

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_4

    :cond_13
    move-object p2, v4

    :goto_4
    invoke-static {p2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_5

    :catchall_2
    move-exception p2

    sget-object p4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    :goto_5
    invoke-static {p2}, Lkotlin/Result;->isSuccess-impl(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_14

    check-cast p2, Lkotlin/Unit;

    .line 144
    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$setPreviousCoords$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;Ljava/lang/String;)V

    .line 145
    invoke-static {p0, v5}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$setPreviousSource$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;Ljava/lang/String;)V

    .line 149
    :cond_14
    move-object p1, v3

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_18

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$getPreviousButtons$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$getPreviousButtonSource$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v6, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_18

    .line 150
    :cond_15
    :try_start_3
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_6

    :catchall_3
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_6
    invoke-static {p1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_16

    move-object p1, v4

    :cond_16
    check-cast p1, Lorg/json/JSONArray;

    if-eqz p1, :cond_18

    .line 152
    :try_start_4
    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 153
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$getBadge$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    move-result-object p2

    if-eqz p2, :cond_17

    invoke-virtual {p2, p1, v2, p3}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->updateHookedButtons(Lorg/json/JSONArray;II)V

    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 152
    :cond_17
    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_7

    :catchall_4
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 154
    :goto_7
    invoke-static {p1}, Lkotlin/Result;->isSuccess-impl(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_18

    check-cast p1, Lkotlin/Unit;

    .line 155
    invoke-static {p0, v3}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$setPreviousButtons$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;Ljava/lang/String;)V

    .line 156
    invoke-static {p0, v6}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$setPreviousButtonSource$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;Ljava/lang/String;)V

    :cond_18
    :goto_8
    return-void

    .line 84
    :cond_19
    :goto_9
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$clearSurfaces(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)V

    :cond_1a
    :goto_a
    return-void
.end method

.method private static final run$lambda$13$lambda$12$lambda$2(Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 0

    .line 117
    :try_start_0
    sget-object p0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_0
    invoke-static {p0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p0, 0x0

    :cond_0
    check-cast p0, Lorg/json/JSONObject;

    return-object p0
.end method

.method private static final run$lambda$13$lambda$12$lambda$3(Lkotlin/Lazy;)Lorg/json/JSONObject;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/Lazy<",
            "+",
            "Lorg/json/JSONObject;",
            ">;)",
            "Lorg/json/JSONObject;"
        }
    .end annotation

    .line 117
    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/json/JSONObject;

    return-object p0
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 70
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1;->this$0:Lcom/yefeng/majmax/hookprobe/GameHintLayer;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$getHost$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)Landroid/view/ViewGroup;

    move-result-object v6

    if-nez v6, :cond_0

    return-void

    .line 71
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1;->this$0:Lcom/yefeng/majmax/hookprobe/GameHintLayer;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$getGeneration$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)I

    move-result v5

    .line 72
    invoke-virtual {v6}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    .line 73
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1;->this$0:Lcom/yefeng/majmax/hookprobe/GameHintLayer;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$getBusy$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 74
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1;->this$0:Lcom/yefeng/majmax/hookprobe/GameHintLayer;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$getIo$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1;->this$0:Lcom/yefeng/majmax/hookprobe/GameHintLayer;

    new-instance v7, Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1$$ExternalSyntheticLambda0;

    move-object v1, v7

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1$$ExternalSyntheticLambda0;-><init>(Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1;Lcom/yefeng/majmax/hookprobe/GameHintLayer;Landroid/content/Context;ILandroid/view/ViewGroup;)V

    invoke-interface {v0, v7}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 164
    :cond_1
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameHintLayer$tick$1;->this$0:Lcom/yefeng/majmax/hookprobe/GameHintLayer;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/GameHintLayer;->access$getMain$p(Lcom/yefeng/majmax/hookprobe/GameHintLayer;)Landroid/os/Handler;

    move-result-object v0

    check-cast p0, Ljava/lang/Runnable;

    const-wide/16 v1, 0x78

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
