.class public final Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings;
.super Ljava/lang/Object;
.source "OpponentNaming.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nOpponentNaming.kt\nKotlin\n*S Kotlin\n*F\n+ 1 OpponentNaming.kt\ncom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings\n+ 2 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,246:1\n434#2:247\n507#2,5:248\n1557#3:253\n1628#3,3:254\n1863#3,2:257\n*S KotlinDebug\n*F\n+ 1 OpponentNaming.kt\ncom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings\n*L\n192#1:247\n192#1:248,5\n206#1:253\n206#1:254,3\n220#1:257,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u000c\u001a\u00020\u00082\u0008\u0010\r\u001a\u0004\u0018\u00010\u0008J\u000e\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0011J\u0016\u0010\u0012\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0013\u001a\u00020\u000fJ9\u0010\u0014\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u00082\u000e\u0010\u0016\u001a\n\u0012\u0004\u0012\u00020\u0008\u0018\u00010\u00172\n\u0008\u0002\u0010\u0018\u001a\u0004\u0018\u00010\u0019\u00a2\u0006\u0002\u0010\u001aR\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0008X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0008X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0008X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings;",
        "",
        "<init>",
        "()V",
        "SLOTS",
        "",
        "MAX_NAME_CHARS",
        "PREFS",
        "",
        "KEY_MODE",
        "KEY_NAMES",
        "KEY_FORCE_REFRESH",
        "normalizeName",
        "raw",
        "read",
        "Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;",
        "context",
        "Landroid/content/Context;",
        "save",
        "naming",
        "applyPatch",
        "mode",
        "names",
        "",
        "forceRefresh",
        "",
        "(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/lang/Boolean;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;",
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
.field public static final $stable:I = 0x0

.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings;

.field private static final KEY_FORCE_REFRESH:Ljava/lang/String; = "force_refresh"

.field private static final KEY_MODE:Ljava/lang/String; = "mode"

.field private static final KEY_NAMES:Ljava/lang/String; = "names"

.field public static final MAX_NAME_CHARS:I = 0x40

.field private static final PREFS:Ljava/lang/String; = "opponent-naming"

.field public static final SLOTS:I = 0x3


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 178
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic applyPatch$default(Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/lang/Boolean;ILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;
    .locals 0

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    .line 236
    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings;->applyPatch(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/lang/Boolean;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final applyPatch(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/lang/Boolean;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Boolean;",
            ")",
            "Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 237
    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings;->read(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    move-result-object v0

    .line 238
    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    if-nez p2, :cond_0

    .line 239
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->getMode()Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    move-result-object p2

    goto :goto_0

    :cond_0
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->Companion:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode$Companion;

    invoke-virtual {v2, p2}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode$Companion;->fromWire(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    move-result-object p2

    :goto_0
    if-nez p3, :cond_1

    .line 240
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->getNames()Ljava/util/List;

    move-result-object p3

    :cond_1
    if-eqz p4, :cond_2

    .line 241
    invoke-virtual {p4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p4

    goto :goto_1

    :cond_2
    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->getForceRefresh()Z

    move-result p4

    .line 238
    :goto_1
    invoke-direct {v1, p2, p3, p4}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;-><init>(Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;Ljava/util/List;Z)V

    .line 243
    invoke-virtual {p0, p1, v1}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings;->save(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    move-result-object p0

    return-object p0
.end method

.method public final normalizeName(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    if-nez p1, :cond_0

    .line 192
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

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    .line 249
    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    .line 192
    invoke-static {v3}, Ljava/lang/Character;->isISOControl(C)Z

    move-result v4

    if-nez v4, :cond_1

    .line 250
    invoke-interface {p0, v3}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 252
    :cond_2
    check-cast p0, Ljava/lang/StringBuilder;

    .line 247
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "toString(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 193
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v0, 0x40

    if-gt p1, v0, :cond_3

    return-object p0

    .line 194
    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, v1, p1}, Ljava/lang/String;->codePointCount(II)I

    move-result p1

    .line 195
    invoke-static {p1, v0}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result p1

    invoke-virtual {p0, v1, p1}, Ljava/lang/String;->offsetByCodePoints(II)I

    move-result p1

    .line 196
    invoke-virtual {p0, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string p1, "substring(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final read(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;
    .locals 5

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 201
    const-string v0, "opponent-naming"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 202
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->Companion:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode$Companion;

    const-string v2, "mode"

    const/4 v3, 0x0

    invoke-interface {p1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode$Companion;->fromWire(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    move-result-object v0

    .line 203
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings;

    .line 204
    const-string p0, "names"

    invoke-interface {p1, p0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p0

    goto :goto_1

    .line 205
    :cond_0
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 206
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result p0

    invoke-static {v1, p0}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    .line 253
    new-instance v1, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {p0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 254
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    move-object v3, p0

    check-cast v3, Lkotlin/collections/IntIterator;

    invoke-virtual {v3}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v3

    .line 206
    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 255
    invoke-interface {v1, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 256
    :cond_1
    move-object p0, v1

    check-cast p0, Ljava/util/List;

    .line 203
    :goto_1
    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 207
    :goto_2
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-static {p0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    move-object p0, v1

    :cond_2
    check-cast p0, Ljava/util/List;

    .line 208
    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    const-string v2, "force_refresh"

    const/4 v3, 0x1

    invoke-interface {p1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-direct {v1, v0, p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;-><init>(Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;Ljava/util/List;Z)V

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->normalized()Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    move-result-object p0

    return-object p0
.end method

.method public final save(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;
    .locals 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "naming"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 218
    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->normalized()Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    move-result-object p2

    .line 219
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 220
    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->getNames()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 257
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 220
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 221
    :cond_0
    const-string v1, "opponent-naming"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 222
    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->getMode()Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->getWire()Ljava/lang/String;

    move-result-object v2

    const-string v3, "mode"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 223
    const-string v2, "names"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 224
    const-string v1, "force_refresh"

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->getForceRefresh()Z

    move-result p2

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    .line 225
    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 226
    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingSettings;->read(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    move-result-object p0

    return-object p0
.end method
