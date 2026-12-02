.class public final enum Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;
.super Ljava/lang/Enum;
.source "OrtModelCompilationOptions.java"

# interfaces
.implements Lai/onnxruntime/OrtFlags;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lai/onnxruntime/OrtModelCompilationOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "OrtCompileApiFlags"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;",
        ">;",
        "Lai/onnxruntime/OrtFlags;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;

.field public static final enum ERROR_IF_NO_NODES_COMPILED:Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;

.field public static final enum ERROR_IF_OUTPUT_FILE_EXISTS:Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;

.field public static final enum NONE:Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;


# instance fields
.field public final value:I


# direct methods
.method private static synthetic $values()[Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;
    .locals 3

    .line 13
    sget-object v0, Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;->NONE:Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;

    sget-object v1, Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;->ERROR_IF_NO_NODES_COMPILED:Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;

    sget-object v2, Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;->ERROR_IF_OUTPUT_FILE_EXISTS:Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;

    filled-new-array {v0, v1, v2}, [Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 15
    new-instance v0, Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;->NONE:Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;

    .line 21
    new-instance v0, Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;

    const-string v1, "ERROR_IF_NO_NODES_COMPILED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;->ERROR_IF_NO_NODES_COMPILED:Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;

    .line 28
    new-instance v0, Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;

    const-string v1, "ERROR_IF_OUTPUT_FILE_EXISTS"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;->ERROR_IF_OUTPUT_FILE_EXISTS:Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;

    .line 13
    invoke-static {}, Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;->$values()[Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;

    move-result-object v0

    sput-object v0, Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;->$VALUES:[Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 34
    iput p3, p0, Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;
    .locals 1

    .line 13
    const-class v0, Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;

    return-object p0
.end method

.method public static values()[Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;
    .locals 1

    .line 13
    sget-object v0, Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;->$VALUES:[Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;

    invoke-virtual {v0}, [Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 0

    .line 39
    iget p0, p0, Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;->value:I

    return p0
.end method
