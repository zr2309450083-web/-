.class public final Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$patch$logger$1;
.super Lorg/lsposed/patch/util/Logger;
.source "ModuleEmbedding.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;->patch(Ljava/io/File;Ljava/util/List;Ljava/io/File;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Ljava/io/File;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$patch$logger$1$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\'\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0007\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J \u0010\u0008\u001a\u00020\u00032\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u000bH\u0016\u00a8\u0006\r"
    }
    d2 = {
        "com/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$patch$logger$1",
        "Lorg/lsposed/patch/util/Logger;",
        "d",
        "",
        "msg",
        "",
        "i",
        "e",
        "stage",
        "Lorg/lsposed/patch/util/Logger$Stage;",
        "index",
        "",
        "total",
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
.field final synthetic $progress:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lkotlin/jvm/functions/Function1;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$patch$logger$1;->$progress:Lkotlin/jvm/functions/Function1;

    .line 422
    invoke-direct {p0}, Lorg/lsposed/patch/util/Logger;-><init>()V

    return-void
.end method


# virtual methods
.method public d(Ljava/lang/String;)V
    .locals 0

    const-string p0, "msg"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public e(Ljava/lang/String;)V
    .locals 0

    const-string p0, "msg"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public i(Ljava/lang/String;)V
    .locals 0

    const-string p0, "msg"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public stage(Lorg/lsposed/patch/util/Logger$Stage;II)V
    .locals 0

    const-string p2, "stage"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 427
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$patch$logger$1;->$progress:Lkotlin/jvm/functions/Function1;

    sget-object p2, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$patch$logger$1$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lorg/lsposed/patch/util/Logger$Stage;->ordinal()I

    move-result p1

    aget p1, p2, p1

    packed-switch p1, :pswitch_data_0

    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 434
    :pswitch_0
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->VERIFYING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    goto :goto_0

    .line 433
    :pswitch_1
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->WRITING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    goto :goto_0

    .line 432
    :pswitch_2
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->EMBEDDING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    goto :goto_0

    .line 431
    :pswitch_3
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->INJECTING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    goto :goto_0

    .line 430
    :pswitch_4
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->REWRITING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    goto :goto_0

    .line 429
    :pswitch_5
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->SIGNING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    goto :goto_0

    .line 428
    :pswitch_6
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->READING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    .line 427
    :goto_0
    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
