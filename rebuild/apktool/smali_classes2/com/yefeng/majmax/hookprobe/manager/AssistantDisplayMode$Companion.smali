.class public final Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode$Companion;
.super Ljava/lang/Object;
.source "AssistantDisplayMode.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode$Companion;",
        "",
        "<init>",
        "()V",
        "fromWire",
        "Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;",
        "value",
        "",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final fromWire(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;
    .locals 0

    .line 39
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;->OVERLAY:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;->getWire()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;->OVERLAY:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    goto :goto_0

    .line 40
    :cond_0
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;->HOOK:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    :goto_0
    return-object p0
.end method
