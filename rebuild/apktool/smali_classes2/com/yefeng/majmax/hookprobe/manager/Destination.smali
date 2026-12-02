.class public final enum Lcom/yefeng/majmax/hookprobe/manager/Destination;
.super Ljava/lang/Enum;
.source "ManagerNavigation.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/yefeng/majmax/hookprobe/manager/Destination;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0000\u0008\u0080\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B!\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u000e\u0010\u0010\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u0012R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\tj\u0002\u0008\u000cj\u0002\u0008\rj\u0002\u0008\u000ej\u0002\u0008\u000f\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/Destination;",
        "",
        "zh",
        "",
        "en",
        "ja",
        "<init>",
        "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
        "getZh",
        "()Ljava/lang/String;",
        "getEn",
        "getJa",
        "Overview",
        "Assistant",
        "Logs",
        "Settings",
        "title",
        "language",
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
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

.field private static final synthetic $VALUES:[Lcom/yefeng/majmax/hookprobe/manager/Destination;

.field public static final enum Assistant:Lcom/yefeng/majmax/hookprobe/manager/Destination;

.field public static final enum Logs:Lcom/yefeng/majmax/hookprobe/manager/Destination;

.field public static final enum Overview:Lcom/yefeng/majmax/hookprobe/manager/Destination;

.field public static final enum Settings:Lcom/yefeng/majmax/hookprobe/manager/Destination;


# instance fields
.field private final en:Ljava/lang/String;

.field private final ja:Ljava/lang/String;

.field private final zh:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/yefeng/majmax/hookprobe/manager/Destination;
    .locals 4

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/Destination;->Overview:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/Destination;->Assistant:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/Destination;->Logs:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/Destination;->Settings:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    filled-new-array {v0, v1, v2, v3}, [Lcom/yefeng/majmax/hookprobe/manager/Destination;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 13

    .line 4
    new-instance v6, Lcom/yefeng/majmax/hookprobe/manager/Destination;

    const-string v4, "Overview"

    const-string v5, "\u6982\u8981"

    const-string v1, "Overview"

    const/4 v2, 0x0

    const-string v3, "\u6982\u89c8"

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/Destination;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v6, Lcom/yefeng/majmax/hookprobe/manager/Destination;->Overview:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    .line 5
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/Destination;

    const-string v11, "Assistant"

    const-string v12, "\u30a2\u30b7\u30b9\u30c8"

    const-string v8, "Assistant"

    const/4 v9, 0x1

    const-string v10, "\u52a9\u624b"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/yefeng/majmax/hookprobe/manager/Destination;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/Destination;->Assistant:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    .line 6
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/Destination;

    const-string v5, "Logs"

    const-string v6, "\u30ed\u30b0"

    const-string v2, "Logs"

    const/4 v3, 0x2

    const-string v4, "\u65e5\u5fd7"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/Destination;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/Destination;->Logs:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    .line 7
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/Destination;

    const-string v11, "Settings"

    const-string v12, "\u8a2d\u5b9a"

    const-string v8, "Settings"

    const/4 v9, 0x3

    const-string v10, "\u8bbe\u7f6e"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/yefeng/majmax/hookprobe/manager/Destination;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/Destination;->Settings:Lcom/yefeng/majmax/hookprobe/manager/Destination;

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/Destination;->$values()[Lcom/yefeng/majmax/hookprobe/manager/Destination;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/Destination;->$VALUES:[Lcom/yefeng/majmax/hookprobe/manager/Destination;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/Destination;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 3
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/Destination;->zh:Ljava/lang/String;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/Destination;->en:Ljava/lang/String;

    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/Destination;->ja:Ljava/lang/String;

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/yefeng/majmax/hookprobe/manager/Destination;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/Destination;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/Destination;
    .locals 1

    const-class v0, Lcom/yefeng/majmax/hookprobe/manager/Destination;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    .line 10
    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/Destination;

    return-object p0
.end method

.method public static values()[Lcom/yefeng/majmax/hookprobe/manager/Destination;
    .locals 1

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/Destination;->$VALUES:[Lcom/yefeng/majmax/hookprobe/manager/Destination;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 10
    check-cast v0, [Lcom/yefeng/majmax/hookprobe/manager/Destination;

    return-object v0
.end method


# virtual methods
.method public final getEn()Ljava/lang/String;
    .locals 0

    .line 3
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/Destination;->en:Ljava/lang/String;

    return-object p0
.end method

.method public final getJa()Ljava/lang/String;
    .locals 0

    .line 3
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/Destination;->ja:Ljava/lang/String;

    return-object p0
.end method

.method public final getZh()Ljava/lang/String;
    .locals 0

    .line 3
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/Destination;->zh:Ljava/lang/String;

    return-object p0
.end method

.method public final title(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;
    .locals 2

    const-string v0, "language"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/Destination;->zh:Ljava/lang/String;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/Destination;->en:Ljava/lang/String;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/Destination;->ja:Ljava/lang/String;

    invoke-static {p1, v0, v1, p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
