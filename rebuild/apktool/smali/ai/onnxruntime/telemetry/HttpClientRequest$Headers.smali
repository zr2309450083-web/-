.class public final Lai/onnxruntime/telemetry/HttpClientRequest$Headers;
.super Ljava/lang/Object;
.source "HttpClientRequest.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lai/onnxruntime/telemetry/HttpClientRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Headers"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lai/onnxruntime/telemetry/HttpClientRequest$HeaderEntry;",
        ">;"
    }
.end annotation


# instance fields
.field private final buffer:[B

.field private current:I

.field private final header_lengths:[I

.field public final length:I

.field private offset:I


# direct methods
.method public constructor <init>([I[B)V
    .locals 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 48
    iput v0, p0, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;->current:I

    .line 49
    iput v0, p0, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;->offset:I

    .line 52
    array-length v0, p1

    iput v0, p0, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;->length:I

    .line 53
    iput-object p1, p0, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;->header_lengths:[I

    .line 54
    iput-object p2, p0, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;->buffer:[B

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 59
    iget v0, p0, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;->current:I

    add-int/lit8 v0, v0, 0x2

    iget p0, p0, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;->length:I

    if-gt v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public next()Lai/onnxruntime/telemetry/HttpClientRequest$HeaderEntry;
    .locals 6

    .line 64
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;->buffer:[B

    iget v2, p0, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;->offset:I

    iget-object v3, p0, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;->header_lengths:[I

    iget v4, p0, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;->current:I

    aget v3, v3, v4

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2, v3, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 65
    iget v1, p0, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;->offset:I

    iget-object v2, p0, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;->header_lengths:[I

    iget v3, p0, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;->current:I

    aget v2, v2, v3

    add-int/2addr v1, v2

    iput v1, p0, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;->offset:I

    .line 66
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;->buffer:[B

    iget v3, p0, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;->offset:I

    iget-object v4, p0, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;->header_lengths:[I

    iget v5, p0, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;->current:I

    add-int/lit8 v5, v5, 0x1

    aget v4, v4, v5

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3, v4, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 67
    iget v2, p0, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;->offset:I

    iget-object v3, p0, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;->header_lengths:[I

    iget v4, p0, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;->current:I

    add-int/lit8 v5, v4, 0x1

    aget v3, v3, v5

    add-int/2addr v2, v3

    iput v2, p0, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;->offset:I

    add-int/lit8 v4, v4, 0x2

    .line 68
    iput v4, p0, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;->current:I

    .line 69
    new-instance p0, Lai/onnxruntime/telemetry/HttpClientRequest$HeaderEntry;

    invoke-direct {p0, v0, v1}, Lai/onnxruntime/telemetry/HttpClientRequest$HeaderEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 0

    .line 44
    invoke-virtual {p0}, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;->next()Lai/onnxruntime/telemetry/HttpClientRequest$HeaderEntry;

    move-result-object p0

    return-object p0
.end method
