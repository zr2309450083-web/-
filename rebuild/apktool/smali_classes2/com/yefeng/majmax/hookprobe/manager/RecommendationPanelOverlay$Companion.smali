.class public final Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;
.super Ljava/lang/Object;
.source "RecommendationPanelOverlay.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion$DisplayLine;,
        Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRecommendationPanelOverlay.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RecommendationPanelOverlay.kt\ncom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,445:1\n1#2:446\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0010\u0006\n\u0002\u0008\u0007\u0008\u0086\u0003\u0018\u00002\u00020\u0001:\u0001\u001cB\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u001b\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u00072\u0006\u0010\t\u001a\u00020\nH\u0000\u00a2\u0006\u0002\u0008\u000bJ%\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u00072\u0006\u0010\t\u001a\u00020\n2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\rH\u0000\u00a2\u0006\u0002\u0008\u000bJ\u0018\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\n2\u0006\u0010\u000c\u001a\u00020\rH\u0002J\u0018\u0010\u0011\u001a\u00020\u000f2\u0006\u0010\u0012\u001a\u00020\u000f2\u0006\u0010\u000c\u001a\u00020\rH\u0002J\u000e\u0010\u0013\u001a\u00020\n2\u0006\u0010\u0014\u001a\u00020\nJ\u0019\u0010\u0015\u001a\u0004\u0018\u00010\u00162\u0006\u0010\u0017\u001a\u00020\nH\u0000\u00a2\u0006\u0004\u0008\u0018\u0010\u0019J\u0010\u0010\u001a\u001a\u00020\u000f2\u0006\u0010\u001b\u001a\u00020\u000fH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;",
        "",
        "<init>",
        "()V",
        "WRAP_LINES",
        "",
        "displayLines",
        "",
        "Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion$DisplayLine;",
        "data",
        "Lorg/json/JSONObject;",
        "displayLines$MajsoulHookProbe_arm64Release",
        "language",
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
        "scoreValue",
        "",
        "v",
        "scoreLabel",
        "label",
        "dataFor",
        "result",
        "probabilityPercent",
        "",
        "row",
        "probabilityPercent$MajsoulHookProbe_arm64Release",
        "(Lorg/json/JSONObject;)Ljava/lang/Double;",
        "tileName",
        "tile",
        "DisplayLine",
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


