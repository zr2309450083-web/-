.class public final Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;
.super Ljava/lang/Object;
.source "InGameLocalizer.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$Align;,
        Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer$State;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nInGameLocalizer.kt\nKotlin\n*S Kotlin\n*F\n+ 1 InGameLocalizer.kt\ncom/yefeng/majmax/hookprobe/helper/InGameLocalizer\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,169:1\n1#2:170\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\u0008\u00c1\u0002\u0018\u00002\u00020\u0001:\u0002 !B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u0005H\u0007J\u0008\u0010\n\u001a\u00020\u0005H\u0007J\u0010\u0010\u000b\u001a\u00020\u00052\u0006\u0010\u000c\u001a\u00020\rH\u0007J\u0012\u0010\u000e\u001a\u00020\u000f2\u0008\u0008\u0002\u0010\u0010\u001a\u00020\u000fH\u0007J\u0010\u0010\u0011\u001a\u00020\u000f2\u0006\u0010\u0012\u001a\u00020\u0013H\u0007J\u0012\u0010\u0014\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0012\u001a\u00020\u0013H\u0007J\u0018\u0010\u0015\u001a\u00020\u00052\u0006\u0010\u0016\u001a\u00020\u000f2\u0006\u0010\u0017\u001a\u00020\u0005H\u0007J+\u0010\u0018\u001a\u00020\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u001b2\u0006\u0010\u001c\u001a\u00020\u001d2\n\u0008\u0002\u0010\u001e\u001a\u0004\u0018\u00010\u001dH\u0007\u00a2\u0006\u0002\u0010\u001fR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\""
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;",
        "",
        "<init>",
        "()V",
        "gameTag",
        "",
        "explicitTag",
        "acceptGameLanguageRecord",
        "",
        "record",
        "explicitLanguageTag",
        "replyTag",
        "reply",
        "Landroid/os/Bundle;",
        "gameLanguage",
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
        "fallback",
        "currentLanguage",
        "context",
        "Landroid/content/Context;",
        "currentTag",
        "t",
        "language",
        "zh",
        "layout",
        "",
        "view",
        "Landroid/widget/TextView;",
        "wrapLines",
        "",
        "align",
        "(Landroid/widget/TextView;ILjava/lang/Integer;)V",
        "State",
        "Align",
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

.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;

.field private static volatile explicitTag:Ljava/lang/String;

