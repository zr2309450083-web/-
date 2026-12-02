.class public final synthetic Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda48;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

.field public final synthetic f$1:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;


# direct methods
.method public synthetic constructor <init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda48;->f$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda48;->f$1:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda48;->f$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda48;->f$1:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    check-cast p1, Landroid/os/Bundle;

    invoke-static {v0, p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->$r8$lambda$yrRNjw9H-Lf2f3IQKyQ29clqDCQ(Lcom/yefeng/majmax/hookprobe/GameTopControl;Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;Landroid/os/Bundle;)V

    return-void
.end method
