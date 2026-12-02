.class Lcom/yefeng/majmax/hookprobe/GameTopControl$1;
.super Ljava/lang/Object;
.source "GameTopControl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/GameTopControl;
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

    .line 147
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$1;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 148
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopControl$1;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopControl;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameTopControl;->-$$Nest$mpoll(Lcom/yefeng/majmax/hookprobe/GameTopControl;)V

    return-void
.end method
