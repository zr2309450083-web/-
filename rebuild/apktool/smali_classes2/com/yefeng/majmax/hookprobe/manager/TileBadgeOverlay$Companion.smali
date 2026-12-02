.class public final Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;
.super Ljava/lang/Object;
.source "TileBadgeOverlay.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;,
        Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeSize;,
        Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeVertical;,
        Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTileBadgeOverlay.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TileBadgeOverlay.kt\ncom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1632:1\n1#2:1633\n1557#3:1634\n1628#3,3:1635\n774#3:1638\n865#3,2:1639\n3467#3,10:1641\n774#3:1651\n865#3,2:1652\n774#3:1654\n865#3,2:1655\n1544#3:1657\n774#3:1658\n865#3,2:1659\n295#3,2:1661\n295#3,2:1663\n*S KotlinDebug\n*F\n+ 1 TileBadgeOverlay.kt\ncom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion\n*L\n344#1:1634\n344#1:1635,3\n344#1:1638\n344#1:1639,2\n348#1:1641,10\n349#1:1651\n349#1:1652,2\n411#1:1654\n411#1:1655,2\n525#1:1657\n539#1:1658\n539#1:1659,2\n543#1:1661,2\n544#1:1663,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u009a\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0006\n\u0000\n\u0002\u0010\"\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010$\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u000f\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\r\u0008\u0086\u0003\u0018\u00002\u00020\u0001:\u0003cdeB\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\'\u0010\u000e\u001a\u00020\u00082\u0006\u0010\u000f\u001a\u00020\u00082\u0006\u0010\u0010\u001a\u00020\u00112\u0008\u0008\u0002\u0010\u0012\u001a\u00020\u0013H\u0000\u00a2\u0006\u0002\u0008\u0014J\u0015\u0010*\u001a\u00020+2\u0006\u0010,\u001a\u00020-H\u0000\u00a2\u0006\u0002\u0008.J\u0015\u0010/\u001a\u00020\u00082\u0006\u00100\u001a\u00020\u0008H\u0000\u00a2\u0006\u0002\u00081J)\u00102\u001a\u0008\u0012\u0004\u0012\u000204032\u0006\u00105\u001a\u00020-2\u000c\u00106\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007H\u0000\u00a2\u0006\u0002\u00087J\'\u00108\u001a\u0004\u0018\u00010\u001b2\u000c\u00109\u001a\u0008\u0012\u0004\u0012\u00020:032\u0006\u0010;\u001a\u00020<H\u0000\u00a2\u0006\u0004\u0008=\u0010>J\u001f\u0010?\u001a\u0004\u0018\u00010\u00172\u000c\u0010@\u001a\u0008\u0012\u0004\u0012\u00020\u001703H\u0000\u00a2\u0006\u0004\u0008A\u0010BJ)\u0010C\u001a\u0010\u0012\u0004\u0012\u00020\u0017\u0012\u0004\u0012\u00020\u001b\u0018\u00010D2\u000c\u00109\u001a\u0008\u0012\u0004\u0012\u00020:03H\u0000\u00a2\u0006\u0002\u0008EJ7\u0010F\u001a\u0004\u0018\u00010G2\u000c\u00109\u001a\u0008\u0012\u0004\u0012\u00020:032\u0008\u0010;\u001a\u0004\u0018\u00010<2\u0006\u0010H\u001a\u00020\u001b2\u0006\u0010I\u001a\u00020\u001bH\u0000\u00a2\u0006\u0002\u0008JJ7\u0010K\u001a\u0004\u0018\u00010L2\u0006\u0010M\u001a\u00020\u001b2\u0006\u0010N\u001a\u00020\u001b2\u0006\u0010O\u001a\u00020\u001b2\u0006\u0010P\u001a\u00020\u001b2\u0006\u0010I\u001a\u00020\u001bH\u0000\u00a2\u0006\u0002\u0008QJ\u0015\u0010N\u001a\u00020\u001b2\u0006\u0010I\u001a\u00020\u001bH\u0000\u00a2\u0006\u0002\u0008RJ1\u0010S\u001a\u00020T2\u000c\u0010U\u001a\u0008\u0012\u0004\u0012\u00020V032\u000c\u00109\u001a\u0008\u0012\u0004\u0012\u00020:032\u0006\u0010;\u001a\u00020<H\u0000\u00a2\u0006\u0002\u0008WJ]\u0010X\u001a\u00020Y2\u0006\u0010Z\u001a\u00020\u001b2\u0006\u0010[\u001a\u00020\u001b2\u0006\u0010H\u001a\u00020\u001b2\u0006\u0010I\u001a\u00020\u001b2\u0006\u0010\\\u001a\u00020\u001b2\u0006\u0010]\u001a\u00020\u001b2\u0006\u0010^\u001a\u00020\u001b2\u0006\u0010_\u001a\u00020\u001b2\u0006\u0010`\u001a\u00020\u001b2\u0006\u0010a\u001a\u00020\u001bH\u0000\u00a2\u0006\u0002\u0008bR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u00080\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u000c\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u00080\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u00080\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u00080\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0017X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0017X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u001bX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0017X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0017X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u0017X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020\u0017X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\u0017X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020\u0017X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020\u0017X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020\u0017X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020\u0017X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020\u0017X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\'\u001a\u00020\u0017X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020\u0017X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020\u0017X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006f"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;",
        "",
        "<init>",
        "()V",
        "EPS",
        "",
        "DISCARD_KINDS",
        "",
        "",
        "BUTTON_KINDS",
        "KIND_TO_BUTTON_KEY",
        "",
        "KIND_DISPLAY_NAME",
        "BUTTON_NEUTRAL_NAME",
        "actionLabel",
        "kind",
        "language",
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
        "neutral",
        "",
        "actionLabel$MajsoulHookProbe_arm64Release",
        "HONOR_TO_Z",
        "TILE_TOP_OFFSET_OF_FRAME_HEIGHT",
        "",
        "CARD_HEIGHT_MIN_OF_FRAME",
        "CARD_HEIGHT_MAX_OF_FRAME",
        "BADGE_GAP_DP",
        "",
        "TILE_FACE_HEIGHT_OF_FRAME",
        "BADGE_WIDTH_TO_TILE_PITCH",
        "TILE_PITCH_OF_FRAME_WIDTH",
        "TILE_PITCH_TOLERANCE",
        "MIN_TILE_PITCH_OF_FRAME_WIDTH",
        "MAX_TILE_PITCH_OF_FRAME_WIDTH",
        "BADGE_HEIGHT_MIN_OF_FRAME",
        "BADGE_HEIGHT_MAX_OF_FRAME",
        "BADGE_ACTION_TEXT_SP",
        "BADGE_WEIGHT_TEXT_SP",
        "HAND_CARD_ASPECT",
        "REFERENCE_FRAME_HEIGHT",
        "EDGE_INSET_REF",
        "MIN_BADGE_HEIGHT_REF",
        "filterCoords",
        "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$FilteredCoords;",
        "coords",
        "Lorg/json/JSONArray;",
        "filterCoords$MajsoulHookProbe_arm64Release",
        "canonicalTile",
        "tile",
        "canonicalTile$MajsoulHookProbe_arm64Release",
        "resolveButtonHints",
        "",
        "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;",
        "rows",
        "visibleKeys",
        "resolveButtonHints$MajsoulHookProbe_arm64Release",
        "estimateCardHeightPx",
        "views",
        "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;",
        "mapping",
        "Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;",
        "estimateCardHeightPx$MajsoulHookProbe_arm64Release",
        "(Ljava/util/List;Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)Ljava/lang/Integer;",
        "medianOf",
        "values",
        "medianOf$MajsoulHookProbe_arm64Release",
        "(Ljava/util/List;)Ljava/lang/Float;",
        "deriveTilePitchSourcePx",
        "Lkotlin/Pair;",
        "deriveTilePitchSourcePx$MajsoulHookProbe_arm64Release",
        "deriveBadgeSizePx",
        "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeSize;",
        "frameWidth",
        "frameHeight",
        "deriveBadgeSizePx$MajsoulHookProbe_arm64Release",
        "computeBadgeTop",
        "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeVertical;",
        "anchorY",
        "tileTopOffsetPx",
        "badgeHeightPx",
        "gapPx",
        "computeBadgeTop$MajsoulHookProbe_arm64Release",
        "tileTopOffsetPx$MajsoulHookProbe_arm64Release",
        "computeBadgePlacement",
        "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;",
        "hints",
        "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;",
        "computeBadgePlacement$MajsoulHookProbe_arm64Release",
        "buildMapping",
        "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;",
        "sourceW",
        "sourceH",
        "frameOriginX",
        "frameOriginY",
        "viewportLeft",
        "viewportTop",
        "viewportW",
        "viewportH",
        "buildMapping$MajsoulHookProbe_arm64Release",
        "BadgePlacement",
        "BadgeSize",
        "BadgeVertical",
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
.method private constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;-><init>()V

    return-void
