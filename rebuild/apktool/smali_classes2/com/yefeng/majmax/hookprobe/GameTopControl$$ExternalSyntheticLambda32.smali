.class public final synthetic Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda32;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion$Frame;


# instance fields
.field public final synthetic f$0:Landroid/widget/LinearLayout;

.field public final synthetic f$1:F


# direct methods
.method public synthetic constructor <init>(Landroid/widget/LinearLayout;F)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda32;->f$0:Landroid/widget/LinearLayout;

    iput p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda32;->f$1:F

    return-void
.end method


# virtual methods
.method public final frame(F)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda32;->f$0:Landroid/widget/LinearLayout;

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$$ExternalSyntheticLambda32;->f$1:F

    invoke-static {v0, p0, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->lambda$fadeActivePage$41(Landroid/widget/LinearLayout;FF)V

    return-void
.end method
