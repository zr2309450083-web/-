.class public final enum Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;
.super Ljava/lang/Enum;
.source "ManagerLanguage.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000f\u0008\u0080\u0081\u0002\u0018\u0000 \u00142\u0008\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u0014B!\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0012\u001a\u00020\u00038F\u00a2\u0006\u0006\u001a\u0004\u0008\u0013\u0010\nj\u0002\u0008\u000ej\u0002\u0008\u000fj\u0002\u0008\u0010j\u0002\u0008\u0011\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
        "",
        "tag",
        "",
        "label",
        "locale",
        "Ljava/util/Locale;",
        "<init>",
        "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/util/Locale;)V",
        "getTag",
        "()Ljava/lang/String;",
        "getLabel",
        "getLocale",
        "()Ljava/util/Locale;",
        "SIMPLIFIED",
        "TRADITIONAL",
        "ENGLISH",
        "JAPANESE",
        "appName",
        "getAppName",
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

.field private static final synthetic $VALUES:[Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field public static final Companion:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage$Companion;

.field public static final enum ENGLISH:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field public static final enum JAPANESE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field public static final enum SIMPLIFIED:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field public static final enum TRADITIONAL:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;


# instance fields
.field private final label:Ljava/lang/String;

.field private final locale:Ljava/util/Locale;

.field private final tag:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;
    .locals 4

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->SIMPLIFIED:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->TRADITIONAL:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->ENGLISH:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->JAPANESE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    filled-new-array {v0, v1, v2, v3}, [Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 13

    .line 128
    new-instance v6, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    sget-object v5, Ljava/util/Locale;->SIMPLIFIED_CHINESE:Ljava/util/Locale;

    const-string v0, "SIMPLIFIED_CHINESE"

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "SIMPLIFIED"

    const/4 v2, 0x0

    const-string v3, "zh-Hans"

    const-string v4, "\u7b80\u4f53\u4e2d\u6587"

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/util/Locale;)V

    sput-object v6, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->SIMPLIFIED:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 129
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    sget-object v12, Ljava/util/Locale;->TRADITIONAL_CHINESE:Ljava/util/Locale;

    const-string v1, "TRADITIONAL_CHINESE"

    invoke-static {v12, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "TRADITIONAL"

    const/4 v9, 0x1

    const-string v10, "zh-Hant"

    const-string v11, "\u7e41\u9ad4\u4e2d\u6587"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/util/Locale;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->TRADITIONAL:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 130
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    sget-object v6, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const-string v1, "ENGLISH"

    invoke-static {v6, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "ENGLISH"

    const/4 v3, 0x2

    const-string v4, "en"

    const-string v5, "English"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/util/Locale;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->ENGLISH:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 131
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    sget-object v12, Ljava/util/Locale;->JAPAN:Ljava/util/Locale;

    const-string v1, "JAPAN"

    invoke-static {v12, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "JAPANESE"

    const/4 v9, 0x3

    const-string v10, "ja"

    const-string v11, "\u65e5\u672c\u8a9e"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/util/Locale;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->JAPANESE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->$values()[Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->$VALUES:[Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->$ENTRIES:Lkotlin/enums/EnumEntries;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->Companion:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage$Companion;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/util/Locale;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Locale;",
            ")V"
        }
    .end annotation

    .line 127
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->tag:Ljava/lang/String;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->label:Ljava/lang/String;

    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->locale:Ljava/util/Locale;

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;
    .locals 1

    const-class v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    .line 141
    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    return-object p0
.end method

.method public static values()[Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;
    .locals 1

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->$VALUES:[Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 141
    check-cast v0, [Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    return-object v0
.end method


# virtual methods
.method public final getAppName()Ljava/lang/String;
    .locals 2

    .line 134
    const-string v0, "\u96c0\u9b42 Max Hook"

    const-string v1, "Majsoul Max Hook"

    invoke-static {p0, v0, v1, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getLabel()Ljava/lang/String;
    .locals 0

    .line 127
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->label:Ljava/lang/String;

    return-object p0
.end method

.method public final getLocale()Ljava/util/Locale;
    .locals 0

    .line 127
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->locale:Ljava/util/Locale;

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    .line 127
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->tag:Ljava/lang/String;

    return-object p0
.end method
