.class public final Lcom/yefeng/majmax/hookprobe/manager/HostWakeActivity;
.super Landroid/app/Activity;
.source "HostWakeActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 17
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 18
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/HostWakeActivity;->getCallingPackage()Ljava/lang/String;

    move-result-object p1

    .line 20
    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/GameClients;->supports(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 22
    :try_start_0
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/HostWakeActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 23
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/HostWakeActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 24
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :catch_0
    :cond_0
    move v0, v1

    .line 27
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "bridge caller="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " accepted="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "MajsoulHostWake"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v0, :cond_1

    .line 30
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsAccess;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsAccess;

    invoke-virtual {v2, p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsAccess;->grantToGame(Landroid/content/Context;Ljava/lang/String;)V

    :cond_1
    if-eqz v0, :cond_2

    const/4 p1, -0x1

    goto :goto_1

    :cond_2
    move p1, v1

    .line 32
    :goto_1
    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/HostWakeActivity;->setResult(I)V

    .line 33
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/HostWakeActivity;->finish()V

    .line 34
    invoke-virtual {p0, v1, v1}, Lcom/yefeng/majmax/hookprobe/manager/HostWakeActivity;->overridePendingTransition(II)V

    return-void
.end method
