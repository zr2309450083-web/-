.class public final Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore;
.super Ljava/lang/Object;
.source "AssistantDisplayMode.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAssistantDisplayMode.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AssistantDisplayMode.kt\ncom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,198:1\n1#2:199\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c1\u0002\u0018\u00002\u00020\u0001:\u0001\rB\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u0008\u001a\u0004\u0018\u00010\tJ\u000e\u0010\n\u001a\u00020\t2\u0006\u0010\u000b\u001a\u00020\u000cR\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore;",
        "",
        "<init>",
        "()V",
        "MODE_SOURCE_SERVICE",
        "",
        "MODE_SOURCE_SELECTION",
        "MODE_SOURCE_UNKNOWN",
        "ofService",
        "Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;",
        "snapshot",
        "context",
        "Landroid/content/Context;",
        "Snapshot",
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


# static fields
.field public static final $stable:I = 0x0

.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore;

.field public static final MODE_SOURCE_SELECTION:I = 0x2

.field public static final MODE_SOURCE_SERVICE:I = 0x1

.field public static final MODE_SOURCE_UNKNOWN:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 162
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final ofService()Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;
    .locals 7

    .line 186
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->getCurrent()Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 187
    :cond_0
    new-instance v6, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;->getMode()Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    move-result-object v1

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;->getOverlayReady()Z

    move-result v3

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;->getOverlayError()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;->getNonce()Ljava/lang/String;

    move-result-object v5

    const/4 v2, 0x1

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;-><init>(Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;IZLjava/lang/String;Ljava/lang/String;)V

    return-object v6
.end method

.method public final snapshot(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;
    .locals 6

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 192
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore;->ofService()Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 193
    :cond_0
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore;

    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayModeSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayModeSettings;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayModeSettings;->read(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 194
    :goto_0
    invoke-static {p0}, Lkotlin/Result;->isSuccess-impl(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;

    const/4 v4, 0x0

    const-string v5, ""

    const/4 v2, 0x2

    const/4 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;-><init>(Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;IZLjava/lang/String;Ljava/lang/String;)V

    :cond_1
    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 195
    invoke-static {p0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;->HOOK:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    const/4 v4, 0x0

    const-string v5, ""

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;-><init>(Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;IZLjava/lang/String;Ljava/lang/String;)V

    :goto_1
    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayModeSnapshotStore$Snapshot;

    return-object p0
.end method
