.class public final Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;
.super Ljava/lang/Object;
.source "AssistantDisplayMode.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAssistantDisplayMode.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AssistantDisplayMode.kt\ncom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,198:1\n1#2:199\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0003\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u001e\u0010\r\u001a\u00020\u00052\u0006\u0010\u000e\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012J\u0010\u0010\u0013\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0014\u001a\u00020\u0012J\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0005J\u000e\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u000f\u001a\u00020\u0010J\r\u0010\u0018\u001a\u00020\u0017H\u0000\u00a2\u0006\u0002\u0008\u0019R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u00058F\u00a2\u0006\u0006\u001a\u0004\u0008\u0007\u0010\u0008R\u0013\u0010\t\u001a\u0004\u0018\u00010\n8F\u00a2\u0006\u0006\u001a\u0004\u0008\u000b\u0010\u000c\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;",
        "",
        "<init>",
        "()V",
        "value",
        "Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;",
        "current",
        "getCurrent",
        "()Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;",
        "mode",
        "Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;",
        "getMode",
        "()Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;",
        "start",
        "selection",
        "startedAt",
        "",
        "nonce",
        "",
        "noteOverlayError",
        "error",
        "clearOverlayError",
        "finish",
        "",
        "reset",
        "reset$MajsoulHookProbe_arm64Release",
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

.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;

.field private static volatile value:Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;

    const/16 v0, 0x8

    sput v0, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final clearOverlayError()Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;
    .locals 8

    .line 141
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->value:Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 142
    :cond_0
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;->getOverlayError()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    :cond_1
    const/16 v6, 0xd

    const/4 v7, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    .line 143
    invoke-static/range {v0 .. v7}, Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;->copy$default(Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;Ljava/lang/String;JLjava/lang/String;ILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;

    move-result-object p0

    sput-object p0, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->value:Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;

    return-object p0
.end method

.method public final finish(J)V
    .locals 2

    .line 148
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->value:Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;->getStartedAt()J

    move-result-wide v0

    cmp-long p0, v0, p1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    sput-object p0, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->value:Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;

    :cond_0
    return-void
.end method

.method public final getCurrent()Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;
    .locals 0

    .line 120
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->value:Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;

    return-object p0
.end method

.method public final getMode()Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;
    .locals 0

    .line 123
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->value:Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;->getMode()Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public final noteOverlayError(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;
    .locals 8

    const-string p0, "error"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 134
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->value:Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 135
    :cond_0
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;->getOverlayError()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return-object v0

    :cond_1
    const/16 v6, 0xd

    const/4 v7, 0x0

    const/4 v1, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    move-object v2, p1

    .line 136
    invoke-static/range {v0 .. v7}, Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;->copy$default(Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;Ljava/lang/String;JLjava/lang/String;ILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;

    move-result-object p0

    sput-object p0, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->value:Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;

    return-object p0
.end method

.method public final reset$MajsoulHookProbe_arm64Release()V
    .locals 0

    const/4 p0, 0x0

    .line 153
    sput-object p0, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->value:Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;

    return-void
.end method

.method public final start(Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;JLjava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;
    .locals 6

    const-string p0, "selection"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "nonce"

    invoke-static {p4, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 127
    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    move-wide v3, p2

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;-><init>(Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;Ljava/lang/String;JLjava/lang/String;)V

    .line 128
    sput-object p0, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayRun;->value:Lcom/yefeng/majmax/hookprobe/manager/DisplayRunSnapshot;

    return-object p0
.end method
