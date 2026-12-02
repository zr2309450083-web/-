.class public final synthetic Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda36;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

.field public final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda36;->f$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    iput-wide p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda36;->f$1:J

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda36;->f$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    iget-wide v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda36;->f$1:J

    check-cast p1, Landroid/os/Bundle;

    invoke-static {v0, v1, v2, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->$r8$lambda$Y2siqnhNb-mDuQfLDtkudKZIB5k(Lcom/yefeng/majmax/hookprobe/GameTopControl;JLandroid/os/Bundle;)V

    return-void
.end method
