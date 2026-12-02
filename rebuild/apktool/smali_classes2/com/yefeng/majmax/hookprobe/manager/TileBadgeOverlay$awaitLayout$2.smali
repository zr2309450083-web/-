.class public final Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$awaitLayout$2;
.super Ljava/lang/Object;
.source "TileBadgeOverlay.kt"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->awaitLayout(Landroid/widget/FrameLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004"
    }
    d2 = {
        "com/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$awaitLayout$2",
        "Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;",
        "onGlobalLayout",
        "",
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
.field final synthetic $frame:Landroid/widget/FrameLayout;

.field final synthetic $gen:J

.field final synthetic this$0:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;Landroid/widget/FrameLayout;J)V
    .locals 0

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$awaitLayout$2;->this$0:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$awaitLayout$2;->$frame:Landroid/widget/FrameLayout;

    iput-wide p3, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$awaitLayout$2;->$gen:J

    .line 1226
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 7

    .line 1228
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$awaitLayout$2;->this$0:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->access$getRoot$p(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;)Landroid/widget/FrameLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$awaitLayout$2;->$frame:Landroid/widget/FrameLayout;

    if-ne v0, v1, :cond_1

    iget-wide v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$awaitLayout$2;->$gen:J

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$awaitLayout$2;->this$0:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    invoke-static {v2}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->access$getRenderGeneration$p(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$awaitLayout$2;->this$0:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$awaitLayout$2;->$frame:Landroid/widget/FrameLayout;

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->access$isMeasured(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;Landroid/widget/FrameLayout;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1229
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$awaitLayout$2;->this$0:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->access$cancelAwait(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;)V

    .line 1230
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$awaitLayout$2;->this$0:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$awaitLayout$2;->$frame:Landroid/widget/FrameLayout;

    invoke-static {v1}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->access$getPendingHints$p(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;)Ljava/util/List;

    move-result-object v3

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$awaitLayout$2;->this$0:Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->access$getPendingButtonHints$p(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;)Ljava/util/List;

    move-result-object v4

    iget-wide v5, p0, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay$awaitLayout$2;->$gen:J

    invoke-static/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;->access$placeBadges(Lcom/yefeng/majmax/hookprobe/manager/TileBadgeOverlay;Landroid/widget/FrameLayout;Ljava/util/List;Ljava/util/List;J)Z

    :cond_1
    :goto_0
    return-void
.end method
