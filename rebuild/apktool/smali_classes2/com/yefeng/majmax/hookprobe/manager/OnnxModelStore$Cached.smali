.class final Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;
.super Ljava/lang/Object;
.source "OnnxModelStore.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Cached"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0007H\u00c6\u0003J\'\u0010\u0013\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007H\u00c6\u0001J\u0013\u0010\u0014\u001a\u00020\u00152\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0017\u001a\u00020\u0018H\u00d6\u0001J\t\u0010\u0019\u001a\u00020\u001aH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;",
        "",
        "file",
        "Ljava/io/File;",
        "session",
        "Lai/onnxruntime/OrtSession;",
        "spec",
        "Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;",
        "<init>",
        "(Ljava/io/File;Lai/onnxruntime/OrtSession;Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;)V",
        "getFile",
        "()Ljava/io/File;",
        "getSession",
        "()Lai/onnxruntime/OrtSession;",
        "getSpec",
        "()Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "",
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


# instance fields
.field private final file:Ljava/io/File;

.field private final session:Lai/onnxruntime/OrtSession;

.field private final spec:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;


# direct methods
.method public constructor <init>(Ljava/io/File;Lai/onnxruntime/OrtSession;Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;)V
    .locals 1

    const-string v0, "file"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "session"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "spec"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->file:Ljava/io/File;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->session:Lai/onnxruntime/OrtSession;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->spec:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;

    return-void
.end method

.method public static synthetic copy$default(Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;Ljava/io/File;Lai/onnxruntime/OrtSession;Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;ILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->file:Ljava/io/File;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->session:Lai/onnxruntime/OrtSession;

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->spec:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->copy(Ljava/io/File;Lai/onnxruntime/OrtSession;Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;)Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/io/File;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->file:Ljava/io/File;

    return-object p0
.end method

.method public final component2()Lai/onnxruntime/OrtSession;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->session:Lai/onnxruntime/OrtSession;

    return-object p0
.end method

.method public final component3()Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->spec:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;

    return-object p0
.end method

.method public final copy(Ljava/io/File;Lai/onnxruntime/OrtSession;Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;)Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;
    .locals 0

    const-string p0, "file"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "session"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "spec"

    invoke-static {p3, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;

    invoke-direct {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;-><init>(Ljava/io/File;Lai/onnxruntime/OrtSession;Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->file:Ljava/io/File;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->file:Ljava/io/File;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->session:Lai/onnxruntime/OrtSession;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->session:Lai/onnxruntime/OrtSession;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->spec:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;

    iget-object p1, p1, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->spec:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getFile()Ljava/io/File;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->file:Ljava/io/File;

    return-object p0
.end method

.method public final getSession()Lai/onnxruntime/OrtSession;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->session:Lai/onnxruntime/OrtSession;

    return-object p0
.end method

.method public final getSpec()Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->spec:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;

    return-object p0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->session:Lai/onnxruntime/OrtSession;

    invoke-virtual {v1}, Lai/onnxruntime/OrtSession;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->spec:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->file:Ljava/io/File;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->session:Lai/onnxruntime/OrtSession;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$Cached;->spec:Lcom/yefeng/majmax/hookprobe/manager/OnnxModelStore$OnnxSpec;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Cached(file="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", session="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", spec="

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
