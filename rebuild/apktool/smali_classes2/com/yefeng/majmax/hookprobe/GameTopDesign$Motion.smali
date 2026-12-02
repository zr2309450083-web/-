.class final Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;
.super Ljava/lang/Object;
.source "GameTopDesign.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/GameTopDesign;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Motion"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion$Frame;
    }
.end annotation


# instance fields
.field private duration:J

.field private easing:[F

.field private end:Ljava/lang/Runnable;

.field private frame:Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion$Frame;

.field private final host:Landroid/view/View;

.field private running:Z

.field private startAt:J

.field private final tick:Ljava/lang/Runnable;


# direct methods
.method static bridge synthetic -$$Nest$mstep(Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->step()V

    return-void
.end method

.method constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 249
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 239
    new-instance v0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion$1;

    invoke-direct {v0, p0}, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion$1;-><init>(Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->tick:Ljava/lang/Runnable;

    .line 249
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->host:Landroid/view/View;

    return-void
.end method

.method private step()V
    .locals 6

    .line 287
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->running:Z

    if-nez v0, :cond_0

    return-void

    .line 288
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->frame:Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion$Frame;

    .line 289
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->end:Ljava/lang/Runnable;

    .line 290
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->startAt:J

    sub-long/2addr v2, v4

    long-to-float v2, v2

    iget-wide v3, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->duration:J

    long-to-float v3, v3

    div-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v4, v2, v3

    if-gez v4, :cond_3

    .line 291
    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->host:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    .line 299
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->easing:[F

    invoke-static {v1, v2}, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->ease([FF)F

    move-result v1

    invoke-interface {v0, v1}, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion$Frame;->frame(F)V

    .line 300
    :cond_2
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->host:Landroid/view/View;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V

    return-void

    :cond_3
    :goto_0
    const/4 v2, 0x0

    .line 292
    iput-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->running:Z

    const/4 v2, 0x0

    .line 293
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->frame:Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion$Frame;

    .line 294
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->end:Ljava/lang/Runnable;

    if-eqz v0, :cond_4

    .line 295
    invoke-interface {v0, v3}, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion$Frame;->frame(F)V

    :cond_4
    if-eqz v1, :cond_5

    .line 296
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    :cond_5
    return-void
.end method


# virtual methods
.method cancel()V
    .locals 3

    .line 275
    iget-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->running:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 276
    iput-boolean v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->running:Z

    .line 277
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->host:Landroid/view/View;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 278
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->frame:Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion$Frame;

    .line 279
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->end:Ljava/lang/Runnable;

    const/4 v2, 0x0

    .line 280
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->frame:Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion$Frame;

    .line 281
    iput-object v2, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->end:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    const/high16 p0, 0x3f800000    # 1.0f

    .line 282
    invoke-interface {v0, p0}, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion$Frame;->frame(F)V

    :cond_1
    if-eqz v1, :cond_2

    .line 283
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    :cond_2
    return-void
.end method

.method running()Z
    .locals 0

    .line 251
    iget-boolean p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->running:Z

    return p0
.end method

.method start(J[FLcom/yefeng/majmax/hookprobe/GameTopDesign$Motion$Frame;Ljava/lang/Runnable;)V
    .locals 2

    .line 259
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->cancel()V

    .line 260
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->host:Landroid/view/View;

    if-eqz v0, :cond_2

    if-nez p4, :cond_0

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x1

    .line 264
    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->duration:J

    if-nez p3, :cond_1

    .line 265
    sget-object p3, Lcom/yefeng/majmax/hookprobe/GameTopDesign;->EASE_STANDARD:[F

    :cond_1
    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->easing:[F

    .line 266
    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->frame:Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion$Frame;

    .line 267
    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->end:Ljava/lang/Runnable;

    .line 268
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->startAt:J

    const/4 p1, 0x1

    .line 269
    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->running:Z

    .line 270
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->host:Landroid/view/View;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->tick:Ljava/lang/Runnable;

    invoke-virtual {p1, p0}, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V

    return-void

    :cond_2
    :goto_0
    if-eqz p5, :cond_3

    .line 261
    invoke-interface {p5}, Ljava/lang/Runnable;->run()V

    :cond_3
    return-void
.end method
