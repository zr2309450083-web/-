.class public final synthetic Lcom/yefeng/majmax/hookprobe/TimedGameExit$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/yefeng/majmax/hookprobe/TimedGameExit$TicketVerifier;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/TimedGameExit$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final acknowledge(Ljava/lang/String;)Z
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/TimedGameExit$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/TimedGameExit;->lambda$request$1(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method
