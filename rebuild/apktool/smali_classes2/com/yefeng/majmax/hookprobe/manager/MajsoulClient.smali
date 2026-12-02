.class public final enum Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;
.super Ljava/lang/Enum;
.source "MajsoulLauncher.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0000\u0008\u0080\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B)\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u000e\u0010\u000e\u001a\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u0010R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u000e\u0010\u0004\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000j\u0002\u0008\u000bj\u0002\u0008\u000cj\u0002\u0008\r\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;",
        "",
        "packageName",
        "",
        "zh",
        "en",
        "ja",
        "<init>",
        "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
        "getPackageName",
        "()Ljava/lang/String;",
        "CHINA",
        "GLOBAL",
        "JAPAN",
        "label",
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

.field private static final synthetic $VALUES:[Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;

.field public static final enum CHINA:Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;

.field public static final enum GLOBAL:Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;

.field public static final enum JAPAN:Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;


# instance fields
.field private final en:Ljava/lang/String;

.field private final ja:Ljava/lang/String;

.field private final packageName:Ljava/lang/String;

.field private final zh:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;
    .locals 3

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;->CHINA:Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;->GLOBAL:Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;

    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;->JAPAN:Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;

    filled-new-array {v0, v1, v2}, [Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 15

    .line 36
    new-instance v7, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;

    const-string v5, "China"

    const-string v6, "\u4e2d\u56fd\u7248"

    const-string v1, "CHINA"

    const/4 v2, 0x0

    const-string v3, "com.soulgamechst.majsoul"

    const-string v4, "\u56fd\u670d"

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v7, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;->CHINA:Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;

    .line 37
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;

    const-string v13, "Global"

    const-string v14, "\u30b0\u30ed\u30fc\u30d0\u30eb\u7248"

    const-string v9, "GLOBAL"

    const/4 v10, 0x1

    const-string v11, "com.YoStarEN.MahjongSoul"

    const-string v12, "\u56fd\u9645\u670d"

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;->GLOBAL:Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;

    .line 38
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;

    const-string v6, "Japan"

    const-string v7, "\u65e5\u672c\u7248"

    const-string v2, "JAPAN"

    const/4 v3, 0x2

    const-string v4, "com.YoStarJP.MajSoul"

    const-string v5, "\u65e5\u670d"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;->JAPAN:Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;->$values()[Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;->$VALUES:[Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 30
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 31
    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;->packageName:Ljava/lang/String;

    .line 32
    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;->zh:Ljava/lang/String;

    .line 33
    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;->en:Ljava/lang/String;

    .line 34
    iput-object p6, p0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;->ja:Ljava/lang/String;

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;
    .locals 1

    const-class v0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    .line 41
    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;

    return-object p0
.end method

.method public static values()[Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;
    .locals 1

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;->$VALUES:[Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 41
    check-cast v0, [Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;

    return-object v0
.end method


# virtual methods
.method public final getPackageName()Ljava/lang/String;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;->packageName:Ljava/lang/String;

    return-object p0
.end method

.method public final label(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;
    .locals 2

    const-string v0, "language"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;->zh:Ljava/lang/String;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;->en:Ljava/lang/String;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/MajsoulClient;->ja:Ljava/lang/String;

    invoke-static {p1, v0, v1, p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
