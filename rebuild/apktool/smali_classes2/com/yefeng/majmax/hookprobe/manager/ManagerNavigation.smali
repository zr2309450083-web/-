.class public final Lcom/yefeng/majmax/hookprobe/manager/ManagerNavigation;
.super Ljava/lang/Object;
.source "ManagerNavigation.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0001\u00a8\u0006\u0007"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerNavigation;",
        "",
        "<init>",
        "()V",
        "restore",
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;",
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

.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerNavigation;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerNavigation;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerNavigation;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerNavigation;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerNavigation;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final restore(Ljava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;
    .locals 4

    const/4 p0, 0x0

    .line 19
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-nez v0, :cond_9

    const-string v0, "Overview"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_4

    :cond_0
    const/4 v0, 0x1

    .line 20
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    const-string v3, "Assistant"

    invoke-static {p1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto/16 :goto_3

    .line 21
    :cond_1
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "Logs"

    invoke-static {p1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_2

    :cond_2
    const/4 v3, 0x3

    .line 22
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    const-string v3, "Updates"

    invoke-static {p1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    const-string v3, "Settings"

    invoke-static {p1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_1

    :cond_3
    const/4 v3, 0x4

    .line 23
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    const-string v3, "Embed"

    invoke-static {p1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    const-string v3, "Settings/Embed"

    invoke-static {p1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_0

    .line 24
    :cond_4
    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/Destination;->Overview:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    invoke-direct {p1, v0, p0, v2, v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;-><init>(Lcom/yefeng/majmax/hookprobe/manager/Destination;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_5

    .line 23
    :cond_5
    :goto_0
    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;

    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/Destination;->Settings:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    invoke-direct {p1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;-><init>(Lcom/yefeng/majmax/hookprobe/manager/Destination;Z)V

    goto :goto_5

    .line 22
    :cond_6
    :goto_1
    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/Destination;->Settings:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    invoke-direct {p1, v0, p0, v2, v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;-><init>(Lcom/yefeng/majmax/hookprobe/manager/Destination;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_5

    .line 21
    :cond_7
    :goto_2
    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/Destination;->Logs:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    invoke-direct {p1, v0, p0, v2, v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;-><init>(Lcom/yefeng/majmax/hookprobe/manager/Destination;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_5

    .line 20
    :cond_8
    :goto_3
    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/Destination;->Assistant:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    invoke-direct {p1, v0, p0, v2, v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;-><init>(Lcom/yefeng/majmax/hookprobe/manager/Destination;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_5

    .line 19
    :cond_9
    :goto_4
    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/Destination;->Overview:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    invoke-direct {p1, v0, p0, v2, v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerRoute;-><init>(Lcom/yefeng/majmax/hookprobe/manager/Destination;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    :goto_5
    return-object p1
.end method
