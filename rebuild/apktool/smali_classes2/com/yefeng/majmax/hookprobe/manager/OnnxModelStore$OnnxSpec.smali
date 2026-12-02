.class public final Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;
.super Ljava/lang/Object;
.source "OnnxModelStore.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "OnnxSpec"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0008\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0002\u0008\u001b\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0081\u0008\u0018\u00002\u00020\u0001Bi\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\u0008\u001a\u00020\u0003\u0012\u0006\u0010\t\u001a\u00020\u0003\u0012\u0006\u0010\n\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u0005\u0012\u0014\u0008\u0002\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000f0\u000e\u00a2\u0006\u0004\u0008\u0010\u0010\u0011J\t\u0010\u001f\u001a\u00020\u0003H\u00c6\u0003J\t\u0010 \u001a\u00020\u0005H\u00c6\u0003J\t\u0010!\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\"\u001a\u00020\u0003H\u00c6\u0003J\t\u0010#\u001a\u00020\u0003H\u00c6\u0003J\t\u0010$\u001a\u00020\u0003H\u00c6\u0003J\t\u0010%\u001a\u00020\u0003H\u00c6\u0003J\t\u0010&\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\'\u001a\u00020\u0005H\u00c6\u0003J\u0015\u0010(\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000f0\u000eH\u00c6\u0003Jy\u0010)\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00032\u0008\u0008\u0002\u0010\t\u001a\u00020\u00032\u0008\u0008\u0002\u0010\n\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u00052\u0014\u0008\u0002\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000f0\u000eH\u00c6\u0001J\u0013\u0010*\u001a\u00020+2\u0008\u0010,\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010-\u001a\u00020\u0003H\u00d6\u0001J\t\u0010.\u001a\u00020\u0005H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0013R\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0013R\u0011\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0013R\u0011\u0010\t\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0013R\u0011\u0010\n\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u0013R\u0011\u0010\u000b\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u0015R\u0011\u0010\u000c\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u0015R\u001d\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000f0\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u001e\u00a8\u0006/"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;",
        "",
        "players",
        "",
        "description",
        "",
        "contractKind",
        "obsVersion",
        "obsChannels",
        "tileDim",
        "actionDim",
        "obsInputName",
        "actionOutputName",
        "auxInputs",
        "",
        "Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$AuxInput;",
        "<init>",
        "(ILjava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;Ljava/util/Map;)V",
        "getPlayers",
        "()I",
        "getDescription",
        "()Ljava/lang/String;",
        "getContractKind",
        "getObsVersion",
        "getObsChannels",
        "getTileDim",
        "getActionDim",
        "getObsInputName",
        "getActionOutputName",
        "getAuxInputs",
        "()Ljava/util/Map;",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "component10",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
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
.field public static final $stable:I = 0x8


# instance fields
.field private final actionDim:I

.field private final actionOutputName:Ljava/lang/String;

.field private final auxInputs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$AuxInput;",
            ">;"
        }
    .end annotation
.end field

.field private final contractKind:I

.field private final description:Ljava/lang/String;

.field private final obsChannels:I

.field private final obsInputName:Ljava/lang/String;

.field private final obsVersion:I

.field private final players:I

