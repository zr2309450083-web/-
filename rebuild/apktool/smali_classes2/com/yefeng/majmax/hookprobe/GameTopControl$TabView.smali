.class final Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;
.super Ljava/lang/Object;
.source "GameTopControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/GameTopControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "TabView"
.end annotation


# instance fields
.field final id:I

.field label:Landroid/widget/TextView;

.field paintedSelection:Ljava/lang/Boolean;

.field shell:Landroid/widget/LinearLayout;

.field final synthetic this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/GameTopControl;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 449
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->id:I

    return-void
.end method


# virtual methods
.method bound()Z
    .locals 1

    .line 457
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->shell:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->label:Landroid/widget/TextView;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method unbind()V
    .locals 1

    const/4 v0, 0x0

    .line 452
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->shell:Landroid/widget/LinearLayout;

    .line 453
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->label:Landroid/widget/TextView;

    .line 454
    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$TabView;->paintedSelection:Ljava/lang/Boolean;

    return-void
.end method
