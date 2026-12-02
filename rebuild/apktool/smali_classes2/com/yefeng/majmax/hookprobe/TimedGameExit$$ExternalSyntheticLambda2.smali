.class public final synthetic Lcom/yefeng/majmax/hookprobe/TimedGameExit$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Application;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Application;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/TimedGameExit$$ExternalSyntheticLambda2;->f$0:Landroid/app/Application;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/TimedGameExit$$ExternalSyntheticLambda2;->f$0:Landroid/app/Application;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->lambda$register$0(Landroid/app/Application;)V

    return-void
.end method
