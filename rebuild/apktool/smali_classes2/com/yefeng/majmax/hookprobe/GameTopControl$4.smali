.class Lcom/yefeng/majmax/hookprobe/GameTopControl$4;
.super Ljava/lang/Object;
.source "GameTopControl.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/GameTopControl;->addOpacityControl(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2096
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$4;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    if-eqz p3, :cond_0

    .line 2098
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$4;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    add-int/lit8 p2, p2, 0x19

    const/4 p1, 0x1

    invoke-static {p0, p2, p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$msetBackgroundOpacity(Lcom/yefeng/majmax/hookprobe/GameTopControl;IZ)V

    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 2100
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$4;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$mstopIdleTimer(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 2102
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$4;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$msaveBackgroundOpacity(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    .line 2103
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$4;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$mrestartIdleTimer(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    return-void
.end method
