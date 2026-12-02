.class public final Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice$Companion;
.super Ljava/lang/Object;
.source "ManagerLanguage.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice$Companion$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nManagerLanguage.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ManagerLanguage.kt\ncom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice$Companion\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,731:1\n1755#2,3:732\n1755#2,3:735\n*S KotlinDebug\n*F\n+ 1 ManagerLanguage.kt\ncom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice$Companion\n*L\n102#1:732,3\n103#1:735,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007J\u0010\u0010\u0008\u001a\u00020\u00052\u0006\u0010\t\u001a\u00020\u0007H\u0002J\u0010\u0010\n\u001a\u00020\u000b2\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007J\u0010\u0010\u000c\u001a\u00020\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007J\u000e\u0010\r\u001a\u00020\u00052\u0006\u0010\u000e\u001a\u00020\u000f\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice$Companion;",
        "",
        "<init>",
        "()V",
        "fromTag",
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;",
        "raw",
        "",
        "zhChoiceOf",
        "value",
        "isTraditionalTag",
        "",
        "fromStored",
        "of",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice$Companion;-><init>()V

    return-void
.end method

.method private final zhChoiceOf(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;
    .locals 6

    .line 101
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const/4 p0, 0x1

    new-array v1, p0, [C

    const/16 p1, 0x2d

    const/4 v2, 0x0

    aput-char p1, v1, v2

    const/4 v4, 0x6

    const/4 v5, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 102
    move-object v0, p1

    check-cast v0, Ljava/lang/Iterable;

    .line 732
    instance-of v1, v0, Ljava/util/Collection;

    if-eqz v1, :cond_0

    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 733
    :cond_0
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 102
    const-string v4, "hant"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->TRADITIONAL:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    return-object p0

    :cond_2
    :goto_0
    if-eqz v1, :cond_3

    .line 735
    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_1

    .line 736
    :cond_3
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 103
    const-string v2, "hans"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->SIMPLIFIED:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    return-object p0

    .line 104
    :cond_5
    :goto_1
    invoke-static {p1, p0}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_a

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p1

    const/16 v0, 0xd03

    if-eq p1, v0, :cond_8

    const/16 v0, 0xda2

    if-eq p1, v0, :cond_7

    const/16 v0, 0xe83

    if-eq p1, v0, :cond_6

    goto :goto_2

    :cond_6
    const-string p1, "tw"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9

    goto :goto_2

    :cond_7
    const-string p1, "mo"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9

    goto :goto_2

    :cond_8
    const-string p1, "hk"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    .line 105
    :cond_9
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->TRADITIONAL:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    goto :goto_3

    .line 106
    :cond_a
    :goto_2
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->SIMPLIFIED:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    :goto_3
    return-object p0
.end method


# virtual methods
.method public final fromStored(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;
    .locals 0

    .line 114
    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice$Companion;->fromTag(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    move-result-object p0

    return-object p0
.end method

.method public final fromTag(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;
    .locals 7

    if-eqz p1, :cond_9

    .line 83
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_9

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string p1, "toLowerCase(...)"

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v1, :cond_9

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/16 v2, 0x5f

    const/16 v3, 0x2d

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_2

    .line 84
    :cond_0
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_1

    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->SYSTEM:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    return-object p0

    .line 85
    :cond_1
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->SYSTEM:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->getTag()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->SYSTEM:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    return-object p0

    :cond_2
    const/16 v0, 0x2d

    const/4 v1, 0x2

    const/4 v2, 0x0

    .line 86
    invoke-static {p1, v0, v2, v1, v2}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/16 v2, 0xca9

    if-eq v1, v2, :cond_6

    const/16 v2, 0xd37

    if-eq v1, v2, :cond_4

    const/16 v2, 0xf2e

    if-eq v1, v2, :cond_3

    goto :goto_0

    :cond_3
    const-string v1, "zh"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 87
    invoke-direct {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice$Companion;->zhChoiceOf(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    move-result-object p0

    goto :goto_1

    .line 86
    :cond_4
    const-string p0, "ja"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto :goto_0

    .line 89
    :cond_5
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->JAPANESE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    goto :goto_1

    .line 86
    :cond_6
    const-string p0, "en"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8

    .line 90
    :cond_7
    :goto_0
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->SYSTEM:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    goto :goto_1

    .line 88
    :cond_8
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->ENGLISH:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    :goto_1
    return-object p0

    .line 83
    :cond_9
    :goto_2
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->SYSTEM:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    return-object p0
.end method

.method public final isTraditionalTag(Ljava/lang/String;)Z
    .locals 0

    .line 111
    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice$Companion;->fromTag(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    move-result-object p0

    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->TRADITIONAL:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final of(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;
    .locals 0

    const-string p0, "language"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 117
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice$Companion$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x1

    if-eq p0, p1, :cond_3

    const/4 p1, 0x2

    if-eq p0, p1, :cond_2

    const/4 p1, 0x3

    if-eq p0, p1, :cond_1

    const/4 p1, 0x4

    if-ne p0, p1, :cond_0

    .line 121
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->JAPANESE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    goto :goto_0

    .line 117
    :cond_0
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 120
    :cond_1
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->ENGLISH:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    goto :goto_0

    .line 119
    :cond_2
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->TRADITIONAL:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    goto :goto_0

    .line 118
    :cond_3
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->SIMPLIFIED:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    :goto_0
    return-object p0
.end method
