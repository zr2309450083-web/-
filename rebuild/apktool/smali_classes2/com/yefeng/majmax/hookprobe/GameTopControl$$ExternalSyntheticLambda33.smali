.class public final synthetic Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda33;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda33;->f$0:Landroid/content/Context;

    iput p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda33;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda33;->f$0:Landroid/content/Context;

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda33;->f$1:I

    invoke-static {v0, p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$saveBackgroundOpacity$11(Landroid/content/Context;I)V

    return-void
.end method
