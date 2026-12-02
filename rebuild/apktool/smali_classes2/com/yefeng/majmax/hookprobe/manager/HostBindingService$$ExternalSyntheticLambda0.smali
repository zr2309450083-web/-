.class public final synthetic Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field public final synthetic f$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

.field public final synthetic f$1:Landroid/os/IBinder;

.field public final synthetic f$2:J


# direct methods
.method public synthetic constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;Landroid/os/IBinder;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$$ExternalSyntheticLambda0;->f$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$$ExternalSyntheticLambda0;->f$1:Landroid/os/IBinder;

    iput-wide p3, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$$ExternalSyntheticLambda0;->f$2:J

    return-void
.end method


# virtual methods
.method public final binderDied()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$$ExternalSyntheticLambda0;->f$0:Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$$ExternalSyntheticLambda0;->f$1:Landroid/os/IBinder;

    iget-wide v2, p0, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService$$ExternalSyntheticLambda0;->f$2:J

    invoke-static {v0, v1, v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;->$r8$lambda$cQyqgYb_hlrLi-kzfWcKYzB3XKE(Lcom/yefeng/majmax/hookprobe/manager/HostBindingService;Landroid/os/IBinder;J)V

    return-void
.end method
