.class public final Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeState;
.super Ljava/lang/Object;
.source "ManagerTheme.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000cJ\u0016\u0010\r\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u000e\u001a\u00020\u0006R\u0017\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeState;",
        "",
        "<init>",
        "()V",
        "choice",
        "Landroidx/compose/runtime/MutableState;",
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;",
        "getChoice",
        "()Landroidx/compose/runtime/MutableState;",
        "load",
        "",
        "context",
        "Landroid/content/Context;",
        "select",
        "value",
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
.field public static final $stable:I

.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeState;

.field private static final choice:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeState;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeState;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeState;

    .line 57
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->SYSTEM:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-static {v0, v1, v2, v1}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeState;->choice:Landroidx/compose/runtime/MutableState;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getChoice()Landroidx/compose/runtime/MutableState;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;",
            ">;"
        }
    .end annotation

    .line 57
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeState;->choice:Landroidx/compose/runtime/MutableState;

    return-object p0
.end method

.method public final load(Landroid/content/Context;)V
    .locals 1

    const-string p0, "context"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeState;->choice:Landroidx/compose/runtime/MutableState;

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeSettings;

    invoke-virtual {v0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeSettings;->read(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    move-result-object p1

    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final select(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;)V
    .locals 0

    const-string p0, "context"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "value"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 60
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeState;->choice:Landroidx/compose/runtime/MutableState;

    invoke-interface {p0, p2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 61
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeSettings;

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeSettings;->save(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;)V

    return-void
.end method
