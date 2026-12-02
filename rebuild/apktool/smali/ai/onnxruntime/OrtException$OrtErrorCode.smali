.class public final enum Lai/onnxruntime/OrtException$OrtErrorCode;
.super Ljava/lang/Enum;
.source "OrtException.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lai/onnxruntime/OrtException;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "OrtErrorCode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lai/onnxruntime/OrtException$OrtErrorCode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lai/onnxruntime/OrtException$OrtErrorCode;

.field public static final enum ORT_DEVICE_RESET:Lai/onnxruntime/OrtException$OrtErrorCode;

.field public static final enum ORT_ENGINE_ERROR:Lai/onnxruntime/OrtException$OrtErrorCode;

.field public static final enum ORT_EP_FAIL:Lai/onnxruntime/OrtException$OrtErrorCode;

.field public static final enum ORT_FAIL:Lai/onnxruntime/OrtException$OrtErrorCode;

.field public static final enum ORT_INVALID_ARGUMENT:Lai/onnxruntime/OrtException$OrtErrorCode;

.field public static final enum ORT_INVALID_GRAPH:Lai/onnxruntime/OrtException$OrtErrorCode;

.field public static final enum ORT_INVALID_PROTOBUF:Lai/onnxruntime/OrtException$OrtErrorCode;

.field public static final enum ORT_JAVA_UNKNOWN:Lai/onnxruntime/OrtException$OrtErrorCode;

.field public static final enum ORT_MODEL_LOADED:Lai/onnxruntime/OrtException$OrtErrorCode;

.field public static final enum ORT_MODEL_LOAD_CANCELED:Lai/onnxruntime/OrtException$OrtErrorCode;

.field public static final enum ORT_MODEL_REQUIRES_COMPILATION:Lai/onnxruntime/OrtException$OrtErrorCode;

.field public static final enum ORT_NOT_FOUND:Lai/onnxruntime/OrtException$OrtErrorCode;

.field public static final enum ORT_NOT_IMPLEMENTED:Lai/onnxruntime/OrtException$OrtErrorCode;

.field public static final enum ORT_NO_MODEL:Lai/onnxruntime/OrtException$OrtErrorCode;

.field public static final enum ORT_NO_SUCHFILE:Lai/onnxruntime/OrtException$OrtErrorCode;

.field public static final enum ORT_OK:Lai/onnxruntime/OrtException$OrtErrorCode;

.field public static final enum ORT_RUNTIME_EXCEPTION:Lai/onnxruntime/OrtException$OrtErrorCode;

