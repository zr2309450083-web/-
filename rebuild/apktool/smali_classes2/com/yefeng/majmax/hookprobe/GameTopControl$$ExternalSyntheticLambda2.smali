.class public final synthetic Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

.field public final synthetic f$1:Z

.field public final synthetic f$2:I

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;ZII)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda2;->f$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    iput-boolean p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda2;->f$1:Z

    iput p3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda2;->f$2:I

    iput p4, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda2;->f$3:I

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda2;->f$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    iget-boolean v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda2;->f$1:Z

    iget v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda2;->f$2:I

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda2;->f$3:I

    check-cast p1, Landroid/os/Bundle;

    invoke-static {v0, v1, v2, p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->$r8$lambda$PPx5TlOEzdF6t-RGOuO0rQ_A67s(Lcom/yefeng/majmax/hookprobe/GameTopControl;ZIILandroid/os/Bundle;)V

    return-void
.end method
