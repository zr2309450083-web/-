.class public final synthetic Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1$$ExternalSyntheticLambda1;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1$$ExternalSyntheticLambda1;->f$1:Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1$$ExternalSyntheticLambda1;->f$0:Landroid/content/Context;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1$$ExternalSyntheticLambda1;->f$1:Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;

    check-cast p1, Ljava/io/File;

    invoke-static {v0, p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ApkUpdates$download$1;->$r8$lambda$-uMbS1swC0Gxi_A15wha0hYGdCg(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ApkRelease;Ljava/io/File;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