.field private static final values:[Lai/onnxruntime/OrtException$OrtErrorCode;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lai/onnxruntime/OrtException$OrtErrorCode;
    .locals 17

    .line 58
    sget-object v0, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_JAVA_UNKNOWN:Lai/onnxruntime/OrtException$OrtErrorCode;

    sget-object v1, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_OK:Lai/onnxruntime/OrtException$OrtErrorCode;

    sget-object v2, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_FAIL:Lai/onnxruntime/OrtException$OrtErrorCode;

    sget-object v3, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_INVALID_ARGUMENT:Lai/onnxruntime/OrtException$OrtErrorCode;

    sget-object v4, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_NO_SUCHFILE:Lai/onnxruntime/OrtException$OrtErrorCode;

    sget-object v5, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_NO_MODEL:Lai/onnxruntime/OrtException$OrtErrorCode;

    sget-object v6, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_ENGINE_ERROR:Lai/onnxruntime/OrtException$OrtErrorCode;

    sget-object v7, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_RUNTIME_EXCEPTION:Lai/onnxruntime/OrtException$OrtErrorCode;

    sget-object v8, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_INVALID_PROTOBUF:Lai/onnxruntime/OrtException$OrtErrorCode;

    sget-object v9, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_MODEL_LOADED:Lai/onnxruntime/OrtException$OrtErrorCode;

    sget-object v10, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_NOT_IMPLEMENTED:Lai/onnxruntime/OrtException$OrtErrorCode;

    sget-object v11, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_INVALID_GRAPH:Lai/onnxruntime/OrtException$OrtErrorCode;

    sget-object v12, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_EP_FAIL:Lai/onnxruntime/OrtException$OrtErrorCode;

    sget-object v13, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_MODEL_LOAD_CANCELED:Lai/onnxruntime/OrtException$OrtErrorCode;

    sget-object v14, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_MODEL_REQUIRES_COMPILATION:Lai/onnxruntime/OrtException$OrtErrorCode;

    sget-object v15, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_NOT_FOUND:Lai/onnxruntime/OrtException$OrtErrorCode;

    sget-object v16, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_DEVICE_RESET:Lai/onnxruntime/OrtException$OrtErrorCode;

    filled-new-array/range {v0 .. v16}, [Lai/onnxruntime/OrtException$OrtErrorCode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 6

    .line 60
    new-instance v0, Lai/onnxruntime/OrtException$OrtErrorCode;

    const/4 v1, -0x1

    const-string v2, "ORT_JAVA_UNKNOWN"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lai/onnxruntime/OrtException$OrtErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_JAVA_UNKNOWN:Lai/onnxruntime/OrtException$OrtErrorCode;

    .line 62
    new-instance v0, Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v1, "ORT_OK"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v3}, Lai/onnxruntime/OrtException$OrtErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_OK:Lai/onnxruntime/OrtException$OrtErrorCode;

    .line 64
    new-instance v0, Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v1, "ORT_FAIL"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4, v2}, Lai/onnxruntime/OrtException$OrtErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_FAIL:Lai/onnxruntime/OrtException$OrtErrorCode;

    .line 66
    new-instance v0, Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v1, "ORT_INVALID_ARGUMENT"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5, v4}, Lai/onnxruntime/OrtException$OrtErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_INVALID_ARGUMENT:Lai/onnxruntime/OrtException$OrtErrorCode;

    .line 68
    new-instance v0, Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v1, "ORT_NO_SUCHFILE"

    const/4 v4, 0x4

    invoke-direct {v0, v1, v4, v5}, Lai/onnxruntime/OrtException$OrtErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_NO_SUCHFILE:Lai/onnxruntime/OrtException$OrtErrorCode;

    .line 70
    new-instance v0, Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v1, "ORT_NO_MODEL"

    const/4 v5, 0x5

    invoke-direct {v0, v1, v5, v4}, Lai/onnxruntime/OrtException$OrtErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_NO_MODEL:Lai/onnxruntime/OrtException$OrtErrorCode;

    .line 72
    new-instance v0, Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v1, "ORT_ENGINE_ERROR"

    const/4 v4, 0x6

    invoke-direct {v0, v1, v4, v5}, Lai/onnxruntime/OrtException$OrtErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_ENGINE_ERROR:Lai/onnxruntime/OrtException$OrtErrorCode;

    .line 74
    new-instance v0, Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v1, "ORT_RUNTIME_EXCEPTION"

    const/4 v5, 0x7

    invoke-direct {v0, v1, v5, v4}, Lai/onnxruntime/OrtException$OrtErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_RUNTIME_EXCEPTION:Lai/onnxruntime/OrtException$OrtErrorCode;

    .line 76
    new-instance v0, Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v1, "ORT_INVALID_PROTOBUF"

    const/16 v4, 0x8

    invoke-direct {v0, v1, v4, v5}, Lai/onnxruntime/OrtException$OrtErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_INVALID_PROTOBUF:Lai/onnxruntime/OrtException$OrtErrorCode;

    .line 78
    new-instance v0, Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v1, "ORT_MODEL_LOADED"

    const/16 v5, 0x9

    invoke-direct {v0, v1, v5, v4}, Lai/onnxruntime/OrtException$OrtErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_MODEL_LOADED:Lai/onnxruntime/OrtException$OrtErrorCode;

    .line 80
    new-instance v0, Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v1, "ORT_NOT_IMPLEMENTED"

    const/16 v4, 0xa

    invoke-direct {v0, v1, v4, v5}, Lai/onnxruntime/OrtException$OrtErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_NOT_IMPLEMENTED:Lai/onnxruntime/OrtException$OrtErrorCode;

    .line 82
    new-instance v0, Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v1, "ORT_INVALID_GRAPH"

    const/16 v5, 0xb

    invoke-direct {v0, v1, v5, v4}, Lai/onnxruntime/OrtException$OrtErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_INVALID_GRAPH:Lai/onnxruntime/OrtException$OrtErrorCode;

    .line 84
    new-instance v0, Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v1, "ORT_EP_FAIL"

    const/16 v4, 0xc

    invoke-direct {v0, v1, v4, v5}, Lai/onnxruntime/OrtException$OrtErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_EP_FAIL:Lai/onnxruntime/OrtException$OrtErrorCode;

    .line 86
    new-instance v0, Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v1, "ORT_MODEL_LOAD_CANCELED"

    const/16 v5, 0xd

    invoke-direct {v0, v1, v5, v4}, Lai/onnxruntime/OrtException$OrtErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_MODEL_LOAD_CANCELED:Lai/onnxruntime/OrtException$OrtErrorCode;

    .line 88
    new-instance v0, Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v1, "ORT_MODEL_REQUIRES_COMPILATION"

    const/16 v4, 0xe

    invoke-direct {v0, v1, v4, v5}, Lai/onnxruntime/OrtException$OrtErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_MODEL_REQUIRES_COMPILATION:Lai/onnxruntime/OrtException$OrtErrorCode;

    .line 90
    new-instance v0, Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v1, "ORT_NOT_FOUND"

    const/16 v5, 0xf

    invoke-direct {v0, v1, v5, v4}, Lai/onnxruntime/OrtException$OrtErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_NOT_FOUND:Lai/onnxruntime/OrtException$OrtErrorCode;

    .line 92
    new-instance v0, Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v1, "ORT_DEVICE_RESET"

    const/16 v4, 0x10

    invoke-direct {v0, v1, v4, v5}, Lai/onnxruntime/OrtException$OrtErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_DEVICE_RESET:Lai/onnxruntime/OrtException$OrtErrorCode;

    .line 58
    invoke-static {}, Lai/onnxruntime/OrtException$OrtErrorCode;->$values()[Lai/onnxruntime/OrtException$OrtErrorCode;

    move-result-object v0

    sput-object v0, Lai/onnxruntime/OrtException$OrtErrorCode;->$VALUES:[Lai/onnxruntime/OrtException$OrtErrorCode;

    .line 99
    invoke-static {}, Lai/onnxruntime/OrtException$OrtErrorCode;->values()[Lai/onnxruntime/OrtException$OrtErrorCode;

    move-result-object v0

    array-length v0, v0

    sub-int/2addr v0, v2

    new-array v0, v0, [Lai/onnxruntime/OrtException$OrtErrorCode;

    sput-object v0, Lai/onnxruntime/OrtException$OrtErrorCode;->values:[Lai/onnxruntime/OrtException$OrtErrorCode;

    .line 102
    invoke-static {}, Lai/onnxruntime/OrtException$OrtErrorCode;->values()[Lai/onnxruntime/OrtException$OrtErrorCode;

    move-result-object v0

    array-length v1, v0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v2, v0, v3

    .line 103
    sget-object v4, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_JAVA_UNKNOWN:Lai/onnxruntime/OrtException$OrtErrorCode;

    if-eq v2, v4, :cond_0

    .line 104
    sget-object v4, Lai/onnxruntime/OrtException$OrtErrorCode;->values:[Lai/onnxruntime/OrtException$OrtErrorCode;

    iget v5, v2, Lai/onnxruntime/OrtException$OrtErrorCode;->value:I

    aput-object v2, v4, v5

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 109
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 110
    iput p3, p0, Lai/onnxruntime/OrtException$OrtErrorCode;->value:I

    return-void
.end method

.method public static mapFromInt(I)Lai/onnxruntime/OrtException$OrtErrorCode;
    .locals 2

    if-ltz p0, :cond_0

    .line 120
    sget-object v0, Lai/onnxruntime/OrtException$OrtErrorCode;->values:[Lai/onnxruntime/OrtException$OrtErrorCode;

    array-length v1, v0

    if-ge p0, v1, :cond_0

    .line 121
    aget-object p0, v0, p0

    return-object p0

    .line 123
    :cond_0
    sget-object p0, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_JAVA_UNKNOWN:Lai/onnxruntime/OrtException$OrtErrorCode;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lai/onnxruntime/OrtException$OrtErrorCode;
    .locals 1

    .line 58
    const-class v0, Lai/onnxruntime/OrtException$OrtErrorCode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lai/onnxruntime/OrtException$OrtErrorCode;

    return-object p0
.end method

.method public static values()[Lai/onnxruntime/OrtException$OrtErrorCode;
    .locals 1

    .line 58
    sget-object v0, Lai/onnxruntime/OrtException$OrtErrorCode;->$VALUES:[Lai/onnxruntime/OrtException$OrtErrorCode;

    invoke-virtual {v0}, [Lai/onnxruntime/OrtException$OrtErrorCode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lai/onnxruntime/OrtException$OrtErrorCode;

    return-object v0
.end method
