.class public final Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode$Companion;
.super Ljava/lang/Object;
.source "OpponentNaming.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nOpponentNaming.kt\nKotlin\n*S Kotlin\n*F\n+ 1 OpponentNaming.kt\ncom/yefeng/majmax/hookprobe/manager/OpponentNamingMode$Companion\n+ 2 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n*L\n1#1,246:1\n434#2:247\n507#2,5:248\n*S KotlinDebug\n*F\n+ 1 OpponentNaming.kt\ncom/yefeng/majmax/hookprobe/manager/OpponentNamingMode$Companion\n*L\n47#1:247\n47#1:248,5\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode$Companion;",
        "",
        "<init>",
        "()V",
        "fromWire",
        "Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;",
        "value",
        "",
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

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final fromWire(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;
    .locals 4

    if-nez p1, :cond_0

    .line 46
    const-string p1, ""

    .line 247
    :cond_0
    check-cast p1, Ljava/lang/CharSequence;

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    check-cast p0, Ljava/lang/Appendable;

    .line 248
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 249
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    .line 47
    invoke-static {v2}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 250
    invoke-interface {p0, v2}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 252
    :cond_2
    check-cast p0, Ljava/lang/StringBuilder;

    .line 247
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "toString(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v0, "ROOT"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "toLowerCase(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 49
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p1

    sparse-switch p1, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    const-string p1, "abcnames"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_1

    :sswitch_1
    const-string p1, "anon"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_1

    :sswitch_2
    const-string p1, "abc"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_1

    :sswitch_3
    const-string p1, "anonymized"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_1

    :sswitch_4
    const-string p1, "anonymizeabc"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_1

    :sswitch_5
    const-string p1, "custom"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_1

    :sswitch_6
    const-string p1, "customnames"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_1

    .line 51
    :cond_3
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->CUSTOM:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    goto :goto_2

    .line 49
    :sswitch_7
    const-string p1, "anonymize"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_1

    .line 50
    :cond_4
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->ABC:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    goto :goto_2

    .line 52
    :goto_1
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->NORMAL:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    :goto_2
    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x7ceba18c -> :sswitch_7
        -0x69283589 -> :sswitch_6
        -0x5069748f -> :sswitch_5
        -0x20a2ea92 -> :sswitch_4
        -0x20888f90 -> :sswitch_3
        0x17862 -> :sswitch_2
        0x2dc2cc -> :sswitch_1
        0x4ba04c26 -> :sswitch_0
    .end sparse-switch
.end method
