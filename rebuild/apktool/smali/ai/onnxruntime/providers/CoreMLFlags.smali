.class public final enum Lai/onnxruntime/providers/CoreMLFlags;
.super Ljava/lang/Enum;
.source "CoreMLFlags.java"

# interfaces
.implements Lai/onnxruntime/OrtFlags;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lai/onnxruntime/providers/CoreMLFlags;",
        ">;",
        "Lai/onnxruntime/OrtFlags;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lai/onnxruntime/providers/CoreMLFlags;

.field public static final enum CPU_AND_GPU:Lai/onnxruntime/providers/CoreMLFlags;

.field public static final enum CPU_ONLY:Lai/onnxruntime/providers/CoreMLFlags;

.field public static final enum CREATE_MLPROGRAM:Lai/onnxruntime/providers/CoreMLFlags;

.field public static final enum ENABLE_ON_SUBGRAPH:Lai/onnxruntime/providers/CoreMLFlags;

.field public static final enum ONLY_ALLOW_STATIC_INPUT_SHAPES:Lai/onnxruntime/providers/CoreMLFlags;

.field public static final enum ONLY_ENABLE_DEVICE_WITH_ANE:Lai/onnxruntime/providers/CoreMLFlags;


# instance fields
.field public final value:I


# direct methods
.method private static synthetic $values()[Lai/onnxruntime/providers/CoreMLFlags;
    .locals 6

    .line 10
    sget-object v0, Lai/onnxruntime/providers/CoreMLFlags;->CPU_ONLY:Lai/onnxruntime/providers/CoreMLFlags;

    sget-object v1, Lai/onnxruntime/providers/CoreMLFlags;->ENABLE_ON_SUBGRAPH:Lai/onnxruntime/providers/CoreMLFlags;

    sget-object v2, Lai/onnxruntime/providers/CoreMLFlags;->ONLY_ENABLE_DEVICE_WITH_ANE:Lai/onnxruntime/providers/CoreMLFlags;

    sget-object v3, Lai/onnxruntime/providers/CoreMLFlags;->ONLY_ALLOW_STATIC_INPUT_SHAPES:Lai/onnxruntime/providers/CoreMLFlags;

    sget-object v4, Lai/onnxruntime/providers/CoreMLFlags;->CREATE_MLPROGRAM:Lai/onnxruntime/providers/CoreMLFlags;

    sget-object v5, Lai/onnxruntime/providers/CoreMLFlags;->CPU_AND_GPU:Lai/onnxruntime/providers/CoreMLFlags;

    filled-new-array/range {v0 .. v5}, [Lai/onnxruntime/providers/CoreMLFlags;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 15
    new-instance v0, Lai/onnxruntime/providers/CoreMLFlags;

    const-string v1, "CPU_ONLY"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lai/onnxruntime/providers/CoreMLFlags;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/providers/CoreMLFlags;->CPU_ONLY:Lai/onnxruntime/providers/CoreMLFlags;

    .line 17
    new-instance v0, Lai/onnxruntime/providers/CoreMLFlags;

    const-string v1, "ENABLE_ON_SUBGRAPH"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v3, v2}, Lai/onnxruntime/providers/CoreMLFlags;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/providers/CoreMLFlags;->ENABLE_ON_SUBGRAPH:Lai/onnxruntime/providers/CoreMLFlags;

    .line 19
    new-instance v0, Lai/onnxruntime/providers/CoreMLFlags;

    const-string v1, "ONLY_ENABLE_DEVICE_WITH_ANE"

    const/4 v3, 0x4

    invoke-direct {v0, v1, v2, v3}, Lai/onnxruntime/providers/CoreMLFlags;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/providers/CoreMLFlags;->ONLY_ENABLE_DEVICE_WITH_ANE:Lai/onnxruntime/providers/CoreMLFlags;

    .line 25
    new-instance v0, Lai/onnxruntime/providers/CoreMLFlags;

    const/4 v1, 0x3

    const/16 v2, 0x8

    const-string v4, "ONLY_ALLOW_STATIC_INPUT_SHAPES"

    invoke-direct {v0, v4, v1, v2}, Lai/onnxruntime/providers/CoreMLFlags;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/providers/CoreMLFlags;->ONLY_ALLOW_STATIC_INPUT_SHAPES:Lai/onnxruntime/providers/CoreMLFlags;

    .line 30
    new-instance v0, Lai/onnxruntime/providers/CoreMLFlags;

    const-string v1, "CREATE_MLPROGRAM"

    const/16 v2, 0x10

    invoke-direct {v0, v1, v3, v2}, Lai/onnxruntime/providers/CoreMLFlags;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/providers/CoreMLFlags;->CREATE_MLPROGRAM:Lai/onnxruntime/providers/CoreMLFlags;

    .line 32
    new-instance v0, Lai/onnxruntime/providers/CoreMLFlags;

    const/4 v1, 0x5

    const/16 v2, 0x20

    const-string v3, "CPU_AND_GPU"

    invoke-direct {v0, v3, v1, v2}, Lai/onnxruntime/providers/CoreMLFlags;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/providers/CoreMLFlags;->CPU_AND_GPU:Lai/onnxruntime/providers/CoreMLFlags;

    .line 10
    invoke-static {}, Lai/onnxruntime/providers/CoreMLFlags;->$values()[Lai/onnxruntime/providers/CoreMLFlags;

    move-result-object v0

    sput-object v0, Lai/onnxruntime/providers/CoreMLFlags;->$VALUES:[Lai/onnxruntime/providers/CoreMLFlags;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 37
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 38
    iput p3, p0, Lai/onnxruntime/providers/CoreMLFlags;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lai/onnxruntime/providers/CoreMLFlags;
    .locals 1

    .line 10
    const-class v0, Lai/onnxruntime/providers/CoreMLFlags;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lai/onnxruntime/providers/CoreMLFlags;

    return-object p0
.end method

.method public static values()[Lai/onnxruntime/providers/CoreMLFlags;
    .locals 1

    .line 10
    sget-object v0, Lai/onnxruntime/providers/CoreMLFlags;->$VALUES:[Lai/onnxruntime/providers/CoreMLFlags;

    invoke-virtual {v0}, [Lai/onnxruntime/providers/CoreMLFlags;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lai/onnxruntime/providers/CoreMLFlags;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 0

    .line 43
    iget p0, p0, Lai/onnxruntime/providers/CoreMLFlags;->value:I

    return p0
.end method
