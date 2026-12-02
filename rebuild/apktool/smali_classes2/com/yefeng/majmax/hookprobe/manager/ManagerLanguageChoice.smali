.class public final enum Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;
.super Ljava/lang/Enum;
.source "ManagerLanguage.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice$Companion;,
        Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u0080\u0081\u0002\u0018\u0000 \u00132\u0008\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u0013B\u0019\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0010J\u000e\u0010\u0011\u001a\u00020\u00102\u0006\u0010\u0012\u001a\u00020\u0010R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0008j\u0002\u0008\nj\u0002\u0008\u000bj\u0002\u0008\u000cj\u0002\u0008\rj\u0002\u0008\u000e\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;",
        "",
        "tag",
        "",
        "label",
        "<init>",
        "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V",
        "getTag",
        "()Ljava/lang/String;",
        "getLabel",
        "SYSTEM",
        "SIMPLIFIED",
        "TRADITIONAL",
        "ENGLISH",
        "JAPANESE",
        "explicitOrNull",
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
        "effective",
        "system",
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

.field private static final synthetic $VALUES:[Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

.field public static final Companion:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice$Companion;

.field public static final enum ENGLISH:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

.field public static final enum JAPANESE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

.field public static final enum SIMPLIFIED:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

.field public static final enum SYSTEM:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

.field public static final enum TRADITIONAL:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;


# instance fields
.field private final label:Ljava/lang/String;

.field private final tag:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;
    .locals 5

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->SYSTEM:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->SIMPLIFIED:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->TRADITIONAL:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    sget-object v3, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->ENGLISH:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    sget-object v4, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->JAPANESE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 48
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    const-string v1, "system"

    const-string v2, "\u8ddf\u968f\u7cfb\u7edf"

    const-string v3, "SYSTEM"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->SYSTEM:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    .line 49
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    const-string v1, "zh-Hans"

    const-string v2, "\u7b80\u4f53\u4e2d\u6587"

    const-string v3, "SIMPLIFIED"

    const/4 v4, 0x1

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->SIMPLIFIED:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    .line 50
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    const-string v1, "zh-Hant"

    const-string v2, "\u7e41\u9ad4\u4e2d\u6587"

    const-string v3, "TRADITIONAL"

    const/4 v4, 0x2

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->TRADITIONAL:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    .line 51
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    const-string v1, "en"

    const-string v2, "English"

    const-string v3, "ENGLISH"

    const/4 v4, 0x3

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->ENGLISH:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    .line 52
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    const-string v1, "ja"

    const-string v2, "\u65e5\u672c\u8a9e"

    const-string v3, "JAPANESE"

    const/4 v4, 0x4

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->JAPANESE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->$values()[Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->$VALUES:[Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->$ENTRIES:Lkotlin/enums/EnumEntries;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->Companion:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice$Companion;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 47
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->tag:Ljava/lang/String;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->label:Ljava/lang/String;

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;
    .locals 1

    const-class v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    .line 124
    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    return-object p0
.end method

.method public static values()[Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;
    .locals 1

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->$VALUES:[Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 124
    check-cast v0, [Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    return-object v0
.end method


# virtual methods
.method public final effective(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;
    .locals 1

    const-string v0, "system"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 65
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->explicitOrNull()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, p0

    :goto_0
    return-object p1
.end method

.method public final explicitOrNull()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;
    .locals 1

    .line 56
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_4

    const/4 v0, 0x2

    if-eq p0, v0, :cond_3

    const/4 v0, 0x3

    if-eq p0, v0, :cond_2

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1

    const/4 v0, 0x5

    if-ne p0, v0, :cond_0

    .line 61
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->JAPANESE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    goto :goto_0

    .line 56
    :cond_0
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 60
    :cond_1
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->ENGLISH:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    goto :goto_0

    .line 59
    :cond_2
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->TRADITIONAL:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    goto :goto_0

    .line 58
    :cond_3
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->SIMPLIFIED:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    goto :goto_0

    :cond_4
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public final getLabel()Ljava/lang/String;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->label:Ljava/lang/String;

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->tag:Ljava/lang/String;

    return-object p0
.end method