.field private static volatile gameTag:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->INSTANCE:Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;

    .line 22
    const-string v0, ""

    sput-object v0, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->gameTag:Ljava/lang/String;

    .line 23
    sput-object v0, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->explicitTag:Ljava/lang/String;

    const/16 v0, 0x8

    sput v0, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final acceptGameLanguageRecord(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "record"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    const-string v0, "{\"majmax.gameLanguage\":\"zh-Hant\"}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_1

    .line 30
    :cond_0
    const-string p0, "zh-Hant"

    goto :goto_0

    .line 28
    :sswitch_1
    const-string v0, "{\"majmax.gameLanguage\":\"zh-Hans\"}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_1

    .line 29
    :cond_1
    const-string p0, "zh-Hans"

    goto :goto_0

    .line 28
    :sswitch_2
    const-string v0, "{\"majmax.gameLanguage\":\"ja\"}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_1

    .line 32
    :cond_2
    const-string p0, "ja"

    goto :goto_0

    .line 28
    :sswitch_3
    const-string v0, "{\"majmax.gameLanguage\":\"en\"}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_1

    .line 31
    :cond_3
    const-string p0, "en"

    .line 35
    :goto_0
    sput-object p0, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->gameTag:Ljava/lang/String;

    const/4 p0, 0x1

    return p0

    :goto_1
    const/4 p0, 0x0

    return p0

    :sswitch_data_0
    .sparse-switch
        -0x4bc51135 -> :sswitch_3
        -0x4bc2fc27 -> :sswitch_2
        0x725f5d1 -> :sswitch_1
        0x725f992 -> :sswitch_0
    .end sparse-switch
.end method

.method public static final currentLanguage(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 109
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 110
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageSettings;

    invoke-virtual {v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageSettings;->readChoice(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    move-result-object p0

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;->current()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->effective(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object p0

    .line 109
    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 111
    :goto_0
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->SIMPLIFIED:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-static {p0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move-object p0, v0

    :cond_0
    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    return-object p0
.end method

.method public static final currentTag(Landroid/content/Context;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 121
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 122
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageSettings;

    invoke-virtual {v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageSettings;->readChoice(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    move-result-object p0

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;->current()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->effective(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object p0

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->getTag()Ljava/lang/String;

    move-result-object p0

    .line 121
    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 123
    :goto_0
    invoke-static {p0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    :cond_0
    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public static final explicitLanguageTag()Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 41
    sget-object v0, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->explicitTag:Ljava/lang/String;

    return-object v0
.end method

.method public static final gameLanguage(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "fallback"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 62
    sget-object v0, Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;->INSTANCE:Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;

    sget-object v1, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->explicitTag:Ljava/lang/String;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_0

    sget-object v1, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->gameTag:Ljava/lang/String;

    :cond_0
    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1, p0}, Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;->languageOf(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic gameLanguage$default(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;ILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;
    .locals 0

    and-int/lit8 p1, p1, 0x1

    if-eqz p1, :cond_0

    .line 61
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->SIMPLIFIED:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 60
    :cond_0
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->gameLanguage(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object p0

    return-object p0
.end method

.method public static final layout(Landroid/widget/TextView;I)V
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x4

    invoke-static {p0, p1, v0, v1, v0}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout$default(Landroid/widget/TextView;ILjava/lang/Integer;ILjava/lang/Object;)V

    return-void
.end method

.method public static final layout(Landroid/widget/TextView;ILjava/lang/Integer;)V
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    if-nez p0, :cond_0

    return-void

    :cond_0
    if-eqz p2, :cond_1

    .line 156
    invoke-virtual {p0}, Landroid/widget/TextView;->getGravity()I

    move-result v0

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v0, v1, :cond_1

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setGravity(I)V

    :cond_1
    const/4 p2, 0x0

    const/4 v0, 0x1

    if-gt p1, v0, :cond_5

    .line 158
    invoke-virtual {p0}, Landroid/widget/TextView;->isSingleLine()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 159
    :cond_2
    invoke-virtual {p0}, Landroid/widget/TextView;->getEllipsize()Landroid/text/TextUtils$TruncateAt;

    move-result-object p1

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    if-eq p1, v1, :cond_3

    move p2, v0

    .line 160
    :cond_3
    invoke-virtual {p0}, Landroid/widget/TextView;->getMaxLines()I

    move-result p1

    if-eq p1, v0, :cond_4

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    :cond_4
    if-eqz p2, :cond_8

    .line 161
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    goto :goto_0

    .line 163
    :cond_5
    invoke-virtual {p0}, Landroid/widget/TextView;->isSingleLine()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 164
    :cond_6
    invoke-virtual {p0}, Landroid/widget/TextView;->getMaxLines()I

    move-result p2

    if-eq p2, p1, :cond_7

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 165
    :cond_7
    invoke-virtual {p0}, Landroid/widget/TextView;->getEllipsize()Landroid/text/TextUtils$TruncateAt;

    move-result-object p1

    if-eqz p1, :cond_8

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    :cond_8
    :goto_0
    return-void
.end method

.method public static synthetic layout$default(Landroid/widget/TextView;ILjava/lang/Integer;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x4

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 152
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->layout(Landroid/widget/TextView;ILjava/lang/Integer;)V

    return-void
.end method

.method public static final replyTag(Landroid/os/Bundle;)Ljava/lang/String;
    .locals 4
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "reply"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    const-string v0, "uiLanguage"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    if-nez v0, :cond_0

    move-object v0, v1

    .line 47
    :cond_0
    const-string v2, "uiLanguageChoice"

    invoke-virtual {p0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_5

    .line 49
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/16 v3, 0xca9

    if-eq v2, v3, :cond_2

    const/16 v3, 0xd37

    if-eq v2, v3, :cond_1

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const-string v2, "zh-Hant"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_0

    :pswitch_1
    const-string v2, "zh-Hans"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_0

    :cond_1
    const-string v2, "ja"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_0

    :cond_2
    const-string v2, "en"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    :cond_3
    move-object v1, p0

    :cond_4
    :goto_0
    sput-object v1, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->explicitTag:Ljava/lang/String;

    goto :goto_1

    .line 53
    :cond_5
    move-object p0, v0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_6

    .line 55
    sput-object v0, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->explicitTag:Ljava/lang/String;

    .line 57
    :cond_6
    :goto_1
    sget-object p0, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->explicitTag:Ljava/lang/String;

    check-cast p0, Ljava/lang/CharSequence;

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_8

    sget-object p0, Lcom/yefeng/majmax/hookprobe/helper/InGameLocalizer;->gameTag:Ljava/lang/String;

    check-cast p0, Ljava/lang/CharSequence;

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_7

    goto :goto_2

    :cond_7
    move-object v0, p0

    :goto_2
    move-object p0, v0

    check-cast p0, Ljava/lang/String;

    :cond_8
    check-cast p0, Ljava/lang/String;

    return-object p0

    :pswitch_data_0
    .packed-switch -0x16336c23
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static final t(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "language"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "zh"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 138
    sget-object v0, Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;->INSTANCE:Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;

    invoke-virtual {v0, p1, p0}, Lcom/yefeng/majmax/hookprobe/helper/GameMenuText;->text(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