.end method

.method public static synthetic actionLabel$MajsoulHookProbe_arm64Release$default(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;ZILjava/lang/Object;)Ljava/lang/String;
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 88
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;->actionLabel$MajsoulHookProbe_arm64Release(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final actionLabel$MajsoulHookProbe_arm64Release(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Z)Ljava/lang/String;
    .locals 9

    const-string p0, "kind"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "language"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 89
    const-string p0, "discard"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p3, "\u5207"

    goto :goto_1

    :cond_0
    if-eqz p3, :cond_1

    .line 90
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->access$getBUTTON_NEUTRAL_NAME$cp()Ljava/util/Map;

    move-result-object p3

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->access$getKIND_DISPLAY_NAME$cp()Ljava/util/Map;

    move-result-object p3

    :goto_0
    invoke-interface {p3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    if-nez p3, :cond_2

    move-object p3, p1

    .line 91
    :cond_2
    :goto_1
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->ordinal()I

    move-result p2

    aget p2, v0, p2

    const/4 v0, 0x1

    if-eq p2, v0, :cond_1e

    const/4 v0, 0x2

    const-string v1, "pass"

    const-string v2, "kita"

    const-string v3, "kan"

    if-eq p2, v0, :cond_17

    const/4 v0, 0x3

    const-string v4, "abort"

    const-string v5, "hora"

    const-string v6, "pon"

    const-string v7, "chi"

    const-string v8, "riichi"

    if-eq p2, v0, :cond_d

    const/4 v0, 0x4

    if-ne p2, v0, :cond_c

    .line 101
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p2

    sparse-switch p2, :sswitch_data_0

    goto/16 :goto_2

    :sswitch_0
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto/16 :goto_2

    .line 102
    :cond_3
    const-string p3, "\u6253"

    goto/16 :goto_2

    .line 101
    :sswitch_1
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto/16 :goto_2

    .line 103
    :cond_4
    const-string p3, "\u6d41\u5c40"

    goto/16 :goto_2

    .line 101
    :sswitch_2
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto/16 :goto_2

    .line 104
    :cond_5
    const-string p3, "\u30d1\u30b9"

    goto/16 :goto_2

    .line 101
    :sswitch_3
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    goto/16 :goto_2

    .line 104
    :cond_6
    const-string p3, "\u5317\u629c\u304d"

    goto/16 :goto_2

    .line 101
    :sswitch_4
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    goto/16 :goto_2

    .line 103
    :cond_7
    const-string p3, "\u548c\u4e86"

    goto/16 :goto_2

    .line 101
    :sswitch_5
    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8

    goto/16 :goto_2

    .line 102
    :cond_8
    const-string p3, "\u30dd\u30f3"

    goto/16 :goto_2

    .line 101
    :sswitch_6
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9

    goto/16 :goto_2

    .line 102
    :cond_9
    const-string p3, "\u30ab\u30f3"

    goto/16 :goto_2

    .line 101
    :sswitch_7
    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a

    goto/16 :goto_2

    .line 102
    :cond_a
    const-string p3, "\u30c1\u30fc"

    goto/16 :goto_2

    .line 101
    :sswitch_8
    invoke-virtual {p1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b

    goto/16 :goto_2

    .line 103
    :cond_b
    const-string p3, "\u30ea\u30fc\u30c1"

    goto/16 :goto_2

    .line 91
    :cond_c
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 96
    :cond_d
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p2

    sparse-switch p2, :sswitch_data_1

    goto/16 :goto_2

    :sswitch_9
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_e

    goto/16 :goto_2

    .line 97
    :cond_e
    const-string p3, "Cut"

    goto/16 :goto_2

    .line 96
    :sswitch_a
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_f

    goto/16 :goto_2

    .line 98
    :cond_f
    const-string p3, "Draw"

    goto/16 :goto_2

    .line 96
    :sswitch_b
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_10

    goto/16 :goto_2

    .line 99
    :cond_10
    const-string p3, "Pass"

    goto/16 :goto_2

    .line 96
    :sswitch_c
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_11

    goto/16 :goto_2

    .line 99
    :cond_11
    const-string p3, "Kita"

    goto/16 :goto_2

    .line 96
    :sswitch_d
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_12

    goto/16 :goto_2

    .line 98
    :cond_12
    const-string p3, "Win"

    goto/16 :goto_2

    .line 96
    :sswitch_e
    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_13

    goto :goto_2

    .line 97
    :cond_13
    const-string p3, "Pon"

    goto :goto_2

    .line 96
    :sswitch_f
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_14

    goto :goto_2

    .line 97
    :cond_14
    const-string p3, "Kan"

    goto :goto_2

    .line 96
    :sswitch_10
    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_15

    goto :goto_2

    .line 97
    :cond_15
    const-string p3, "Chi"

    goto :goto_2

    .line 96
    :sswitch_11
    invoke-virtual {p1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_16

    goto :goto_2

    .line 98
    :cond_16
    const-string p3, "Riichi"

    goto :goto_2

    .line 93
    :cond_17
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p0

    const p2, 0x19dd8

    if-eq p0, p2, :cond_1c

    const p2, 0x323c4b

    if-eq p0, p2, :cond_1a

    const p2, 0x346411

    if-eq p0, p2, :cond_18

    goto :goto_2

    :cond_18
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_19

    goto :goto_2

    .line 94
    :cond_19
    const-string p3, "\u8df3\u904e"

    goto :goto_2

    .line 93
    :cond_1a
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1b

    goto :goto_2

    .line 94
    :cond_1b
    const-string p3, "\u62d4\u5317"

    goto :goto_2

    .line 93
    :cond_1c
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1d

    goto :goto_2

    .line 94
    :cond_1d
    const-string p3, "\u69d3"

    :cond_1e
    :goto_2
    return-object p3

    nop

    :sswitch_data_0
    .sparse-switch
        -0x377ea9ae -> :sswitch_8
        0x180a4 -> :sswitch_7
        0x19dd8 -> :sswitch_6
        0x1b24f -> :sswitch_5
        0x30f576 -> :sswitch_4
        0x323c4b -> :sswitch_3
        0x346411 -> :sswitch_2
        0x5852330 -> :sswitch_1
        0x639f089e -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        -0x377ea9ae -> :sswitch_11
        0x180a4 -> :sswitch_10
        0x19dd8 -> :sswitch_f
        0x1b24f -> :sswitch_e
        0x30f576 -> :sswitch_d
        0x323c4b -> :sswitch_c
        0x346411 -> :sswitch_b
        0x5852330 -> :sswitch_a
        0x639f089e -> :sswitch_9
    .end sparse-switch
.end method

.method public final buildMapping$MajsoulHookProbe_arm64Release(IIIIIIIIII)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;
    .locals 11

    const/4 v0, 0x0

    if-lez p1, :cond_6

    if-gtz p2, :cond_0

    goto :goto_2

    :cond_0
    if-lez p3, :cond_5

    if-gtz p4, :cond_1

    goto :goto_1

    :cond_1
    if-lez p9, :cond_4

    if-gtz p10, :cond_2

    goto :goto_0

    .line 601
    :cond_2
    new-instance v10, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;

    move-object v1, v10

    move v2, p1

    move v3, p2

    move/from16 v4, p7

    move/from16 v5, p8

    move/from16 v6, p9

    move/from16 v7, p10

    move/from16 v8, p5

    move/from16 v9, p6

    invoke-direct/range {v1 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;-><init>(IIIIIIII)V

    .line 611
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;

    invoke-virtual {v1, v10}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;->isUsable(Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 612
    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;

    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;->METRICS_INVALID:Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;

    invoke-direct {v1, v0, v2, v10}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;-><init>(Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)V

    return-object v1

    .line 614
    :cond_3
    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;

    invoke-direct {v1, v10, v0, v10}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;-><init>(Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)V

    return-object v1

    .line 599
    :cond_4
    :goto_0
    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;

    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;->METRICS_INVALID:Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;

    invoke-direct {v1, v0, v2, v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;-><init>(Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)V

    return-object v1

    .line 594
    :cond_5
    :goto_1
    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;

    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;->FRAME_UNMEASURED:Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;

    invoke-direct {v1, v0, v2, v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;-><init>(Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)V

    return-object v1

    .line 588
    :cond_6
    :goto_2
    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;

    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;->SOURCE_MISSING:Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;

    invoke-direct {v1, v0, v2, v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$MappingResult;-><init>(Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;Lcom/yefeng/majmax/hookprobe/manager/FrameFailure;Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)V

    return-object v1
.end method

.method public final canonicalTile$MajsoulHookProbe_arm64Release(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string p0, "tile"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 248
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    .line 249
    move-object p1, p0

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "null"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "?"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 250
    :cond_1
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->access$getHONOR_TO_Z$cp()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_2

    return-object v0

    .line 251
    :cond_2
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "^0([mps])$"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lkotlin/text/Regex;->matches(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "5"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "r"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_3
    :goto_0
    return-object p0
.end method

.method public final computeBadgePlacement$MajsoulHookProbe_arm64Release(Ljava/util/List;Ljava/util/List;Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;",
            ">;",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;",
            ">;",
            "Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;",
            ")",
            "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v8, p3

    const-string v2, "hints"

    move-object/from16 v3, p1

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "views"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "mapping"

    invoke-static {v8, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 514
    new-instance v9, Ljava/util/HashMap;

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v9, v2}, Ljava/util/HashMap;-><init>(I)V

    .line 515
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_12

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_7

    .line 518
    :cond_0
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;

    invoke-virtual {v2, v8}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;->isUsable(Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 519
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;

    move-object v11, v9

    check-cast v11, Ljava/util/Map;

    const/16 v16, 0x10

    const/16 v17, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-string v14, ""

    const/4 v15, 0x0

    move-object v10, v0

    invoke-direct/range {v10 .. v17}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;-><init>(Ljava/util/Map;IILjava/lang/String;Ljava/lang/Integer;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    .line 525
    :cond_1
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .line 1657
    new-instance v4, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$computeBadgePlacement$$inlined$groupingBy$1;

    invoke-direct {v4, v2}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$computeBadgePlacement$$inlined$groupingBy$1;-><init>(Ljava/lang/Iterable;)V

    check-cast v4, Lkotlin/collections/Grouping;

    .line 525
    invoke-static {v4}, Lkotlin/collections/GroupingKt;->eachCount(Lkotlin/collections/Grouping;)Ljava/util/Map;

    move-result-object v10

    .line 528
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 532
    new-instance v12, Ljava/util/HashSet;

    invoke-direct {v12}, Ljava/util/HashSet;-><init>()V

    .line 534
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    const/4 v15, 0x0

    :goto_0
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_11

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v16, v2

    check-cast v16, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;

    .line 535
    invoke-virtual/range {v16 .. v16}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;->getTile()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;->canonicalTile$MajsoulHookProbe_arm64Release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 536
    invoke-interface {v10, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    move v5, v2

    goto :goto_1

    :cond_2
    const/4 v5, 0x0

    .line 539
    :goto_1
    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->getIndices(Ljava/util/Collection;)Lkotlin/ranges/IntRange;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 1658
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 1659
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    .line 540
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v12, v14}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_3

    sget-object v14, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->Companion:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;

    invoke-virtual {v6}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->getTile()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v14, v6}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;->canonicalTile$MajsoulHookProbe_arm64Release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 1659
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 1660
    :cond_4
    check-cast v3, Ljava/util/List;

    .line 542
    invoke-virtual/range {v16 .. v16}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;->getTsumogiri()Ljava/lang/Boolean;

    move-result-object v2

    const/4 v4, 0x1

    .line 543
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    move-object v2, v3

    check-cast v2, Ljava/lang/Iterable;

    .line 1661
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v14, v4

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->intValue()I

    move-result v14

    .line 543
    invoke-interface {v1, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;

    invoke-virtual {v14}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->isLast()Z

    move-result v14

    if-eqz v14, :cond_5

    move-object v6, v4

    goto :goto_3

    :cond_6
    const/4 v6, 0x0

    .line 1662
    :goto_3
    check-cast v6, Ljava/lang/Integer;

    const/4 v14, 0x0

    goto :goto_5

    :cond_7
    const/4 v14, 0x0

    .line 544
    invoke-static {v14}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    move-object v2, v3

    check-cast v2, Ljava/lang/Iterable;

    .line 1663
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v17, v4

    check-cast v17, Ljava/lang/Number;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->intValue()I

    move-result v6

    .line 544
    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;

    invoke-virtual {v6}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->isLast()Z

    move-result v6

    if-nez v6, :cond_8

    move-object v6, v4

    goto :goto_4

    :cond_9
    const/4 v6, 0x0

    .line 1664
    :goto_4
    check-cast v6, Ljava/lang/Integer;

    goto :goto_5

    :cond_a
    if-nez v2, :cond_10

    const/4 v6, 0x0

    :goto_5
    if-nez v6, :cond_b

    .line 547
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Ljava/lang/Integer;

    :cond_b
    if-nez v6, :cond_c

    add-int/lit8 v15, v15, 0x1

    move v14, v5

    move-object/from16 v17, v10

    move-object v10, v7

    goto :goto_6

    .line 551
    :cond_c
    invoke-virtual {v12, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 552
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;

    .line 553
    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;

    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->getNormX()D

    move-result-wide v17

    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->getNormY()D

    move-result-wide v19

    move-object v2, v3

    move-wide/from16 v3, v17

    move v14, v5

    move-wide/from16 v5, v19

    move-object/from16 v17, v10

    move-object v10, v7

    move-object/from16 v7, p3

    invoke-virtual/range {v2 .. v7}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;->toLocalPx(DDLcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)Lkotlin/Pair;

    move-result-object v2

    if-eqz v2, :cond_d

    .line 554
    move-object v3, v9

    check-cast v3, Ljava/util/Map;

    invoke-virtual/range {v16 .. v16}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;->getHandIndex()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    :cond_d
    add-int/lit8 v15, v15, 0x1

    .line 556
    :goto_6
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    const/16 v3, 0x70

    if-ge v2, v3, :cond_f

    .line 557
    move-object v2, v11

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_e

    const/16 v2, 0x20

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 558
    :cond_e
    invoke-virtual/range {v16 .. v16}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$DiscardHint;->getTile()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x3d

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x3a

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_f
    move-object/from16 v10, v17

    goto/16 :goto_0

    .line 542
    :cond_10
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 561
    :cond_11
    new-instance v6, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;

    move-object v2, v9

    check-cast v2, Ljava/util/Map;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v3, "toString(...)"

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 562
    invoke-virtual {v0, v1, v8}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;->estimateCardHeightPx$MajsoulHookProbe_arm64Release(Ljava/util/List;Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)Ljava/lang/Integer;

    move-result-object v5

    const/4 v3, 0x0

    move-object v0, v6

    move-object v1, v2

    move v2, v3

    move v3, v15

    .line 561
    invoke-direct/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;-><init>(Ljava/util/Map;IILjava/lang/String;Ljava/lang/Integer;)V

    return-object v6

    .line 516
    :cond_12
    :goto_7
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;

    move-object v8, v9

    check-cast v8, Ljava/util/Map;

    const/16 v13, 0x10

    const/4 v14, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-string v11, ""

    const/4 v12, 0x0

    move-object v7, v0

    invoke-direct/range {v7 .. v14}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgePlacement;-><init>(Ljava/util/Map;IILjava/lang/String;Ljava/lang/Integer;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method

.method public final computeBadgeTop$MajsoulHookProbe_arm64Release(IIIII)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeVertical;
    .locals 0

    const/4 p0, 0x0

    if-gtz p5, :cond_0

    return-object p0

    :cond_0
    sub-int/2addr p1, p2

    sub-int p2, p1, p3

    sub-int/2addr p2, p4

    sub-int p4, p1, p4

    if-gtz p4, :cond_1

    return-object p0

    .line 494
    :cond_1
    invoke-static {p3, p4}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 p3, 0x0

    sub-int/2addr p5, p0

    .line 498
    invoke-static {p2, p3, p5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p2

    .line 499
    new-instance p3, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeVertical;

    invoke-direct {p3, p2, p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeVertical;-><init>(III)V

    return-object p3
.end method

.method public final deriveBadgeSizePx$MajsoulHookProbe_arm64Release(Ljava/util/List;Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;II)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeSize;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;",
            ">;",
            "Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;",
            "II)",
            "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeSize;"
        }
    .end annotation

    const-string v0, "views"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-lez p3, :cond_4

    if-gtz p4, :cond_0

    goto/16 :goto_2

    :cond_0
    int-to-float p3, p3

    const v0, 0x3cf5c28f    # 0.03f

    mul-float v1, p3, v0

    const v2, 0x3d6147ae    # 0.055f

    mul-float/2addr v2, p3

    .line 428
    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;->deriveTilePitchSourcePx$MajsoulHookProbe_arm64Release(Ljava/util/List;)Lkotlin/Pair;

    move-result-object p0

    const/4 p1, 0x1

    if-eqz p2, :cond_1

    .line 429
    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;

    invoke-virtual {v3, p2}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;->isUsable(Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)Z

    move-result v3

    if-eqz v3, :cond_1

    move v3, p1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    const v4, 0x3f70a3d7    # 0.94f

    if-eqz p0, :cond_3

    if-eqz v3, :cond_3

    .line 437
    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getViewportW()I

    move-result p2

    int-to-float p2, p2

    div-float/2addr p2, p3

    .line 438
    invoke-virtual {p0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    mul-float/2addr v3, p3

    const/high16 p3, 0x3f000000    # 0.5f

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {p2, p3, v5}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p2

    mul-float/2addr v3, p2

    .line 439
    invoke-static {v3, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p2

    mul-float/2addr p2, v4

    .line 440
    invoke-virtual {p0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    const/4 p3, 0x2

    if-lt p0, p3, :cond_2

    const-string p0, "pitch"

    goto :goto_1

    :cond_2
    const-string p0, "mixed"

    goto :goto_1

    :cond_3
    const p0, 0x3d23d70a    # 0.04f

    mul-float/2addr p3, p0

    mul-float p2, p3, v4

    .line 443
    const-string p0, "fallback"

    :goto_1
    int-to-float p3, p4

    mul-float/2addr v0, p3

    const p4, 0x3d851eb8    # 0.065f

    mul-float/2addr p3, p4

    const p4, 0x3f4ccccd    # 0.8f

    mul-float/2addr p4, p2

    .line 454
    invoke-static {p4, v0, p3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p3

    const p4, 0x3e4ccccd    # 0.2f

    mul-float/2addr p4, p2

    add-float/2addr p3, p4

    .line 456
    new-instance p4, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeSize;

    float-to-double v0, p2

    .line 457
    invoke-static {v0, v1}, Ljava/lang/Math;->rint(D)D

    move-result-wide v0

    double-to-float p2, v0

    float-to-int p2, p2

    invoke-static {p2, p1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p2

    float-to-double v0, p3

    .line 458
    invoke-static {v0, v1}, Ljava/lang/Math;->rint(D)D

    move-result-wide v0

    double-to-float p3, v0

    float-to-int p3, p3

    invoke-static {p3, p1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p1

    .line 456
    invoke-direct {p4, p2, p1, p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion$BadgeSize;-><init>(IILjava/lang/String;)V

    return-object p4

    :cond_4
    :goto_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public final deriveTilePitchSourcePx$MajsoulHookProbe_arm64Release(Ljava/util/List;)Lkotlin/Pair;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;",
            ">;)",
            "Lkotlin/Pair<",
            "Ljava/lang/Float;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const-string v0, "views"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 402
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return-object v2

    .line 403
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v3, 0x1

    sub-int/2addr v1, v3

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 404
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    :goto_0
    const/4 v4, 0x0

    if-ge v3, v1, :cond_2

    .line 405
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;

    invoke-virtual {v5}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->getNormX()D

    move-result-wide v5

    add-int/lit8 v7, v3, -0x1

    invoke-interface {p1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;

    invoke-virtual {v7}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->getNormX()D

    move-result-wide v7

    sub-double/2addr v5, v7

    double-to-float v5, v5

    cmpl-float v4, v5, v4

    if-lez v4, :cond_1

    .line 406
    invoke-static {v5}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-static {v5}, Ljava/lang/Float;->isNaN(F)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 408
    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    return-object v2

    .line 409
    :cond_3
    move-object p1, v0

    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;->medianOf$MajsoulHookProbe_arm64Release(Ljava/util/List;)Ljava/lang/Float;

    move-result-object v1

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    float-to-double v5, v1

    const-wide v7, 0x3fc3333333333333L    # 0.15

    mul-double/2addr v5, v7

    .line 411
    check-cast v0, Ljava/lang/Iterable;

    .line 1654
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 1655
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->floatValue()F

    move-result v8

    sub-float/2addr v8, v1

    .line 411
    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    float-to-double v8, v8

    cmpg-double v8, v8, v5

    if-gtz v8, :cond_4

    .line 1655
    invoke-interface {v3, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1656
    :cond_5
    check-cast v3, Ljava/util/List;

    .line 412
    move-object v0, v3

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_2

    :cond_6
    move-object p1, v0

    :goto_2
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$Companion;->medianOf$MajsoulHookProbe_arm64Release(Ljava/util/List;)Ljava/lang/Float;

    move-result-object p0

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    cmpl-float p1, p0, v4

    if-lez p1, :cond_7

    .line 414
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p0, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    :cond_7
    return-object v2
.end method

.method public final estimateCardHeightPx$MajsoulHookProbe_arm64Release(Ljava/util/List;Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)Ljava/lang/Integer;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;",
            ">;",
            "Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;",
            ")",
            "Ljava/lang/Integer;"
        }
    .end annotation

    const-string p0, "views"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "mapping"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 341
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;

    invoke-virtual {p0, p2}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper;->isUsable(Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;)Z

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_a

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_0

    goto/16 :goto_7

    .line 342
    :cond_0
    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getViewportH()I

    move-result p0

    int-to-double v1, p0

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getSourceH()I

    move-result p0

    int-to-double v3, p0

    div-double/2addr v1, v3

    const/4 p0, 0x0

    .line 343
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->getNormY()D

    move-result-wide v3

    .line 344
    move-object p0, p1

    check-cast p0, Ljava/lang/Iterable;

    const/4 v5, 0x1

    invoke-static {p0, v5}, Lkotlin/collections/CollectionsKt;->drop(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .line 1634
    new-instance v6, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v5, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v6, Ljava/util/Collection;

    .line 1635
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 1636
    check-cast v7, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;

    .line 344
    invoke-virtual {v7}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->getNormY()D

    move-result-wide v7

    sub-double v7, v3, v7

    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    .line 1636
    invoke-interface {v6, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1637
    :cond_1
    check-cast v6, Ljava/util/List;

    .line 1634
    check-cast v6, Ljava/lang/Iterable;

    .line 1638
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 1639
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-wide/16 v6, 0x0

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v8, v5

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v8

    cmpl-double v6, v8, v6

    if-lez v6, :cond_2

    invoke-interface {v3, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1640
    :cond_3
    check-cast v3, Ljava/util/List;

    .line 346
    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    check-cast v3, Ljava/lang/Iterable;

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->averageOfDouble(Ljava/lang/Iterable;)D

    move-result-wide p0

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getSourceH()I

    move-result v0

    int-to-double v3, v0

    mul-double/2addr p0, v3

    :goto_2
    move-wide v3, p0

    goto/16 :goto_6

    .line 347
    :cond_4
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 v3, 0x2

    if-lt p1, v3, :cond_a

    .line 1641
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 1642
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_5

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p0

    goto :goto_4

    .line 1643
    :cond_5
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    check-cast p1, Ljava/util/List;

    .line 1644
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1645
    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 1646
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 1647
    move-object v8, v5

    check-cast v8, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;

    check-cast v4, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;

    .line 348
    invoke-virtual {v8}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->getNormX()D

    move-result-wide v8

    invoke-virtual {v4}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;->getNormX()D

    move-result-wide v10

    sub-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->abs(D)D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    .line 1647
    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v4, v5

    goto :goto_3

    :cond_6
    move-object p0, p1

    .line 1650
    :goto_4
    check-cast p0, Ljava/lang/Iterable;

    .line 1651
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    check-cast p1, Ljava/util/Collection;

    .line 1652
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_7
    :goto_5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v8

    cmpl-double v5, v8, v6

    if-lez v5, :cond_7

    invoke-interface {p1, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 1653
    :cond_8
    check-cast p1, Ljava/util/List;

    .line 1651
    check-cast p1, Ljava/lang/Iterable;

    .line 350
    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->sorted(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    .line 351
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_9

    return-object v0

    .line 352
    :cond_9
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    div-int/2addr p1, v3

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getSourceW()I

    move-result v0

    int-to-double v3, v0

    mul-double/2addr p0, v3

    const v0, 0x3fae147b    # 1.36f

    float-to-double v3, v0

    div-double/2addr p0, v3

    goto/16 :goto_2

    .line 357
    :goto_6
    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getSourceH()I

    move-result p0

    int-to-double p0, p0

    const-wide v5, 0x3fa70a3d80000000L    # 0.04500000178813934

    mul-double/2addr v5, p0

    .line 358
    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/HandCoordinateMapper$Mapping;->getSourceH()I

    move-result p0

    int-to-double p0, p0

    const-wide v7, 0x3fc47ae140000000L    # 0.1599999964237213

    mul-double/2addr v7, p0

    .line 359
    invoke-static/range {v3 .. v8}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide p0

    mul-double/2addr p0, v1

    .line 360
    invoke-static {p0, p1}, Ljava/lang/Math;->rint(D)D

    move-result-wide p0

    double-to-int p0, p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_a
    :goto_7
    return-object v0
.end method

.method public final filterCoords$MajsoulHookProbe_arm64Release(Lorg/json/JSONArray;)Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$FilteredCoords;
    .locals 19

    move-object/from16 v0, p1

    const-string v1, "coords"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 207
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 209
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 210
    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    :goto_0
    if-ge v5, v3, :cond_5

    .line 211
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_0

    goto/16 :goto_1

    .line 212
    :cond_0
    const-string v8, "tile"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 213
    const-string v8, "nx"

    const-wide/high16 v11, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v7, v8, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v13

    .line 214
    const-string v8, "ny"

    invoke-virtual {v7, v8, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v15

    .line 215
    const-string v8, "last"

    invoke-virtual {v7, v8, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    .line 216
    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v8, v10

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_1

    invoke-static {v13, v14}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v9

    if-nez v9, :cond_1

    invoke-static {v13, v14}, Ljava/lang/Double;->isNaN(D)Z

    move-result v9

    if-nez v9, :cond_1

    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v9

    if-nez v9, :cond_1

    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->isNaN(D)Z

    move-result v9

    if-nez v9, :cond_1

    const-wide v11, -0x408b851eb851eb85L    # -0.005

    cmpl-double v9, v13, v11

    if-lez v9, :cond_1

    const-wide v17, 0x3ff0147ae147ae14L    # 1.005

    cmpg-double v9, v13, v17

    if-gez v9, :cond_1

    cmpl-double v9, v15, v11

    if-lez v9, :cond_1

    cmpg-double v9, v15, v17

    if-gez v9, :cond_1

    .line 218
    new-instance v8, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;

    move-object v9, v8

    move-wide v11, v13

    move-wide v13, v15

    move v15, v7

    invoke-direct/range {v9 .. v15}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$HookedTile;-><init>(Ljava/lang/String;DDZ)V

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    :cond_1
    add-int/lit8 v6, v6, 0x1

    .line 221
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    const/16 v9, 0x60

    if-ge v7, v9, :cond_4

    invoke-static {v13, v14}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v7

    if-nez v7, :cond_4

    invoke-static {v13, v14}, Ljava/lang/Double;->isNaN(D)Z

    move-result v7

    if-nez v7, :cond_4

    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v7

    if-nez v7, :cond_4

    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->isNaN(D)Z

    move-result v7

    if-nez v7, :cond_4

    .line 222
    move-object v7, v2

    check-cast v7, Ljava/lang/CharSequence;

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-lez v7, :cond_2

    const/16 v7, 0x20

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 223
    :cond_2
    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_3

    const-string v8, "?"

    :cond_3
    check-cast v8, Ljava/lang/String;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/16 v8, 0x40

    .line 224
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    sget-object v8, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    const/4 v10, 0x1

    invoke-static {v9, v10}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v9

    const-string v11, "%.3f"

    invoke-static {v8, v11, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "format(...)"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/16 v8, 0x2c

    .line 225
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    sget-object v8, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v12

    filled-new-array {v12}, [Ljava/lang/Object;

    move-result-object v12

    invoke-static {v12, v10}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v10

    invoke-static {v8, v11, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 229
    :cond_5
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$FilteredCoords;

    check-cast v1, Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "toString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v1, v6, v2}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$FilteredCoords;-><init>(Ljava/util/List;ILjava/lang/String;)V

    return-object v0
.end method

.method public final medianOf$MajsoulHookProbe_arm64Release(Ljava/util/List;)Ljava/lang/Float;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;)",
            "Ljava/lang/Float;"
        }
    .end annotation

    const-string p0, "values"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 382
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 383
    :cond_0
    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->sorted(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    .line 384
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    .line 385
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    rem-int/lit8 v0, v0, 0x2

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    goto :goto_0

    :cond_1
    add-int/lit8 v0, p1, -0x1

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    add-float/2addr v0, p0

    const/high16 p0, 0x40000000    # 2.0f

    div-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public final resolveButtonHints$MajsoulHookProbe_arm64Release(Lorg/json/JSONArray;Ljava/util/Set;)Ljava/util/List;
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const-string v2, "rows"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "visibleKeys"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 265
    new-instance v2, Ljava/util/ArrayList;

    const/4 v3, 0x4

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 266
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 267
    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v5, :cond_9

    .line 268
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v7, v3, :cond_9

    .line 269
    invoke-virtual {v0, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_0

    goto/16 :goto_5

    .line 270
    :cond_0
    const-string v8, "kind"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 271
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->access$getBUTTON_KINDS$cp()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8

    invoke-virtual {v4, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1

    goto/16 :goto_5

    .line 272
    :cond_1
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->access$getKIND_TO_BUTTON_KEY$cp()Ljava/util/Map;

    move-result-object v9

    invoke-interface {v9, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    if-nez v9, :cond_2

    goto/16 :goto_5

    .line 275
    :cond_2
    invoke-interface {v1, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8

    .line 276
    const-string v10, "weight"

    const-wide/high16 v11, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v7, v10, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v13

    const/4 v14, 0x0

    if-nez v13, :cond_3

    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    move-result v11

    if-nez v11, :cond_3

    goto :goto_1

    :cond_3
    move-object v10, v14

    :goto_1
    if-eqz v10, :cond_4

    invoke-virtual {v10}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v10

    move-object/from16 v17, v4

    :goto_2
    move-wide/from16 v18, v10

    goto :goto_3

    .line 277
    :cond_4
    const-string v10, "policyProbability"

    const-wide/16 v11, 0x0

    invoke-virtual {v7, v10, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v15

    const/16 v7, 0x64

    move-object/from16 v17, v4

    int-to-double v3, v7

    mul-double/2addr v15, v3

    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v4

    if-nez v4, :cond_5

    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    if-nez v4, :cond_5

    move-object v14, v3

    :cond_5
    if-eqz v14, :cond_6

    .line 276
    invoke-virtual {v14}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v10

    goto :goto_2

    :cond_6
    move-wide/from16 v18, v11

    .line 279
    :goto_3
    new-instance v3, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;

    .line 280
    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-wide/16 v20, 0x0

    const-wide/high16 v22, 0x4059000000000000L    # 100.0

    .line 282
    invoke-static/range {v18 .. v23}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide v10

    .line 283
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->access$getKIND_DISPLAY_NAME$cp()Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-nez v4, :cond_7

    move-object v12, v8

    goto :goto_4

    :cond_7
    move-object v12, v4

    :goto_4
    move-object v7, v3

    move v13, v6

    .line 279
    invoke-direct/range {v7 .. v13}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$ButtonHint;-><init>(Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;I)V

    .line 278
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_8
    :goto_5
    move-object/from16 v17, v4

    :goto_6
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v4, v17

    const/4 v3, 0x4

    goto/16 :goto_0

    .line 288
    :cond_9
    check-cast v2, Ljava/util/List;

    return-object v2
.end method

.method public final tileTopOffsetPx$MajsoulHookProbe_arm64Release(I)I
    .locals 0

    int-to-float p0, p1

    const p1, 0x3d8e2196    # 0.0694f

    mul-float/2addr p0, p1

    .line 507
    invoke-static {p0}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result p0

    return p0
.end method
