.class public final Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1$1$visuals$1;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Landroidx/compose/material3/SnackbarVisuals;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1$1;-><init>(Landroidx/compose/material3/SnackbarData;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000#\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001R\u0014\u0010\u0002\u001a\u00020\u0003X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0004\u0010\u0005R\u0014\u0010\u0006\u001a\u0004\u0018\u00010\u0003X\u0096\u0005\u00a2\u0006\u0006\u001a\u0004\u0008\u0007\u0010\u0005R\u0012\u0010\u0008\u001a\u00020\tX\u0096\u0005\u00a2\u0006\u0006\u001a\u0004\u0008\n\u0010\u000bR\u0012\u0010\u000c\u001a\u00020\rX\u0096\u0005\u00a2\u0006\u0006\u001a\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u0010"
    }
    d2 = {
        "com/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1$1$visuals$1",
        "Landroidx/compose/material3/SnackbarVisuals;",
        "message",
        "",
        "getMessage",
        "()Ljava/lang/String;",
        "actionLabel",
        "getActionLabel",
        "duration",
        "Landroidx/compose/material3/SnackbarDuration;",
        "getDuration",
        "()Landroidx/compose/material3/SnackbarDuration;",
        "withDismissAction",
        "",
        "getWithDismissAction",
        "()Z",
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
.field private final synthetic $$delegate_0:Landroidx/compose/material3/SnackbarVisuals;

.field private final message:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroidx/compose/material3/SnackbarData;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V
    .locals 1

    .line 265
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-interface {p1}, Landroidx/compose/material3/SnackbarData;->getVisuals()Landroidx/compose/material3/SnackbarVisuals;

    move-result-object v0

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1$1$visuals$1;->$$delegate_0:Landroidx/compose/material3/SnackbarVisuals;

    .line 266
    invoke-interface {p1}, Landroidx/compose/material3/SnackbarData;->getVisuals()Landroidx/compose/material3/SnackbarVisuals;

    move-result-object p1

    invoke-interface {p1}, Landroidx/compose/material3/SnackbarVisuals;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/ModuleEmbeddingScreenKt;->embeddingNoticeText(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1$1$visuals$1;->message:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getActionLabel()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1$1$visuals$1;->$$delegate_0:Landroidx/compose/material3/SnackbarVisuals;

    invoke-interface {p0}, Landroidx/compose/material3/SnackbarVisuals;->getActionLabel()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getDuration()Landroidx/compose/material3/SnackbarDuration;
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1$1$visuals$1;->$$delegate_0:Landroidx/compose/material3/SnackbarVisuals;

    invoke-interface {p0}, Landroidx/compose/material3/SnackbarVisuals;->getDuration()Landroidx/compose/material3/SnackbarDuration;

    move-result-object p0

    return-object p0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 0

    .line 266
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1$1$visuals$1;->message:Ljava/lang/String;

    return-object p0
.end method

.method public getWithDismissAction()Z
    .locals 0

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$3$1$1$visuals$1;->$$delegate_0:Landroidx/compose/material3/SnackbarVisuals;

    invoke-interface {p0}, Landroidx/compose/material3/SnackbarVisuals;->getWithDismissAction()Z

    move-result p0

    return p0
.end method
