.class public final synthetic Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/os/Handler$Callback;


# instance fields
.field public final synthetic f$0:Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;

.field public final synthetic f$1:Landroid/content/ServiceConnection;


# direct methods
.method public synthetic constructor <init>(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;Landroid/content/ServiceConnection;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$$ExternalSyntheticLambda6;->f$0:Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$$ExternalSyntheticLambda6;->f$1:Landroid/content/ServiceConnection;

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$$ExternalSyntheticLambda6;->f$0:Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$$ExternalSyntheticLambda6;->f$1:Landroid/content/ServiceConnection;

    invoke-static {v0, p0, p1}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->$r8$lambda$sd98sqjWmvIb4jc1hP0NYPKnSKM(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;Landroid/content/ServiceConnection;Landroid/os/Message;)Z

    move-result p0

    return p0
.end method
