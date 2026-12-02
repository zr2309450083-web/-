.class public final enum Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;
.super Ljava/lang/Enum;
.source "ModuleEmbedding.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0011\u0008\u0080\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006j\u0002\u0008\u0007j\u0002\u0008\u0008j\u0002\u0008\tj\u0002\u0008\nj\u0002\u0008\u000bj\u0002\u0008\u000cj\u0002\u0008\rj\u0002\u0008\u000ej\u0002\u0008\u000fj\u0002\u0008\u0010j\u0002\u0008\u0011\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;",
        "",
        "<init>",
        "(Ljava/lang/String;I)V",
        "IDLE",
        "CHECKING",
        "EXTRACTING",
        "READING",
        "SIGNING",
        "REWRITING",
        "INJECTING",
        "EMBEDDING",
        "UPDATING",
        "WRITING",
        "VERIFYING",
        "SAVING",
        "INSTALLING",
        "DONE",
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

.field private static final synthetic $VALUES:[Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

.field public static final enum CHECKING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

.field public static final enum DONE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

.field public static final enum EMBEDDING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

.field public static final enum EXTRACTING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

.field public static final enum IDLE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

.field public static final enum INJECTING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

.field public static final enum INSTALLING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

.field public static final enum READING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

.field public static final enum REWRITING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

.field public static final enum SAVING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

.field public static final enum SIGNING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

.field public static final enum UPDATING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

.field public static final enum VERIFYING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

.field public static final enum WRITING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;


# direct methods
.method private static final synthetic $values()[Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;
    .locals 14

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->IDLE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->CHECKING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->EXTRACTING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->READING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    sget-object v4, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->SIGNING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    sget-object v5, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->REWRITING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    sget-object v6, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->INJECTING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    sget-object v7, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->EMBEDDING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    sget-object v8, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->UPDATING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    sget-object v9, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->WRITING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    sget-object v10, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->VERIFYING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    sget-object v11, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->SAVING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    sget-object v12, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->INSTALLING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    sget-object v13, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->DONE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    filled-new-array/range {v0 .. v13}, [Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 66
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    const-string v1, "IDLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->IDLE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    const-string v1, "CHECKING"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->CHECKING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    const-string v1, "EXTRACTING"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->EXTRACTING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    const-string v1, "READING"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->READING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    const-string v1, "SIGNING"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->SIGNING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    const-string v1, "REWRITING"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->REWRITING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    const-string v1, "INJECTING"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->INJECTING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    const-string v1, "EMBEDDING"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->EMBEDDING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    const-string v1, "UPDATING"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->UPDATING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    const-string v1, "WRITING"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->WRITING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    const-string v1, "VERIFYING"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->VERIFYING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    const-string v1, "SAVING"

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->SAVING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    const-string v1, "INSTALLING"

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->INSTALLING:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    const-string v1, "DONE"

    const/16 v2, 0xd

    invoke-direct {v0, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->DONE:Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->$values()[Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->$VALUES:[Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 65
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;
    .locals 1

    const-class v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    .line 67
    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    return-object p0
.end method

.method public static values()[Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;
    .locals 1

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;->$VALUES:[Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 67
    check-cast v0, [Lcom/yefeng/majmax/hookprobe/manager/EmbeddingPhase;

    return-object v0
.end method
