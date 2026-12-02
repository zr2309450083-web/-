.class public final enum Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;
.super Ljava/lang/Enum;
.source "ManagerTheme.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice$Companion;,
        Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0008\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0080\u0081\u0002\u0018\u0000 \u00122\u0008\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u0012B\u0011\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000cJ\u000e\u0010\u000e\u001a\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u0010J\u0016\u0010\u0011\u001a\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\r\u001a\u00020\u000cR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007j\u0002\u0008\u0008j\u0002\u0008\tj\u0002\u0008\n\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;",
        "",
        "tag",
        "",
        "<init>",
        "(Ljava/lang/String;ILjava/lang/String;)V",
        "getTag",
        "()Ljava/lang/String;",
        "SYSTEM",
        "LIGHT",
        "DARK",
        "dark",
        "",
        "systemDark",
        "label",
        "language",
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
        "describe",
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

.field private static final synthetic $VALUES:[Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

.field public static final Companion:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice$Companion;

.field public static final enum DARK:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

.field public static final enum LIGHT:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

.field public static final enum SYSTEM:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;


# instance fields
.field private final tag:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;
    .locals 3

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->SYSTEM:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->LIGHT:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->DARK:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    filled-new-array {v0, v1, v2}, [Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 28
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    const/4 v1, 0x0

    const-string v2, "system"

    const-string v3, "SYSTEM"

    invoke-direct {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->SYSTEM:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    const/4 v1, 0x1

    const-string v2, "light"

    const-string v3, "LIGHT"

    invoke-direct {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->LIGHT:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    const/4 v1, 0x2

    const-string v2, "dark"

    const-string v3, "DARK"

    invoke-direct {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->DARK:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->$values()[Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->$VALUES:[Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->$ENTRIES:Lkotlin/enums/EnumEntries;

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->Companion:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice$Companion;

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

    .line 27
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->tag:Ljava/lang/String;

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;
    .locals 1

    const-class v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    .line 46
    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    return-object p0
.end method

.method public static values()[Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;
    .locals 1

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->$VALUES:[Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 46
    check-cast v0, [Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    return-object v0
.end method


# virtual methods
.method public final dark(Z)Z
    .locals 1

    .line 29
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 p1, 0x2

    if-eq p0, p1, :cond_1

    const/4 p1, 0x3

    if-ne p0, p1, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    :cond_1
    const/4 p1, 0x0

    :cond_2
    :goto_0
    return p1
.end method

.method public final describe(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Z)Ljava/lang/String;
    .locals 1

    const-string v0, "language"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->SYSTEM:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    if-ne p0, v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->label(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object p0

    if-eqz p2, :cond_0

    sget-object p2, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->DARK:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    goto :goto_0

    :cond_0
    sget-object p2, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->LIGHT:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    :goto_0
    invoke-virtual {p2, p1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->label(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "\uff08"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\uff09"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 41
    :cond_1
    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->label(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object p0

    :goto_1
    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final label(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;
    .locals 2

    const-string v0, "language"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    .line 37
    const-string p0, "Dark"

    const-string v0, "\u30c0\u30fc\u30af"

    const-string v1, "\u6df1\u8272"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 34
    :cond_0
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 36
    :cond_1
    const-string p0, "Light"

    const-string v0, "\u30e9\u30a4\u30c8"

    const-string v1, "\u6d45\u8272"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 35
    :cond_2
    const-string p0, "Follow system"

    const-string v0, "\u30b7\u30b9\u30c6\u30e0\u306b\u5f93\u3046"

    const-string v1, "\u8ddf\u968f\u7cfb\u7edf"

    invoke-static {p1, v1, p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method
