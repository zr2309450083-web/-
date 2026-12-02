.class public final Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow$buildPanel$scroller$1;
.super Landroid/widget/ScrollView;
.source "AiFloatingWindow.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;->buildPanel(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0005H\u0014\u00a8\u0006\u0007"
    }
    d2 = {
        "com/yefeng/majmax/hookprobe/manager/AiFloatingWindow$buildPanel$scroller$1",
        "Landroid/widget/ScrollView;",
        "onMeasure",
        "",
        "widthMeasureSpec",
        "",
        "heightMeasureSpec",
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
.field final synthetic this$0:Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow$buildPanel$scroller$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;

    .line 902
    invoke-direct {p0, p2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 1

    .line 906
    iget-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow$buildPanel$scroller$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;

    invoke-static {p2}, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;->access$maxPanelHeight(Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;)I

    move-result p2

    const/high16 v0, -0x80000000

    .line 908
    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 907
    invoke-super {p0, p1, p2}, Landroid/widget/ScrollView;->onMeasure(II)V

    return-void
.end method
