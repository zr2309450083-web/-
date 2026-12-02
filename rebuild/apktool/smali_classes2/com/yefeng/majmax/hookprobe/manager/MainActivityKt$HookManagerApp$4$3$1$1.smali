.class public final Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1$1;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Landroidx/compose/material3/SnackbarData;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1;->invoke(Landroidx/compose/material3/SnackbarData;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0002*\u0002\u0000\u0003\u0008\n\u0018\u00002\u00020\u0001J\t\u0010\u0007\u001a\u00020\u0008H\u0096\u0001J\t\u0010\t\u001a\u00020\u0008H\u0096\u0001R\u0016\u0010\u0002\u001a\u00020\u0003X\u0096\u0004\u00a2\u0006\n\n\u0002\u0010\u0006\u001a\u0004\u0008\u0004\u0010\u0005\u00a8\u0006\n"
    }
    d2 = {
        "com/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1$1",
        "Landroidx/compose/material3/SnackbarData;",
        "visuals",
        "com/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1$1$visuals$1",
        "getVisuals",
        "()Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1$1$visuals$1;",
        "Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1$1$visuals$1;",
        "dismiss",
        "",
        "performAction",
        "MajsoulHookProbe_arm64Release"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final synthetic $$delegate_0:Landroidx/compose/material3/SnackbarData;

.field private final visuals:Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1$1$visuals$1;


# direct methods
.method constructor <init>(Landroidx/compose/material3/SnackbarData;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V
    .locals 1

    .line 264
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1$1;->$$delegate_0:Landroidx/compose/material3/SnackbarData;

    .line 265
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1$1$visuals$1;

    invoke-direct {v0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1$1$visuals$1;-><init>(Landroidx/compose/material3/SnackbarData;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1$1;->visuals:Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1$1$visuals$1;

    return-void
.end method


# virtual methods
.method public dismiss()V
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1$1;->$$delegate_0:Landroidx/compose/material3/SnackbarData;

    invoke-interface {p0}, Landroidx/compose/material3/SnackbarData;->dismiss()V

    return-void
.end method

.method public bridge synthetic getVisuals()Landroidx/compose/material3/SnackbarVisuals;
    .locals 0

    .line 264
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1$1;->getVisuals()Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1$1$visuals$1;

    move-result-object p0

    check-cast p0, Landroidx/compose/material3/SnackbarVisuals;

    return-object p0
.end method

.method public getVisuals()Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1$1$visuals$1;
    .locals 0

    .line 265
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1$1;->visuals:Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1$1$visuals$1;

    return-object p0
.end method

.method public performAction()V
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1$1;->$$delegate_0:Landroidx/compose/material3/SnackbarData;

    invoke-interface {p0}, Landroidx/compose/material3/SnackbarData;->performAction()V

    return-void
.end method
