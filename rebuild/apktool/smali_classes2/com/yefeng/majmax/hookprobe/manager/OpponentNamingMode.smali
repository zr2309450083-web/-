.class public final enum Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;
.super Ljava/lang/Enum;
.source "OpponentNaming.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\t\u0008\u0080\u0081\u0002\u0018\u0000 \u000b2\u0008\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u000bB\u0011\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007j\u0002\u0008\u0008j\u0002\u0008\tj\u0002\u0008\n\u00a8\u0006\u000c"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;",
        "",
        "wire",
        "",
        "<init>",
        "(Ljava/lang/String;ILjava/lang/String;)V",
        "getWire",
        "()Ljava/lang/String;",
        "NORMAL",
        "ABC",
        "CUSTOM",
        "Companion",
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
.field private static final synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private static final synthetic $VALUES:[Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

.field public static final enum ABC:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

.field public static final enum CUSTOM:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

.field public static final Companion:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode$Companion;

.field public static final enum NORMAL:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;


# instance fields
.field private final wire:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;
    .locals 3

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->NORMAL:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->ABC:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->CUSTOM:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    filled-new-array {v0, v1, v2}, [Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 23
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    const/4 v1, 0x0

    const-string v2, "normal"

    const-string v3, "NORMAL"

    invoke-direct {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->NORMAL:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    .line 31
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    const/4 v1, 0x1

    const-string v2, "abc"

    const-string v3, "ABC"

    invoke-direct {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->ABC:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    .line 34
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    const/4 v1, 0x2

    const-string v2, "custom"

    const-string v3, "CUSTOM"

    invoke-direct {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->CUSTOM:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->$values()[Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->$VALUES:[Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->$ENTRIES:Lkotlin/enums/EnumEntries;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->Companion:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode$Companion;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 21
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->wire:Ljava/lang/String;

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;
    .locals 1

    const-class v0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    .line 56
    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    return-object p0
.end method

.method public static values()[Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;
    .locals 1

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->$VALUES:[Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 56
    check-cast v0, [Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    return-object v0
.end method


# virtual methods
.method public final getWire()Ljava/lang/String;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->wire:Ljava/lang/String;

    return-object p0
.end method
