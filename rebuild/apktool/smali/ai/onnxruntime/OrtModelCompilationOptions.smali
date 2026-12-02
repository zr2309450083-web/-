.class public final Lai/onnxruntime/OrtModelCompilationOptions;
.super Ljava/lang/Object;
.source "OrtModelCompilationOptions.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;
    }
.end annotation


# instance fields
.field private buffer:Ljava/nio/ByteBuffer;

.field private closed:Z

.field private final nativeHandle:J


# direct methods
.method constructor <init>(J)V
    .locals 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 44
    iput-boolean v0, p0, Lai/onnxruntime/OrtModelCompilationOptions;->closed:Z

    .line 50
    iput-wide p1, p0, Lai/onnxruntime/OrtModelCompilationOptions;->nativeHandle:J

    return-void
.end method

.method private checkClosed()V
    .locals 1

    .line 80
    iget-boolean p0, p0, Lai/onnxruntime/OrtModelCompilationOptions;->closed:Z

    if-nez p0, :cond_0

    return-void

    .line 81
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Trying to use a closed OrtModelCompilationOptions."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static native close(JJ)V
.end method

.method private static native compileModel(JJJJ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private static native createFromSessionOptions(JJJJ)J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method public static createFromSessionOptions(Lai/onnxruntime/OrtEnvironment;Lai/onnxruntime/OrtSession$SessionOptions;)Lai/onnxruntime/OrtModelCompilationOptions;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 67
    sget-wide v0, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    sget-wide v2, Lai/onnxruntime/OnnxRuntime;->ortCompileApiHandle:J

    .line 71
    invoke-virtual {p0}, Lai/onnxruntime/OrtEnvironment;->getNativeHandle()J

    move-result-wide v4

    .line 72
    invoke-virtual {p1}, Lai/onnxruntime/OrtSession$SessionOptions;->getNativeHandle()J

    move-result-wide v6

    .line 68
    invoke-static/range {v0 .. v7}, Lai/onnxruntime/OrtModelCompilationOptions;->createFromSessionOptions(JJJJ)J

    move-result-wide p0

    .line 73
    new-instance v0, Lai/onnxruntime/OrtModelCompilationOptions;

    invoke-direct {v0, p0, p1}, Lai/onnxruntime/OrtModelCompilationOptions;-><init>(J)V

    return-object v0
.end method

.method private static native setCompilationFlags(JJJI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private static native setEpContextEmbedMode(JJJZ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private static native setInputModelFromBuffer(JJJLjava/nio/ByteBuffer;JJ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private static native setInputModelPath(JJJLjava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private static native setOutputExternalInitializersPath(JJJLjava/lang/String;J)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private static native setOutputModelPath(JJJLjava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method


# virtual methods
.method public close()V
    .locals 4

    .line 87
    iget-boolean v0, p0, Lai/onnxruntime/OrtModelCompilationOptions;->closed:Z

    if-nez v0, :cond_0

    .line 88
    sget-wide v0, Lai/onnxruntime/OnnxRuntime;->ortCompileApiHandle:J

    iget-wide v2, p0, Lai/onnxruntime/OrtModelCompilationOptions;->nativeHandle:J

    invoke-static {v0, v1, v2, v3}, Lai/onnxruntime/OrtModelCompilationOptions;->close(JJ)V

    const/4 v0, 0x1

    .line 89
    iput-boolean v0, p0, Lai/onnxruntime/OrtModelCompilationOptions;->closed:Z

    return-void

    .line 91
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Trying to close a closed OrtModelCompilationOptions."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public compileModel()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 231
    invoke-direct {p0}, Lai/onnxruntime/OrtModelCompilationOptions;->checkClosed()V

    .line 233
    invoke-static {}, Lai/onnxruntime/OrtEnvironment;->getEnvironment()Lai/onnxruntime/OrtEnvironment;

    move-result-object v0

    .line 234
    sget-wide v1, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    sget-wide v3, Lai/onnxruntime/OnnxRuntime;->ortCompileApiHandle:J

    .line 237
    invoke-virtual {v0}, Lai/onnxruntime/OrtEnvironment;->getNativeHandle()J

    move-result-wide v5

    iget-wide v7, p0, Lai/onnxruntime/OrtModelCompilationOptions;->nativeHandle:J

    .line 234
    invoke-static/range {v1 .. v8}, Lai/onnxruntime/OrtModelCompilationOptions;->compileModel(JJJJ)V

    return-void
.end method

.method public setCompilationFlags(Ljava/util/EnumSet;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/EnumSet<",
            "Lai/onnxruntime/OrtModelCompilationOptions$OrtCompileApiFlags;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 216
    invoke-direct {p0}, Lai/onnxruntime/OrtModelCompilationOptions;->checkClosed()V

    .line 217
    sget-wide v0, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    sget-wide v2, Lai/onnxruntime/OnnxRuntime;->ortCompileApiHandle:J

    iget-wide v4, p0, Lai/onnxruntime/OrtModelCompilationOptions;->nativeHandle:J

    .line 221
    invoke-static {p1}, Lai/onnxruntime/OrtFlags;->aggregateToInt(Ljava/util/EnumSet;)I

    move-result v6

    .line 217
    invoke-static/range {v0 .. v6}, Lai/onnxruntime/OrtModelCompilationOptions;->setCompilationFlags(JJJI)V

    return-void
.end method

.method public setEpContextEmbedMode(Z)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 204
    invoke-direct {p0}, Lai/onnxruntime/OrtModelCompilationOptions;->checkClosed()V

    .line 205
    sget-wide v0, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    sget-wide v2, Lai/onnxruntime/OnnxRuntime;->ortCompileApiHandle:J

    iget-wide v4, p0, Lai/onnxruntime/OrtModelCompilationOptions;->nativeHandle:J

    move v6, p1

    invoke-static/range {v0 .. v6}, Lai/onnxruntime/OrtModelCompilationOptions;->setEpContextEmbedMode(JJJZ)V

    return-void
.end method

.method public setInputModelFromBuffer(Ljava/nio/ByteBuffer;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 123
    invoke-direct {p0}, Lai/onnxruntime/OrtModelCompilationOptions;->checkClosed()V

    .line 124
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v0

    if-nez v0, :cond_0

    .line 126
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lai/onnxruntime/OrtModelCompilationOptions;->buffer:Ljava/nio/ByteBuffer;

    .line 127
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    .line 128
    iget-object v1, p0, Lai/onnxruntime/OrtModelCompilationOptions;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 129
    iget-object v1, p0, Lai/onnxruntime/OrtModelCompilationOptions;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 130
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_0

    .line 132
    :cond_0
    iput-object p1, p0, Lai/onnxruntime/OrtModelCompilationOptions;->buffer:Ljava/nio/ByteBuffer;

    .line 134
    :goto_0
    iget-object p1, p0, Lai/onnxruntime/OrtModelCompilationOptions;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p1

    .line 135
    iget-object v0, p0, Lai/onnxruntime/OrtModelCompilationOptions;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    .line 136
    sget-wide v1, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    sget-wide v3, Lai/onnxruntime/OnnxRuntime;->ortCompileApiHandle:J

    iget-wide v5, p0, Lai/onnxruntime/OrtModelCompilationOptions;->nativeHandle:J

    iget-object v7, p0, Lai/onnxruntime/OrtModelCompilationOptions;->buffer:Ljava/nio/ByteBuffer;

    int-to-long v8, p1

    int-to-long v10, v0

    invoke-static/range {v1 .. v11}, Lai/onnxruntime/OrtModelCompilationOptions;->setInputModelFromBuffer(JJJLjava/nio/ByteBuffer;JJ)V

    return-void
.end method

.method public setInputModelPath(Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 105
    invoke-direct {p0}, Lai/onnxruntime/OrtModelCompilationOptions;->checkClosed()V

    .line 106
    sget-wide v0, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    sget-wide v2, Lai/onnxruntime/OnnxRuntime;->ortCompileApiHandle:J

    iget-wide v4, p0, Lai/onnxruntime/OrtModelCompilationOptions;->nativeHandle:J

    move-object v6, p1

    invoke-static/range {v0 .. v6}, Lai/onnxruntime/OrtModelCompilationOptions;->setInputModelPath(JJJLjava/lang/String;)V

    return-void
.end method

.method public setOutputExternalInitializersPath(Ljava/lang/String;J)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 175
    invoke-direct {p0}, Lai/onnxruntime/OrtModelCompilationOptions;->checkClosed()V

    .line 177
    sget-wide v0, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    sget-wide v2, Lai/onnxruntime/OnnxRuntime;->ortCompileApiHandle:J

    iget-wide v4, p0, Lai/onnxruntime/OrtModelCompilationOptions;->nativeHandle:J

    move-object v6, p1

    move-wide v7, p2

    invoke-static/range {v0 .. v8}, Lai/onnxruntime/OrtModelCompilationOptions;->setOutputExternalInitializersPath(JJJLjava/lang/String;J)V

    return-void
.end method

.method public setOutputModelPath(Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 155
    invoke-direct {p0}, Lai/onnxruntime/OrtModelCompilationOptions;->checkClosed()V

    .line 156
    sget-wide v0, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    sget-wide v2, Lai/onnxruntime/OnnxRuntime;->ortCompileApiHandle:J

    iget-wide v4, p0, Lai/onnxruntime/OrtModelCompilationOptions;->nativeHandle:J

    move-object v6, p1

    invoke-static/range {v0 .. v6}, Lai/onnxruntime/OrtModelCompilationOptions;->setOutputModelPath(JJJLjava/lang/String;)V

    return-void
.end method
