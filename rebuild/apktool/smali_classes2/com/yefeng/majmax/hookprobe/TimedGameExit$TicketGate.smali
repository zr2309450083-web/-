.class final Lcom/yefeng/majmax/hookprobe/TimedGameExit$TicketGate;
.super Ljava/lang/Object;
.source "TimedGameExit.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/TimedGameExit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "TicketGate"
.end annotation


# instance fields
.field private final state:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/TimedGameExit$TicketGate;->state:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method


# virtual methods
.method request(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/TimedGameExit$TicketVerifier;Ljava/lang/Runnable;)Z
    .locals 3

    .line 87
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/TimedGameExit$TicketGate;->state:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    if-eqz p1, :cond_4

    .line 88
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    .line 89
    :cond_1
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/TimedGameExit$TicketGate;->state:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2, v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->compareAndSet(II)Z

    move-result v2

    if-nez v2, :cond_2

    return v1

    .line 91
    :cond_2
    :try_start_0
    invoke-interface {p2, p1}, Lcom/yefeng/majmax/hookprobe/TimedGameExit$TicketVerifier;->acknowledge(Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move p1, v0

    :goto_0
    if-nez p1, :cond_3

    .line 94
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/TimedGameExit$TicketGate;->state:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return v0

    .line 97
    :cond_3
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/TimedGameExit$TicketGate;->state:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 98
    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    return v1

    :cond_4
    :goto_1
    return v0
.end method
