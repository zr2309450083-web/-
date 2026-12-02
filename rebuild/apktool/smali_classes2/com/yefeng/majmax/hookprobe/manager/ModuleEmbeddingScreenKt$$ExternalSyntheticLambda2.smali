.class public final synthetic Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

.field public final synthetic f$3:Landroidx/compose/runtime/MutableState;

.field public final synthetic f$4:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$$ExternalSyntheticLambda2;->f$0:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$$ExternalSyntheticLambda2;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$$ExternalSyntheticLambda2;->f$2:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$$ExternalSyntheticLambda2;->f$3:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$$ExternalSyntheticLambda2;->f$4:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$$ExternalSyntheticLambda2;->f$0:Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$$ExternalSyntheticLambda2;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$$ExternalSyntheticLambda2;->f$2:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$$ExternalSyntheticLambda2;->f$3:Landroidx/compose/runtime/MutableState;

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt$$ExternalSyntheticLambda2;->f$4:Landroidx/compose/runtime/MutableState;

    move-object v5, p1

    check-cast v5, Landroidx/activity/result/ActivityResult;

    invoke-static/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt;->$r8$lambda$2fFu2PwQK4q85v9NhSAUK9ygWSE(Lcom/yefeng/majmax/hookprobe/manager/EmbeddedArtifact;Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/EmbeddingTarget;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/activity/result/ActivityResult;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
