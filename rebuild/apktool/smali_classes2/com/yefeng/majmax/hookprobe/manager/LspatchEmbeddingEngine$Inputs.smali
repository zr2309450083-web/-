.class public final Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;
.super Ljava/lang/Object;
.source "ModuleEmbedding.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Inputs"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0008\n\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\t\u0010\u000c\u001a\u00020\u0003H\u00c6\u0003J\u000f\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0005H\u00c6\u0003J#\u0010\u000e\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u000e\u0008\u0002\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0005H\u00c6\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0012\u001a\u00020\u0013H\u00d6\u0001J\t\u0010\u0014\u001a\u00020\u0015H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0017\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000b\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;",
        "",
        "original",
        "Ljava/io/File;",
        "modules",
        "",
        "<init>",
        "(Ljava/io/File;Ljava/util/List;)V",
        "getOriginal",
        "()Ljava/io/File;",
        "getModules",
        "()Ljava/util/List;",
        "component1",
        "component2",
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


# static fields
.field public static final $stable:I = 0x8


# instance fields
.field private final modules:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private final original:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "+",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    const-string v0, "original"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "modules"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 348
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;->original:Ljava/io/File;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;->modules:Ljava/util/List;

    return-void
.end method

.method public static synthetic copy$default(Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;Ljava/io/File;Ljava/util/List;ILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;->original:Ljava/io/File;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;->modules:Ljava/util/List;

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;->copy(Ljava/io/File;Ljava/util/List;)Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/io/File;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;->original:Ljava/io/File;

    return-object p0
.end method

.method public final component2()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;->modules:Ljava/util/List;

    return-object p0
.end method

.method public final copy(Ljava/io/File;Ljava/util/List;)Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "+",
            "Ljava/io/File;",
            ">;)",
            "Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;"
        }
    .end annotation

    const-string p0, "original"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "modules"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;

    invoke-direct {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;-><init>(Ljava/io/File;Ljava/util/List;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;->original:Ljava/io/File;

    iget-object v3, p1, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;->original:Ljava/io/File;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;->modules:Ljava/util/List;

    iget-object p1, p1, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;->modules:Ljava/util/List;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getModules()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 348
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;->modules:Ljava/util/List;

    return-object p0
.end method

.method public final getOriginal()Ljava/io/File;
    .locals 0

    .line 348
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;->original:Ljava/io/File;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;->original:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;->modules:Ljava/util/List;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;->original:Ljava/io/File;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$Inputs;->modules:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Inputs(original="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", modules="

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
