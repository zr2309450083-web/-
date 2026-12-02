.class final enum Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;
.super Ljava/lang/Enum;
.source "GameDisplayGate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/GameDisplayGate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "Mode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

.field public static final enum HOOK:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

.field public static final enum OVERLAY:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

.field public static final enum UNKNOWN:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;


# direct methods
.method private static synthetic $values()[Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;
    .locals 3

    .line 42
    sget-object v0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;->UNKNOWN:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    sget-object v1, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;->HOOK:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    sget-object v2, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;->OVERLAY:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    filled-new-array {v0, v1, v2}, [Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 42
    new-instance v0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;->UNKNOWN:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    const-string v1, "HOOK"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;->HOOK:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    const-string v1, "OVERLAY"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;->OVERLAY:Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;->$values()[Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;->$VALUES:[Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 42
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 42
    const-class v0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    return-object p0
.end method

.method public static values()[Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;
    .locals 1

    .line 42
    sget-object v0, Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;->$VALUES:[Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    invoke-virtual {v0}, [Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/yefeng/majmax/hookprobe/GameDisplayGate$Mode;

    return-object v0
.end method
