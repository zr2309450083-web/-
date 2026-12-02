.class public final Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;
.super Ljava/lang/Object;
.source "ManagerLanguage.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nManagerLanguage.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ManagerLanguage.kt\ncom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,731:1\n1#2:732\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0008\u0005\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007J\u0014\u0010\u0004\u001a\u00020\u00052\u000c\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\u00070\tJ\u0006\u0010\n\u001a\u00020\u0005J\u0008\u0010\u000b\u001a\u00020\u0005H\u0002J\r\u0010\u000c\u001a\u00020\u0005H\u0000\u00a2\u0006\u0002\u0008\r\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;",
        "",
        "<init>",
        "()V",
        "resolve",
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
        "locale",
        "Ljava/util/Locale;",
        "locales",
        "",
        "current",
        "fromConfiguration",
        "sync",
        "sync$MajsoulHookProbe_arm64Release",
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

.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final fromConfiguration()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;
    .locals 4

    .line 179
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;

    .line 180
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 181
    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/LocaleList;->size()I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, v3

    :goto_1
    if-eqz v0, :cond_2

    invoke-virtual {v0, v2}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v3

    :cond_2
    invoke-virtual {p0, v3}, Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;->resolve(Ljava/util/Locale;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object p0

    .line 179
    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 182
    :goto_2
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->SIMPLIFIED:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-static {p0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    move-object p0, v0

    :cond_3
    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    return-object p0
.end method


# virtual methods
.method public final current()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;
    .locals 0

    .line 177
    invoke-direct {p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;->fromConfiguration()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object p0

    return-object p0
.end method

.method public final resolve(Ljava/util/List;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/util/Locale;",
            ">;)",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;"
        }
    .end annotation

    const-string v0, "locales"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 170
    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Locale;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;->resolve(Ljava/util/Locale;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object p0

    return-object p0
.end method

.method public final resolve(Ljava/util/Locale;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;
    .locals 1

    if-nez p1, :cond_0

    .line 155
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->ENGLISH:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    return-object p0

    .line 156
    :cond_0
    invoke-virtual {p1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "toLowerCase(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    .line 157
    :goto_0
    const-string v0, "ja"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->JAPANESE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    goto :goto_1

    .line 159
    :cond_2
    const-string v0, "zh"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->Companion:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice$Companion;

    invoke-virtual {p1}, Ljava/util/Locale;->toLanguageTag()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice$Companion;->fromTag(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    move-result-object p0

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->explicitOrNull()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object p0

    if-nez p0, :cond_4

    .line 160
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->SIMPLIFIED:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    goto :goto_1

    .line 161
    :cond_3
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->ENGLISH:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    :cond_4
    :goto_1
    return-object p0
.end method

.method public final sync$MajsoulHookProbe_arm64Release()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;
    .locals 1

    .line 186
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;->current()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object p0

    .line 187
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;

    invoke-virtual {v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->applySystem$MajsoulHookProbe_arm64Release(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V

    return-object p0
.end method
