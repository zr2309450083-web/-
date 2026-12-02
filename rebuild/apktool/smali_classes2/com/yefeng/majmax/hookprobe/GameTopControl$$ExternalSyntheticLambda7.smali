.class public final synthetic Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:F

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;FI)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda7;->f$0:Landroid/content/Context;

    iput p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda7;->f$1:F

    iput p3, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda7;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda7;->f$0:Landroid/content/Context;

    iget v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda7;->f$1:F

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda7;->f$2:I

    invoke-static {v0, v1, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$saveDockPosition$10(Landroid/content/Context;FI)V

    return-void
.end method