.field private final tileDim:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "IIIII",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$AuxInput;",
            ">;)V"
        }
    .end annotation

    const-string v0, "description"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "obsInputName"

    invoke-static {p8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "actionOutputName"

    invoke-static {p9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "auxInputs"

    invoke-static {p10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput p1, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->players:I

    .line 41
    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->description:Ljava/lang/String;

    .line 42
    iput p3, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->contractKind:I

    .line 43
    iput p4, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->obsVersion:I

    .line 44
    iput p5, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->obsChannels:I

    .line 45
    iput p6, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->tileDim:I

    .line 46
    iput p7, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->actionDim:I

    .line 48
    iput-object p8, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->obsInputName:Ljava/lang/String;

    .line 49
    iput-object p9, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->actionOutputName:Ljava/lang/String;

    .line 53
    iput-object p10, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->auxInputs:Ljava/util/Map;

    return-void
.end method

.method public synthetic constructor <init>(ILjava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;Ljava/util/Map;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 13

    move/from16 v0, p11

    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_0

    .line 48
    const-string v1, "obs"

    move-object v10, v1

    goto :goto_0

    :cond_0
    move-object/from16 v10, p8

    :goto_0
    and-int/lit16 v1, v0, 0x100

    if-eqz v1, :cond_1

    .line 49
    const-string v1, "logits"

    move-object v11, v1

    goto :goto_1

    :cond_1
    move-object/from16 v11, p9

    :goto_1
    and-int/lit16 v0, v0, 0x200

    if-eqz v0, :cond_2

    .line 53
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    move-object v12, v0

    goto :goto_2

    :cond_2
    move-object/from16 v12, p10

    :goto_2
    move-object v2, p0

    move v3, p1

    move-object v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    .line 39
    invoke-direct/range {v2 .. v12}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;-><init>(ILjava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;ILjava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;Ljava/util/Map;ILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;
    .locals 11

    move-object v0, p0

    move/from16 v1, p11

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget v2, v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->players:I

    goto :goto_0

    :cond_0
    move v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget-object v3, v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->description:Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget v4, v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->contractKind:I

    goto :goto_2

    :cond_2
    move v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget v5, v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->obsVersion:I

    goto :goto_3

    :cond_3
    move v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget v6, v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->obsChannels:I

    goto :goto_4

    :cond_4
    move/from16 v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget v7, v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->tileDim:I

    goto :goto_5

    :cond_5
    move/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget v8, v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->actionDim:I

    goto :goto_6

    :cond_6
    move/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_7

    iget-object v9, v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->obsInputName:Ljava/lang/String;

    goto :goto_7

    :cond_7
    move-object/from16 v9, p8

    :goto_7
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_8

    iget-object v10, v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->actionOutputName:Ljava/lang/String;

    goto :goto_8

    :cond_8
    move-object/from16 v10, p9

    :goto_8
    and-int/lit16 v1, v1, 0x200

    if-eqz v1, :cond_9

    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->auxInputs:Ljava/util/Map;

    goto :goto_9

    :cond_9
    move-object/from16 v1, p10

    :goto_9
    move p1, v2

    move-object p2, v3

    move p3, v4

    move p4, v5

    move/from16 p5, v6

    move/from16 p6, v7

    move/from16 p7, v8

    move-object/from16 p8, v9

    move-object/from16 p9, v10

    move-object/from16 p10, v1

    invoke-virtual/range {p0 .. p10}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->copy(ILjava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->players:I

    return p0
.end method

.method public final component10()Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$AuxInput;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->auxInputs:Ljava/util/Map;

    return-object p0
.end method

.method public final component2()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->description:Ljava/lang/String;

    return-object p0
.end method

.method public final component3()I
    .locals 0

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->contractKind:I

    return p0
.end method

.method public final component4()I
    .locals 0

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->obsVersion:I

    return p0
.end method

.method public final component5()I
    .locals 0

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->obsChannels:I

    return p0
.end method

.method public final component6()I
    .locals 0

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->tileDim:I

    return p0
.end method

.method public final component7()I
    .locals 0

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->actionDim:I

    return p0
.end method

.method public final component8()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->obsInputName:Ljava/lang/String;

    return-object p0
.end method

.method public final component9()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->actionOutputName:Ljava/lang/String;

    return-object p0
.end method

.method public final copy(ILjava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "IIIII",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$AuxInput;",
            ">;)",
            "Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;"
        }
    .end annotation

    const-string v0, "description"

    move-object v3, p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "obsInputName"

    move-object/from16 v9, p8

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "actionOutputName"

    move-object/from16 v10, p9

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "auxInputs"

    move-object/from16 v11, p10

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;

    move-object v1, v0

    move v2, p1

    move v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    invoke-direct/range {v1 .. v11}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;-><init>(ILjava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->players:I

    iget v3, p1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->players:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->description:Ljava/lang/String;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->description:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->contractKind:I

    iget v3, p1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->contractKind:I

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->obsVersion:I

    iget v3, p1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->obsVersion:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->obsChannels:I

    iget v3, p1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->obsChannels:I

    if-eq v1, v3, :cond_6

    return v2

    :cond_6
    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->tileDim:I

    iget v3, p1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->tileDim:I

    if-eq v1, v3, :cond_7

    return v2

    :cond_7
    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->actionDim:I

    iget v3, p1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->actionDim:I

    if-eq v1, v3, :cond_8

    return v2

    :cond_8
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->obsInputName:Ljava/lang/String;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->obsInputName:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    return v2

    :cond_9
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->actionOutputName:Ljava/lang/String;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->actionOutputName:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    return v2

    :cond_a
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->auxInputs:Ljava/util/Map;

    iget-object p1, p1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->auxInputs:Ljava/util/Map;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b

    return v2

    :cond_b
    return v0
.end method

.method public final getActionDim()I
    .locals 0

    .line 46
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->actionDim:I

    return p0
.end method

.method public final getActionOutputName()Ljava/lang/String;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->actionOutputName:Ljava/lang/String;

    return-object p0
.end method

.method public final getAuxInputs()Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$AuxInput;",
            ">;"
        }
    .end annotation

    .line 53
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->auxInputs:Ljava/util/Map;

    return-object p0
.end method

.method public final getContractKind()I
    .locals 0

    .line 42
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->contractKind:I

    return p0
.end method

.method public final getDescription()Ljava/lang/String;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->description:Ljava/lang/String;

    return-object p0
.end method

.method public final getObsChannels()I
    .locals 0

    .line 44
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->obsChannels:I

    return p0
.end method

.method public final getObsInputName()Ljava/lang/String;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->obsInputName:Ljava/lang/String;

    return-object p0
.end method

.method public final getObsVersion()I
    .locals 0

    .line 43
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->obsVersion:I

    return p0
.end method

.method public final getPlayers()I
    .locals 0

    .line 40
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->players:I

    return p0
.end method

.method public final getTileDim()I
    .locals 0

    .line 45
    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->tileDim:I

    return p0
.end method

.method public hashCode()I
    .locals 2

    iget v0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->players:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->description:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->contractKind:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->obsVersion:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->obsChannels:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->tileDim:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->actionDim:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->obsInputName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->actionOutputName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->auxInputs:Ljava/util/Map;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 11

    iget v0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->players:I

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->description:Ljava/lang/String;

    iget v2, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->contractKind:I

    iget v3, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->obsVersion:I

    iget v4, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->obsChannels:I

    iget v5, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->tileDim:I

    iget v6, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->actionDim:I

    iget-object v7, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->obsInputName:Ljava/lang/String;

    iget-object v8, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->actionOutputName:Ljava/lang/String;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->auxInputs:Ljava/util/Map;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "OnnxSpec(players="

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v9, ", description="

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", contractKind="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", obsVersion="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", obsChannels="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", tileDim="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", actionDim="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", obsInputName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", actionOutputName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", auxInputs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
