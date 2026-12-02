.class public final Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming$Companion;
.super Ljava/lang/Object;
.source "OpponentNaming.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nOpponentNaming.kt\nKotlin\n*S Kotlin\n*F\n+ 1 OpponentNaming.kt\ncom/yefeng/majmax/hookprobe/manager/OpponentNaming$Companion\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,246:1\n1782#2,4:247\n*S KotlinDebug\n*F\n+ 1 OpponentNaming.kt\ncom/yefeng/majmax/hookprobe/manager/OpponentNaming$Companion\n*L\n163#1:247,4\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007J\u000e\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0008\u001a\u00020\tJ\u0014\u0010\n\u001a\u0004\u0018\u00010\u00072\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0007J\u0012\u0010\u000b\u001a\u00020\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0007J\u0012\u0010\u000c\u001a\u00020\u00072\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0007J\u0012\u0010\r\u001a\u00020\u000e2\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0007\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming$Companion;",
        "",
        "<init>",
        "()V",
        "parse",
        "Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;",
        "raw",
        "",
        "json",
        "Lorg/json/JSONObject;",
        "patchForWire",
        "decode",
        "modeOf",
        "slotsOf",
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

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final decode(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;
    .locals 0
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 154
    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming$Companion;->parse(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    move-result-object p0

    return-object p0
.end method

.method public final modeOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 158
    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming$Companion;->parse(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    move-result-object p0

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->getMode()Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->getWire()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final parse(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;
    .locals 6

    .line 121
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_1

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 123
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming$Companion;->parse(Lorg/json/JSONObject;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 125
    :catch_0
    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    const/4 v4, 0x7

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;-><init>(Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;Ljava/util/List;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    :goto_0
    return-object p0

    .line 121
    :cond_1
    :goto_1
    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    const/4 v4, 0x7

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;-><init>(Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;Ljava/util/List;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object p0
.end method

.method public final parse(Lorg/json/JSONObject;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;
    .locals 6

    const-string p0, "json"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 131
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;->Companion:Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode$Companion;

    const-string v0, "mode"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode$Companion;->fromWire(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;

    move-result-object p0

    .line 132
    const-string v0, "names"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 133
    new-instance v2, Ljava/util/ArrayList;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    if-eqz v0, :cond_0

    .line 135
    invoke-virtual {v0, v4, v1}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_0
    const/4 v5, 0x0

    :goto_1
    if-nez v5, :cond_1

    move-object v5, v1

    :cond_1
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 137
    :cond_2
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    check-cast v2, Ljava/util/List;

    const-string v1, "forceRefresh"

    const/4 v3, 0x1

    invoke-virtual {p1, v1, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-direct {v0, p0, v2, p1}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;-><init>(Lcom/yefeng/majmax/hookprobe/manager/OpponentNamingMode;Ljava/util/List;Z)V

    return-object v0
.end method

.method public final patchForWire(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 150
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_1

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming$Companion;->parse(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    move-result-object p0

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->patchJson()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x0

    :goto_1
    return-object p0
.end method

.method public final slotsOf(Ljava/lang/String;)I
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 163
    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming$Companion;->parse(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    move-result-object p0

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->normalized()Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;

    move-result-object p0

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/OpponentNaming;->getNames()Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    .line 247
    instance-of p1, p0, Ljava/util/Collection;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    move-object p1, p0

    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_1

    .line 249
    :cond_0
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 163
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_1

    add-int/lit8 v0, v0, 0x1

    if-gez v0, :cond_1

    .line 249
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    goto :goto_0

    :cond_2
    :goto_1
    return v0
.end method
