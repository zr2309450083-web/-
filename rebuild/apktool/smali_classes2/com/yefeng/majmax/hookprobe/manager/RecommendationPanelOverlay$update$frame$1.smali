.class public final Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$update$frame$1;
.super Landroid/widget/FrameLayout;
.source "RecommendationPanelOverlay.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;->update(Lorg/json/JSONObject;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\'\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\t*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J0\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u00032\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\n2\u0006\u0010\u000c\u001a\u00020\n2\u0006\u0010\r\u001a\u00020\nH\u0014J(\u0010\u000e\u001a\u00020\u00072\u0006\u0010\u000f\u001a\u00020\n2\u0006\u0010\u0010\u001a\u00020\n2\u0006\u0010\u0011\u001a\u00020\n2\u0006\u0010\u0012\u001a\u00020\nH\u0014\u00a8\u0006\u0013"
    }
    d2 = {
        "com/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$update$frame$1",
        "Landroid/widget/FrameLayout;",
        "dispatchTouchEvent",
        "",
        "event",
        "Landroid/view/MotionEvent;",
        "onLayout",
        "",
        "changed",
        "left",
        "",
        "top",
        "right",
        "bottom",
        "onSizeChanged",
        "w",
        "h",
        "oldw",
        "oldh",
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
.field final synthetic this$0:Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$update$frame$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;

    .line 140
    invoke-direct {p0, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const-string p0, "event"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method protected onLayout(ZIIII)V
    .locals 2

    .line 144
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$update$frame$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;->access$getHost$p(Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;)Landroid/view/ViewGroup;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$update$frame$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;

    move-object v1, p0

    check-cast v1, Landroid/widget/FrameLayout;

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;->access$positionPanel(Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;Landroid/widget/FrameLayout;)V

    .line 145
    :cond_0
    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 148
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    .line 149
    iget-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$update$frame$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;

    invoke-static {p3}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;->access$getRoot$p(Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;)Landroid/widget/FrameLayout;

    move-result-object p3

    if-ne p3, p0, :cond_1

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$update$frame$1;->getVisibility()I

    move-result p3

    if-nez p3, :cond_1

    iget-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$update$frame$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;

    invoke-static {p3}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;->access$getRenderedWidth$p(Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;)I

    move-result p3

    if-ne p1, p3, :cond_0

    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$update$frame$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;->access$getRenderedHeight$p(Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;)I

    move-result p1

    if-eq p2, p1, :cond_1

    .line 150
    :cond_0
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$update$frame$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;

    const-string p2, ""

    invoke-static {p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;->access$setSignature$p(Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;Ljava/lang/String;)V

    .line 151
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay$update$frame$1;->this$0:Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;->access$getLastResult$p(Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;)Lorg/json/JSONObject;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/RecommendationPanelOverlay;->update(Lorg/json/JSONObject;Z)V

    :cond_1
    return-void
.end method