# direct methods
.method public static synthetic $r8$lambda$G48O8XTlEX-SwEV52RNc0i-1Urs(Lorg/json/JSONObject;)Ljava/lang/Integer;
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->dataFor$lambda$1(Lorg/json/JSONObject;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private constructor <init>()V
    .locals 0

    .line 249
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;-><init>()V

    return-void
.end method

.method private static final dataFor$lambda$1(Lorg/json/JSONObject;)Ljava/lang/Integer;
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 406
    const-string v1, "shanten"

    const/16 v2, -0x63

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, p0

    :cond_1
    :goto_0
    return-object v0
.end method

.method private static final displayLines$face(ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-eqz p0, :cond_0

    .line 275
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;->Companion:Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;

    invoke-direct {p0, p2}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->tileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;->INSTANCE:Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;

    invoke-virtual {p0, p2, p1}, Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;->tileName(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static final displayLines$line(Ljava/util/List;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;ZZ)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion$DisplayLine;",
            ">;Z",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
            "Ljava/lang/String;",
            "ZZ)V"
        }
    .end annotation

    .line 278
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion$DisplayLine;

    invoke-static {p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->displayLines$t(ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p4, p5}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion$DisplayLine;-><init>(Ljava/lang/String;ZZ)V

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method static synthetic displayLines$line$default(Ljava/util/List;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;ZZILjava/lang/Object;)V
    .locals 7

    and-int/lit8 p7, p6, 0x10

    const/4 v0, 0x0

    if-eqz p7, :cond_0

    move v5, v0

    goto :goto_0

    :cond_0
    move v5, p4

    :goto_0
    and-int/lit8 p4, p6, 0x20

    if-eqz p4, :cond_1

    move v6, v0

    goto :goto_1

    :cond_1
    move v6, p5

    :goto_1
    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    .line 277
    invoke-static/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->displayLines$line(Ljava/util/List;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;ZZ)V

    return-void
.end method

.method private static final displayLines$scoreText(Lorg/json/JSONObject;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 308
    invoke-virtual {p0, p3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-nez p0, :cond_1

    .line 309
    const-string p0, "\u65e0\u5f79"

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p1, p2, p0}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->displayLines$t(ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0

    :cond_1
    if-eqz p1, :cond_3

    .line 311
    const-string p1, "yakuman"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "\u5f79\u6ee1"

    goto :goto_1

    :cond_2
    const-string p1, "han"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    const-string p2, "fu"

    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "\u756a"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\u7b26"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    const-string p2, "points"

    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\u70b9"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    .line 313
    :cond_3
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;->Companion:Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;

    invoke-direct {p1, p0, p2}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->scoreValue(Lorg/json/JSONObject;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object p0

    :goto_2
    return-object p0
.end method

.method private static final displayLines$t(ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-eqz p0, :cond_0

    goto :goto_0

    .line 274
    :cond_0
    sget-object p0, Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;->INSTANCE:Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;

    invoke-virtual {p0, p2, p1}, Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;->text(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object p2

    :goto_0
    return-object p2
.end method

.method private final scoreLabel(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;
    .locals 3

    .line 391
    const-string p0, "\u548c\u724c\u756a\u70b9"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    const-string p0, "\u5f53\u524d\u542c\u724c\u756a\u70b9"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x2

    const/4 v0, 0x0

    .line 393
    const-string v1, "\uff08\u632f\u542c\u4e0d\u53ef\u8363\u548c\uff09"

    const/4 v2, 0x0

    invoke-static {p1, v1, v2, p0, v0}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 394
    move-object p0, v1

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p1, p0}, Lkotlin/text/StringsKt;->removeSuffix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 395
    sget-object p1, Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;->INSTANCE:Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;

    invoke-virtual {p1, p0, p2}, Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;->text(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;->INSTANCE:Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;

    invoke-virtual {p1, v1, p2}, Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;->text(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    return-object p1

    .line 391
    :cond_2
    :goto_0
    sget-object p0, Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;->INSTANCE:Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;->text(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final scoreValue(Lorg/json/JSONObject;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;
    .locals 9

    .line 364
    const-string p0, "points"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p0

    .line 365
    const-string v0, "yakuman"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "\u9ede"

    const-string v2, " pts"

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    const-string v7, "\u70b9"

    if-eqz v0, :cond_4

    .line 366
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->ordinal()I

    move-result p2

    aget p1, p1, p2

    if-eq p1, v6, :cond_3

    if-eq p1, v5, :cond_2

    if-eq p1, v4, :cond_1

    if-ne p1, v3, :cond_0

    .line 370
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "\u5f79\u6eff "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_0

    .line 366
    :cond_0
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 371
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "\u5f79\u6ee1 "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_0

    .line 368
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "\u5f79\u6e80 "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_0

    .line 367
    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "yakuman "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_0

    .line 374
    :cond_4
    const-string v0, "han"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    .line 375
    const-string v8, "fu"

    invoke-virtual {p1, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    .line 376
    sget-object v8, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->ordinal()I

    move-result p2

    aget p2, v8, p2

    if-eq p2, v6, :cond_8

    const-string v2, "\u7b26 "

    if-eq p2, v5, :cond_7

    const-string v5, "\u756a"

    if-eq p2, v4, :cond_6

    if-ne p2, v3, :cond_5

    .line 379
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 376
    :cond_5
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 380
    :cond_6
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 378
    :cond_7
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\u7ffb "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 377
    :cond_8
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " han "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " fu, "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private final tileName(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const/4 p0, 0x7

    .line 438
    new-array p0, p0, [Lkotlin/Pair;

    const-string v0, "E"

    const-string v1, "\u4e1c"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, p0, v1

    const-string v0, "S"

    const-string v2, "\u5357"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x1

    aput-object v0, p0, v2

    const-string v0, "W"

    const-string v3, "\u897f"

    invoke-static {v0, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v3, 0x2

    aput-object v0, p0, v3

    const-string v0, "N"

    const-string v4, "\u5317"

    invoke-static {v0, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v4, 0x3

    aput-object v0, p0, v4

    const-string v0, "P"

    const-string v4, "\u767d"

    invoke-static {v0, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v4, 0x4

    aput-object v0, p0, v4

    const-string v0, "F"

    const-string v4, "\u53d1"

    invoke-static {v0, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v4, 0x5

    aput-object v0, p0, v4

    const-string v0, "C"

    const-string v4, "\u4e2d"

    invoke-static {v0, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v4, 0x6

    aput-object v0, p0, v4

    invoke-static {p0}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object p0

    .line 439
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_0

    return-object p0

    .line 440
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    if-lt p0, v3, :cond_5

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v0, 0x30

    if-ne p0, v0, :cond_1

    const-string p0, "\u8d645"

    goto :goto_0

    :cond_1
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    invoke-static {p0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p0

    :goto_0
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v0, 0x6d

    if-eq p1, v0, :cond_4

    const/16 v0, 0x70

    if-eq p1, v0, :cond_3

    const/16 v0, 0x73

    if-eq p1, v0, :cond_2

    const-string p1, ""

    goto :goto_1

    :cond_2
    const-string p1, "\u7d22"

    goto :goto_1

    :cond_3
    const-string p1, "\u7b52"

    goto :goto_1

    :cond_4
    const-string p1, "\u4e07"

    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5
    return-object p1
.end method


# virtual methods
.method public final dataFor(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 16

    move-object/from16 v0, p1

    const-string v1, "result"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 401
    const-string v1, "recommendations"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-nez v1, :cond_0

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 402
    :cond_0
    const-string v2, "analysis"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 403
    const-string v4, "hand13"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    :goto_0
    if-eqz v2, :cond_2

    .line 404
    const-string v5, "hand14"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_1
    const/4 v5, 0x2

    .line 405
    new-array v6, v5, [Lorg/json/JSONObject;

    const/4 v7, 0x0

    aput-object v4, v6, v7

    const/4 v8, 0x1

    aput-object v2, v6, v8

    invoke-static {v6}, Lkotlin/sequences/SequencesKt;->sequenceOf([Ljava/lang/Object;)Lkotlin/sequences/Sequence;

    move-result-object v2

    new-instance v6, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion$$ExternalSyntheticLambda0;

    invoke-direct {v6}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion$$ExternalSyntheticLambda0;-><init>()V

    .line 406
    invoke-static {v2, v6}, Lkotlin/sequences/SequencesKt;->mapNotNull(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v2

    .line 407
    invoke-static {v2}, Lkotlin/sequences/SequencesKt;->firstOrNull(Lkotlin/sequences/Sequence;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-eqz v2, :cond_3

    .line 405
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_2

    :cond_3
    const/16 v2, -0x63

    .line 408
    :goto_2
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    if-eqz v2, :cond_7

    .line 410
    new-instance v9, Ljava/util/LinkedHashSet;

    invoke-direct {v9}, Ljava/util/LinkedHashSet;-><init>()V

    check-cast v9, Ljava/util/Set;

    .line 411
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v10

    move v11, v7

    :goto_3
    if-ge v11, v10, :cond_7

    .line 412
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v12

    const/4 v13, 0x3

    if-ge v12, v13, :cond_7

    .line 413
    invoke-virtual {v1, v11}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    if-nez v12, :cond_4

    goto :goto_5

    .line 414
    :cond_4
    new-array v13, v5, [Ljava/lang/String;

    const-string v14, "discard"

    aput-object v14, v13, v7

    const-string v14, "riichi"

    aput-object v14, v13, v8

    invoke-static {v13}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    const-string v14, "kind"

    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-interface {v13, v14}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_6

    .line 415
    const-string v13, "tile"

    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "optString(...)"

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v9, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_6

    .line 416
    new-instance v13, Lorg/json/JSONObject;

    invoke-virtual {v12}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v13, v14}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    move-object/from16 v14, p0

    .line 417
    invoke-virtual {v14, v12}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->probabilityPercent$MajsoulHookProbe_arm64Release(Lorg/json/JSONObject;)Ljava/lang/Double;

    move-result-object v12

    if-eqz v12, :cond_5

    check-cast v12, Ljava/lang/Number;

    move-object v15, v4

    invoke-virtual {v12}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    const-string v12, "probabilityPercent"

    invoke-virtual {v13, v12, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    goto :goto_4

    :cond_5
    move-object v15, v4

    .line 418
    :goto_4
    invoke-virtual {v6, v13}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_6

    :cond_6
    :goto_5
    move-object/from16 v14, p0

    move-object v15, v4

    :goto_6
    add-int/lit8 v11, v11, 0x1

    move-object v4, v15

    goto :goto_3

    :cond_7
    move-object v15, v4

    if-nez v2, :cond_8

    move-object v3, v15

    goto :goto_7

    :cond_8
    const/4 v3, 0x0

    .line 424
    :goto_7
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "rows"

    invoke-virtual {v1, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v2, :cond_a

    if-eqz v3, :cond_9

    .line 425
    const-string v4, "win_scores"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    if-nez v4, :cond_b

    :cond_9
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    goto :goto_8

    :cond_a
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    :cond_b
    :goto_8
    const-string v5, "scores"

    invoke-virtual {v1, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    .line 426
    const-string v4, "shanten"

    invoke-virtual {v1, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    .line 427
    const-string v2, "kitaCount"

    invoke-virtual {v0, v2, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v3, :cond_c

    .line 428
    const-string v2, "is_furiten"

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-ne v2, v8, :cond_c

    const-string v2, "\uff08\u632f\u542c\u4e0d\u53ef\u8363\u548c\uff09"

    goto :goto_9

    :cond_c
    const-string v2, ""

    :goto_9
    const-string v3, "\u5f53\u524d\u542c\u724c\u756a\u70b9"

    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "scoreLabel"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const/4 v2, 0x4

    .line 429
    const-string v3, "players"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "put(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public final displayLines$MajsoulHookProbe_arm64Release(Lorg/json/JSONObject;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            ")",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion$DisplayLine;",
            ">;"
        }
    .end annotation

    const-string v0, "data"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 261
    invoke-virtual {p0, p1, v0}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->displayLines$MajsoulHookProbe_arm64Release(Lorg/json/JSONObject;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final displayLines$MajsoulHookProbe_arm64Release(Lorg/json/JSONObject;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/util/List;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
            ")",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion$DisplayLine;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p1

    const-string v1, "data"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p2, :cond_0

    .line 271
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->SIMPLIFIED:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    goto :goto_0

    :cond_0
    move-object/from16 v1, p2

    .line 273
    :goto_0
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->SIMPLIFIED:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    const/4 v11, 0x1

    if-ne v1, v2, :cond_1

    move v12, v11

    goto :goto_1

    :cond_1
    const/4 v12, 0x0

    .line 276
    :goto_1
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move-object v13, v2

    check-cast v13, Ljava/util/List;

    const/16 v8, 0x20

    const/4 v9, 0x0

    .line 280
    const-string v5, "\u63a8\u8350\u5207\u724c \u00b7 \u51b3\u7b56\u6982\u7387"

    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object v2, v13

    move v3, v12

    move-object v4, v1

    invoke-static/range {v2 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->displayLines$line$default(Ljava/util/List;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;ZZILjava/lang/Object;)V

    .line 281
    const-string v2, "rows"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-nez v2, :cond_2

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    :cond_2
    move-object v14, v2

    .line 282
    invoke-virtual {v14}, Lorg/json/JSONArray;->length()I

    move-result v15

    const/4 v9, 0x0

    :goto_2
    const-string v8, "optString(...)"

    const-string v7, "tile"

    const/4 v5, 0x2

    const/4 v4, 0x3

    if-ge v9, v15, :cond_9

    .line 283
    invoke-virtual {v14, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 284
    const-string v3, "probabilityPercent"

    move-object/from16 p2, v7

    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v2, v3, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    .line 285
    invoke-static {v6, v7}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v3

    if-nez v3, :cond_3

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v3

    if-nez v3, :cond_3

    sget-object v3, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6, v11}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v6

    const-string v7, "%.1f%%"

    invoke-static {v3, v7, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v6, "format(...)"

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_3

    :cond_3
    const-string v3, "\u2014"

    .line 286
    :goto_3
    sget-object v6, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->ordinal()I

    move-result v7

    aget v6, v6, v7

    if-eq v6, v11, :cond_7

    if-eq v6, v5, :cond_6

    if-eq v6, v4, :cond_5

    const/4 v7, 0x4

    if-ne v6, v7, :cond_4

    goto :goto_4

    :cond_4
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 289
    :cond_5
    :goto_4
    const-string v4, "\u5207"

    goto :goto_5

    .line 288
    :cond_6
    const-string v4, "\u6253 "

    goto :goto_5

    .line 287
    :cond_7
    const-string v4, "Discard "

    :goto_5
    move-object/from16 v6, p2

    .line 291
    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v12, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->displayLines$face(ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "    "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    if-nez v9, :cond_8

    move v6, v11

    goto :goto_6

    :cond_8
    const/4 v6, 0x0

    :goto_6
    const/16 v8, 0x20

    const/16 v16, 0x0

    const/4 v7, 0x0

    move-object v2, v13

    move v3, v12

    move-object v4, v1

    move/from16 v17, v9

    move-object/from16 v9, v16

    invoke-static/range {v2 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->displayLines$line$default(Ljava/util/List;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;ZZILjava/lang/Object;)V

    add-int/lit8 v9, v17, 0x1

    goto/16 :goto_2

    :cond_9
    move-object v6, v7

    const/4 v7, 0x4

    .line 293
    const-string v2, "scores"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-nez v2, :cond_a

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    :cond_a
    move-object v15, v2

    .line 294
    invoke-virtual {v14}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-nez v2, :cond_b

    invoke-virtual {v15}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-nez v2, :cond_b

    const/16 v9, 0x10

    const/4 v14, 0x0

    const-string v16, "\u7b49\u5f85\u51fa\u724c\u673a\u4f1a"

    const/16 v17, 0x0

    const/16 v18, 0x1

    move-object v2, v13

    move v3, v12

    move v10, v4

    move-object v4, v1

    move v10, v5

    move-object/from16 v5, v16

    move-object v7, v6

    move/from16 v6, v17

    move-object v10, v7

    move/from16 v7, v18

    move-object v11, v8

    move v8, v9

    move-object v9, v14

    invoke-static/range {v2 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->displayLines$line$default(Ljava/util/List;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;ZZILjava/lang/Object;)V

    goto :goto_7

    :cond_b
    move-object v10, v6

    move-object v11, v8

    .line 295
    :goto_7
    invoke-virtual {v15}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_1e

    .line 296
    const-string v2, "scoreLabel"

    const-string v3, "\u548c\u724c\u756a\u70b9"

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v12, :cond_c

    goto :goto_8

    .line 297
    :cond_c
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v3, p0

    invoke-direct {v3, v2, v1}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->scoreLabel(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object v2

    :goto_8
    move-object v5, v2

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object v2, v13

    move v3, v12

    move-object v4, v1

    invoke-static/range {v2 .. v7}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->displayLines$line(Ljava/util/List;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;ZZ)V

    .line 298
    invoke-virtual {v15}, Lorg/json/JSONArray;->length()I

    move-result v14

    const/4 v9, 0x0

    :goto_9
    if-ge v9, v14, :cond_1d

    .line 299
    invoke-virtual {v15, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 300
    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v12, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->displayLines$face(ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 301
    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->ordinal()I

    move-result v4

    aget v3, v3, v4

    const/4 v4, 0x1

    if-eq v3, v4, :cond_10

    const/4 v4, 0x2

    if-eq v3, v4, :cond_f

    const/4 v4, 0x3

    const/4 v7, 0x4

    if-eq v3, v4, :cond_e

    if-ne v3, v7, :cond_d

    goto :goto_a

    :cond_d
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 304
    :cond_e
    :goto_a
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u548c"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_b

    :cond_f
    const/4 v7, 0x4

    .line 303
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u548c\u4e86 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_b

    :cond_10
    const/4 v7, 0x4

    .line 302
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Win "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_b
    move-object v5, v2

    const/4 v6, 0x1

    const/16 v18, 0x1

    move-object v2, v13

    move v3, v12

    move-object v4, v1

    move/from16 v7, v18

    .line 306
    invoke-static/range {v2 .. v7}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->displayLines$line(Ljava/util/List;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;ZZ)V

    .line 319
    const-string v2, "ron"

    invoke-static {v8, v12, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->displayLines$scoreText(Lorg/json/JSONObject;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 320
    const-string v3, "tsumo"

    invoke-static {v8, v12, v1, v3}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->displayLines$scoreText(Lorg/json/JSONObject;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 321
    const-string v4, " / \u81ea\u6478 "

    if-eqz v12, :cond_12

    .line 322
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u8363\u548c "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/16 v18, 0x10

    const/16 v19, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, v13

    move v3, v12

    move-object v4, v1

    move-object/from16 v21, v8

    move/from16 v8, v18

    move/from16 v18, v9

    move-object/from16 v9, v19

    invoke-static/range {v2 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->displayLines$line$default(Ljava/util/List;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;ZZILjava/lang/Object;)V

    :cond_11
    move-object/from16 v20, v10

    const/4 v10, 0x4

    goto/16 :goto_c

    :cond_12
    move-object/from16 v21, v8

    move/from16 v18, v9

    .line 327
    sget-object v5, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->ordinal()I

    move-result v6

    aget v5, v5, v6

    const/4 v6, 0x1

    if-eq v5, v6, :cond_15

    const/4 v6, 0x2

    if-eq v5, v6, :cond_14

    const/4 v6, 0x3

    if-eq v5, v6, :cond_11

    const/4 v9, 0x4

    if-ne v5, v9, :cond_13

    .line 333
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u69ae\u548c "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/16 v8, 0x10

    const/16 v19, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, v13

    move v3, v12

    move-object v4, v1

    move-object/from16 v20, v10

    move v10, v9

    move-object/from16 v9, v19

    invoke-static/range {v2 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->displayLines$line$default(Ljava/util/List;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;ZZILjava/lang/Object;)V

    goto :goto_c

    .line 327
    :cond_13
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    :cond_14
    move-object/from16 v20, v10

    const/4 v10, 0x4

    .line 329
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u30ed\u30f3 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \u00b7 \u30c4\u30e2 "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/16 v8, 0x10

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, v13

    move v3, v12

    move-object v4, v1

    invoke-static/range {v2 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->displayLines$line$default(Ljava/util/List;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;ZZILjava/lang/Object;)V

    goto :goto_c

    :cond_15
    move-object/from16 v20, v10

    const/4 v10, 0x4

    .line 328
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Ron "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \u00b7 Tsumo "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/16 v8, 0x10

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, v13

    move v3, v12

    move-object v4, v1

    invoke-static/range {v2 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->displayLines$line$default(Ljava/util/List;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;ZZILjava/lang/Object;)V

    .line 337
    :goto_c
    const-string v2, "riichi_ron"

    move-object/from16 v3, v21

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "riichi_tsumo"

    if-nez v4, :cond_17

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_16

    goto :goto_e

    :cond_16
    :goto_d
    const/16 v16, 0x1

    const/16 v19, 0x2

    goto/16 :goto_f

    .line 338
    :cond_17
    :goto_e
    invoke-static {v3, v12, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->displayLines$scoreText(Lorg/json/JSONObject;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 339
    invoke-static {v3, v12, v1, v5}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->displayLines$scoreText(Lorg/json/JSONObject;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 340
    const-string v4, " / \u6478"

    if-eqz v12, :cond_18

    .line 341
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u7acb\u76f4 \u8363"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/16 v8, 0x10

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, v13

    move v3, v12

    move-object v4, v1

    invoke-static/range {v2 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->displayLines$line$default(Ljava/util/List;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;ZZILjava/lang/Object;)V

    goto :goto_d

    .line 343
    :cond_18
    sget-object v5, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->ordinal()I

    move-result v6

    aget v5, v5, v6

    const/4 v9, 0x1

    if-eq v5, v9, :cond_1c

    const/4 v8, 0x2

    if-eq v5, v8, :cond_1b

    const/4 v6, 0x3

    if-eq v5, v6, :cond_1a

    if-ne v5, v10, :cond_19

    .line 347
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u7acb\u76f4 \u69ae"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/16 v16, 0x10

    const/16 v17, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, v13

    move v3, v12

    move-object v4, v1

    move/from16 v19, v8

    move/from16 v8, v16

    move/from16 v16, v9

    move-object/from16 v9, v17

    invoke-static/range {v2 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->displayLines$line$default(Ljava/util/List;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;ZZILjava/lang/Object;)V

    goto :goto_f

    .line 343
    :cond_19
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    :cond_1a
    move/from16 v19, v8

    move/from16 v16, v9

    goto :goto_f

    :cond_1b
    move/from16 v19, v8

    move/from16 v16, v9

    .line 345
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u30ea\u30fc\u30c1 \u30ed\u30f3"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \u00b7 \u30c4\u30e2"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/16 v8, 0x10

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, v13

    move v3, v12

    move-object v4, v1

    invoke-static/range {v2 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->displayLines$line$default(Ljava/util/List;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;ZZILjava/lang/Object;)V

    goto :goto_f

    :cond_1c
    move/from16 v16, v9

    const/16 v19, 0x2

    .line 344
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Riichi \u00b7 ron "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \u00b7 tsumo "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/16 v8, 0x10

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, v13

    move v3, v12

    move-object v4, v1

    invoke-static/range {v2 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->displayLines$line$default(Ljava/util/List;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;ZZILjava/lang/Object;)V

    :goto_f
    add-int/lit8 v9, v18, 0x1

    move-object/from16 v10, v20

    goto/16 :goto_9

    :cond_1d
    const/16 v8, 0x10

    const/4 v9, 0x0

    .line 353
    const-string v5, "\u57fa\u7840\u4f30\u7b97\uff1b\u4e0d\u542b\u91cc\u5b9d/\u4e00\u53d1/\u672c\u573a/\u4f9b\u6258/\u548c\u724c\u8d645"

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, v13

    move v3, v12

    move-object v4, v1

    invoke-static/range {v2 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->displayLines$line$default(Ljava/util/List;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;ZZILjava/lang/Object;)V

    .line 354
    const-string v2, "players"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_21

    const-string v2, "kitaCount"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u62d4\u5317 \u00d7"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\uff1a\u5df2\u8ba1\u5165\u4e09\u9ebb\u756a\u6570"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/16 v8, 0x10

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, v13

    move v3, v12

    move-object v4, v1

    invoke-static/range {v2 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->displayLines$line$default(Ljava/util/List;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;ZZILjava/lang/Object;)V

    goto :goto_12

    .line 356
    :cond_1e
    const-string v2, "shanten"

    const/16 v3, -0x63

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_1f

    .line 357
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\u5411\u542c \u00b7 \u542c\u724c\u540e\u663e\u793a\u756a\u70b9"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_10
    move-object v5, v0

    goto :goto_11

    :cond_1f
    if-nez v0, :cond_20

    const-string v0, "\u5df2\u542c\u724c \u00b7 \u6682\u65e0\u53ef\u7528\u756a\u70b9"

    goto :goto_10

    :cond_20
    const-string v0, "\u7b49\u5f85\u624b\u724c\u5206\u6790"

    goto :goto_10

    :goto_11
    const/16 v8, 0x10

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, v13

    move v3, v12

    move-object v4, v1

    invoke-static/range {v2 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$Companion;->displayLines$line$default(Ljava/util/List;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;ZZILjava/lang/Object;)V

    :cond_21
    :goto_12
    return-object v13
.end method

.method public final probabilityPercent$MajsoulHookProbe_arm64Release(Lorg/json/JSONObject;)Ljava/lang/Double;
    .locals 8

    const-string p0, "row"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 432
    const-string p0, "weight"

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {p1, p0, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    .line 433
    invoke-static {v2, v3}, Ljava/lang/Double;->isInfinite(D)Z

    move-result p0

    if-nez p0, :cond_0

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result p0

    if-nez p0, :cond_0

    const-wide/16 v4, 0x0

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    invoke-static/range {v2 .. v7}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    .line 434
    :cond_0
    const-string p0, "policyProbability"

    invoke-virtual {p1, p0, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide p0

    .line 435
    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    move-object p1, p0

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isInfinite(D)Z

    move-result p1

    const/4 v2, 0x0

    if-nez p1, :cond_1

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    move-object p0, v2

    :goto_0
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p0

    const-wide/high16 v0, 0x4059000000000000L    # 100.0

    mul-double v2, p0, v0

    const-wide/16 v4, 0x0

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    invoke-static/range {v2 .. v7}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    :cond_2
    return-object v2
.end method
