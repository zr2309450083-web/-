.class public final Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;
.super Ljava/lang/Object;
.source "GeometryTrace.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGeometryTrace.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GeometryTrace.kt\ncom/yefeng/majmax/hookprobe/manager/GeometryTrace\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,81:1\n1#2:82\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\"\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0005\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0010\u001a\u00020\u00112\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000fJ\u0006\u0010\u0012\u001a\u00020\u0011J\u0016\u0010\u0013\u001a\u00020\u00112\u0006\u0010\u0014\u001a\u00020\t2\u0006\u0010\u0015\u001a\u00020\tR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R*\u0010\n\u001a\u001e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\u00050\u000bj\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\u0005`\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;",
        "",
        "<init>",
        "()V",
        "MAX_TOTAL",
        "",
        "MAX_PER_CODE",
        "structuredKeys",
        "",
        "",
        "counts",
        "Ljava/util/HashMap;",
        "Lkotlin/collections/HashMap;",
        "total",
        "context",
        "Landroid/content/Context;",
        "bind",
        "",
        "reset",
        "note",
        "code",
        "detail",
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

.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

.field private static final MAX_PER_CODE:I = 0x10

.field private static final MAX_TOTAL:I = 0x60

.field private static context:Landroid/content/Context;

.field private static final counts:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final structuredKeys:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static total:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    const/16 v0, 0x2c

    .line 27
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "kept"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "rejected"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "ambiguous"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "missing"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "placed"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "hand"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "views"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "hints"

    aput-object v2, v0, v1

    .line 28
    const-string v1, "screenW"

    const/16 v2, 0x8

    aput-object v1, v0, v2

    const/16 v1, 0x9

    const-string v3, "screenH"

    aput-object v3, v0, v1

    const/16 v1, 0xa

    const-string v3, "overlayW"

    aput-object v3, v0, v1

    const/16 v1, 0xb

    const-string v3, "overlayH"

    aput-object v3, v0, v1

    const/16 v1, 0xc

    const-string v3, "open"

    aput-object v3, v0, v1

    const/16 v1, 0xd

    const-string v3, "baida"

    aput-object v3, v0, v1

    const/16 v1, 0xe

    const-string v3, "invalid"

    aput-object v3, v0, v1

    const/16 v1, 0xf

    const-string v3, "ortho"

    aput-object v3, v0, v1

    const/16 v1, 0x10

    .line 29
    const-string v3, "behind"

    aput-object v3, v0, v1

    const/16 v1, 0x11

    const-string v3, "minNx"

    aput-object v3, v0, v1

    const/16 v1, 0x12

    const-string v3, "maxNx"

    aput-object v3, v0, v1

    const/16 v1, 0x13

    const-string v3, "minNy"

    aput-object v3, v0, v1

    const/16 v1, 0x14

    const-string v3, "maxNy"

    aput-object v3, v0, v1

    const/16 v1, 0x15

    const-string v3, "sample"

    aput-object v3, v0, v1

    const/16 v1, 0x16

    .line 30
    const-string v3, "tiles"

    aput-object v3, v0, v1

    const/16 v1, 0x17

    const-string v3, "order"

    aput-object v3, v0, v1

    const/16 v1, 0x18

    const-string v3, "reds"

    aput-object v3, v0, v1

    const/16 v1, 0x19

    const-string v3, "views_n"

    aput-object v3, v0, v1

    const/16 v1, 0x1a

    const-string v3, "cam"

    aput-object v3, v0, v1

    const/16 v1, 0x1b

    const-string v3, "cams"

    aput-object v3, v0, v1

    const/16 v1, 0x1c

    const-string v3, "pairs"

    aput-object v3, v0, v1

    const/16 v1, 0x1d

    const-string v3, "frame"

    aput-object v3, v0, v1

    const/16 v1, 0x1e

    const-string v3, "targets"

    aput-object v3, v0, v1

    const/16 v1, 0x1f

    .line 31
    const-string v3, "sourceW"

    aput-object v3, v0, v1

    const/16 v1, 0x20

    const-string v3, "sourceH"

    aput-object v3, v0, v1

    const/16 v1, 0x21

    const-string v3, "frameOrigin"

    aput-object v3, v0, v1

    const/16 v1, 0x22

    const-string v3, "viewport"

    aput-object v3, v0, v1

    const/16 v1, 0x23

    const-string v3, "assetVersion"

    aput-object v3, v0, v1

    const/16 v1, 0x24

    .line 34
    const-string v3, "anchor"

    aput-object v3, v0, v1

    const/16 v1, 0x25

    const-string v3, "cardH"

    aput-object v3, v0, v1

    const/16 v1, 0x26

    const-string v3, "off"

    aput-object v3, v0, v1

    const/16 v1, 0x27

    const-string v3, "badgeH"

    aput-object v3, v0, v1

    const/16 v1, 0x28

    const-string v3, "gap"

    aput-object v3, v0, v1

    const/16 v1, 0x29

    const-string v3, "top"

    aput-object v3, v0, v1

    const/16 v1, 0x2a

    const-string v3, "skipped"

    aput-object v3, v0, v1

    const/16 v1, 0x2b

    const-string v3, "frameH"

    aput-object v3, v0, v1

    .line 26
    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->structuredKeys:Ljava/util/Set;

    .line 37
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->counts:Ljava/util/HashMap;

    sput v2, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final bind(Landroid/content/Context;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 42
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    sput-object p0, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->context:Landroid/content/Context;

    return-void
.end method

.method public final note(Ljava/lang/String;Ljava/lang/String;)V
    .locals 17

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const-string v2, "code"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "detail"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 56
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->context:Landroid/content/Context;

    if-nez v2, :cond_0

    return-void

    .line 57
    :cond_0
    sget v3, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->total:I

    const/16 v4, 0x60

    if-lt v3, v4, :cond_1

    return-void

    .line 58
    :cond_1
    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->counts:Ljava/util/HashMap;

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    const/4 v5, 0x0

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    goto :goto_0

    :cond_2
    move v4, v5

    :goto_0
    const/16 v6, 0x10

    if-lt v4, v6, :cond_3

    return-void

    .line 60
    :cond_3
    check-cast v3, Ljava/util/Map;

    const/4 v6, 0x1

    add-int/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v3, v0, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    sget v3, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->total:I

    add-int/2addr v3, v6

    sput v3, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->total:I

    .line 63
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    .line 64
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 65
    move-object v8, v1

    check-cast v8, Ljava/lang/CharSequence;

    new-array v9, v6, [C

    const/16 v1, 0x3b

    aput-char v1, v9, v5

    const/4 v12, 0x6

    const/4 v13, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 66
    move-object v8, v6

    check-cast v8, Ljava/lang/CharSequence;

    invoke-interface {v8}, Ljava/lang/CharSequence;->length()I

    move-result v9

    if-nez v9, :cond_4

    goto :goto_1

    :cond_4
    const/4 v12, 0x6

    const/4 v13, 0x0

    const/16 v9, 0x3d

    const/4 v10, 0x0

    const/4 v11, 0x0

    .line 67
    invoke-static/range {v8 .. v13}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v8

    if-lez v8, :cond_6

    .line 68
    sget-object v9, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->structuredKeys:Ljava/util/Set;

    invoke-virtual {v6, v5, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    const-string v11, "substring(...)"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v9, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6

    .line 69
    invoke-virtual {v6, v5, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    add-int/lit8 v8, v8, 0x1

    .line 70
    invoke-virtual {v6, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 71
    invoke-static {v6}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v8

    if-nez v8, :cond_5

    goto :goto_2

    :cond_5
    move-object v6, v8

    :goto_2
    invoke-virtual {v7, v9, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 73
    :cond_6
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    goto :goto_1

    .line 76
    :cond_7
    move-object v1, v3

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    move-object v8, v3

    check-cast v8, Ljava/lang/Iterable;

    const-string v1, " "

    move-object v9, v1

    check-cast v9, Ljava/lang/CharSequence;

    const/16 v15, 0x3e

    const/16 v16, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v8 .. v16}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x78

    invoke-static {v1, v3}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    const-string v3, "reason"

    invoke-virtual {v7, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 77
    :cond_8
    const-string v1, "count"

    invoke-virtual {v7, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 78
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v1, p0

    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    const-string v3, "INFO"

    const-string v4, "assistant.hint"

    move-object/from16 v5, p1

    move-object v6, v7

    invoke-virtual/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_3
    return-void
.end method

.method public final reset()V
    .locals 0

    .line 46
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->counts:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->clear()V

    const/4 p0, 0x0

    .line 47
    sput p0, Lcom/yefeng/majmax/hookprobe/manager/GeometryTrace;->total:I

    return-void
.end method
