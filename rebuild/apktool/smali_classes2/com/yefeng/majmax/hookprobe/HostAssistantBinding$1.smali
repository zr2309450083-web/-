.class Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$1;
.super Ljava/lang/Object;
.source "HostAssistantBinding.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->bind()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 96
    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$1;->this$0:Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBindingDied(Landroid/content/ComponentName;)V
    .locals 0

    .line 107
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$1;->this$0:Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->-$$Nest$fgetconnection(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)Landroid/content/ServiceConnection;

    move-result-object p1

    if-ne p1, p0, :cond_0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$1;->this$0:Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->-$$Nest$mfailed(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)V

    :cond_0
    return-void
.end method

.method public onNullBinding(Landroid/content/ComponentName;)V
    .locals 0

    .line 108
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$1;->this$0:Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->-$$Nest$fgetconnection(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)Landroid/content/ServiceConnection;

    move-result-object p1

    if-ne p1, p0, :cond_0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$1;->this$0:Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->-$$Nest$mfailed(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)V

    :cond_0
    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 3

    .line 98
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->-$$Nest$sfgettimedExitStopped()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$1;->this$0:Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->-$$Nest$fgetstopped(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$1;->this$0:Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->-$$Nest$fgetconnection(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)Landroid/content/ServiceConnection;

    move-result-object v0

    if-eq v0, p0, :cond_0

    goto :goto_0

    .line 99
    :cond_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$1;->this$0:Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;

    const-string v1, "HOST_BIND_CONNECTED"

    invoke-virtual {p1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->-$$Nest$mtrace(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    const/4 v0, 0x1

    .line 100
    invoke-static {p1, v0}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object p1

    .line 101
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$1;->this$0:Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->-$$Nest$fgetreplies(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)Landroid/os/Messenger;

    move-result-object v0

    iput-object v0, p1, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    .line 102
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$1;->this$0:Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;

    invoke-static {v1}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->-$$Nest$fgetsession(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "session"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 103
    :try_start_0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$1;->this$0:Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;

    new-instance v1, Landroid/os/Messenger;

    invoke-direct {v1, p2}, Landroid/os/Messenger;-><init>(Landroid/os/IBinder;)V

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->-$$Nest$fputremote(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;Landroid/os/Messenger;)V

    iget-object p2, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$1;->this$0:Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;

    invoke-static {p2}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->-$$Nest$fgetremote(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)Landroid/os/Messenger;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 104
    :catch_0
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$1;->this$0:Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->-$$Nest$mfailed(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    .line 106
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$1;->this$0:Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->-$$Nest$fgetconnection(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)Landroid/content/ServiceConnection;

    move-result-object p1

    if-ne p1, p0, :cond_0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding$1;->this$0:Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;->-$$Nest$mfailed(Lcom/yefeng/majmax/hookprobe/HostAssistantBinding;)V

    :cond_0
    return-void
.end method
