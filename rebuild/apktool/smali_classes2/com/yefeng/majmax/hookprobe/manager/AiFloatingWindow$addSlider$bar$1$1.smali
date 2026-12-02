.class public final Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow$addSlider$bar$1$1;
.super Ljava/lang/Object;
.source "AiFloatingWindow.kt"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;->addSlider(Landroid/widget/LinearLayout;Ljava/lang/String;IIILkotlin/jvm/functions/Function1;ZLkotlin/jvm/functions/Function1;)Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\"\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\u0012\u0010\u000b\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016\u00a8\u0006\u000c"
    }
    d2 = {
        "com/yefeng/majmax/hookprobe/manager/AiFloatingWindow$addSlider$bar$1$1",
        "Landroid/widget/SeekBar$OnSeekBarChangeListener;",
        "onProgressChanged",
        "",
        "seekBar",
        "Landroid/widget/SeekBar;",
        "progress",
        "",
        "fromUser",
        "",
        "onStartTrackingTouch",
        "onStopTrackingTouch",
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
.field final synthetic $change:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $format:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $live:Z

.field final synthetic $min:I

.field final synthetic $tag:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Lkotlin/jvm/functions/Function1;IZLkotlin/jvm/functions/Function1;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/TextView;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;IZ",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow$addSlider$bar$1$1;->$tag:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow$addSlider$bar$1$1;->$format:Lkotlin/jvm/functions/Function1;

    iput p3, p0, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow$addSlider$bar$1$1;->$min:I

    iput-boolean p4, p0, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow$addSlider$bar$1$1;->$live:Z

    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow$addSlider$bar$1$1;->$change:Lkotlin/jvm/functions/Function1;

    .line 2644
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    if-nez p3, :cond_0

    return-void

    .line 2647
    :cond_0
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow$addSlider$bar$1$1;->$tag:Landroid/widget/TextView;

    iget-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow$addSlider$bar$1$1;->$format:Lkotlin/jvm/functions/Function1;

    iget v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow$addSlider$bar$1$1;->$min:I

    add-int/2addr v0, p2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p3, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/CharSequence;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2648
    iget-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow$addSlider$bar$1$1;->$live:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow$addSlider$bar$1$1;->$change:Lkotlin/jvm/functions/Function1;

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow$addSlider$bar$1$1;->$min:I

    add-int/2addr p2, p0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p1, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 4

    .line 2652
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow$addSlider$bar$1$1;->$live:Z

    if-nez v0, :cond_0

    if-eqz p1, :cond_0

    .line 2653
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow$addSlider$bar$1$1;->$tag:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow$addSlider$bar$1$1;->$format:Lkotlin/jvm/functions/Function1;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v2

    iget v3, p0, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow$addSlider$bar$1$1;->$min:I

    add-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2654
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow$addSlider$bar$1$1;->$change:Lkotlin/jvm/functions/Function1;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    iget p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow$addSlider$bar$1$1;->$min:I

    add-int/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method
