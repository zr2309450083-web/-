.class Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion$1;
.super Ljava/lang/Object;
.source "GameTopDesign.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 239
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion$1;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 240
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion$1;->this$0:Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;->-$$Nest$mstep(Lcom/yefeng/majmax/hookprobe/GameTopDesign$Motion;)V

    return-void
.end method
