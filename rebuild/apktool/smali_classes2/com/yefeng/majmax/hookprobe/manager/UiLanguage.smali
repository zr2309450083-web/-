.class public final Lcom/yefeng/majmax/hookprobe/manager/UiLanguage;
.super Ljava/lang/Object;
.source "UiLanguage.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nUiLanguage.kt\nKotlin\n*S Kotlin\n*F\n+ 1 UiLanguage.kt\ncom/yefeng/majmax/hookprobe/manager/UiLanguage\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,123:1\n1#2:124\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J \u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u00052\u0006\u0010\u0008\u001a\u00020\u0005H\u0007J\u0010\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0005H\u0007J\u0008\u0010\u000c\u001a\u00020\u0005H\u0007J\u0010\u0010\r\u001a\u00020\n2\u0006\u0010\u000e\u001a\u00020\u000fH\u0007J\u0010\u0010\u0010\u001a\u00020\u00052\u0006\u0010\u0011\u001a\u00020\u0005H\u0007J\u0012\u0010\u0012\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u000b\u001a\u00020\u0005H\u0007J\u0008\u0010\u0013\u001a\u00020\u0014H\u0007J\u0014\u0010\u0015\u001a\u0004\u0018\u00010\u00162\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0005H\u0002\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/UiLanguage;",
        "",
        "<init>",
        "()V",
        "text",
        "",
        "zh",
        "en",
        "ja",
        "applyTag",
        "",
        "tag",
        "currentTag",
        "refresh",
        "context",
        "Landroid/content/Context;",
        "localizeKnown",
        "raw",
        "resolveTag",
        "followsSystem",
        "",
        "explicitLanguageOf",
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
.field public static final $stable:I

.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/UiLanguage;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/UiLanguage;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/UiLanguage;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/UiLanguage;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/UiLanguage;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final applyTag(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "tag"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 63
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/UiLanguage;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/UiLanguage;

    invoke-direct {v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/UiLanguage;->explicitLanguageOf(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    .line 64
    :cond_0
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;

    invoke-virtual {v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->applySystemLanguageOverride$MajsoulHookProbe_arm64Release(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V

    return-void
.end method

.method public static final currentTag()Ljava/lang/String;
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 75
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->getCurrent()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->getTag()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 78
    :goto_0
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->SIMPLIFIED:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v0, v1

    :cond_0
    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private final explicitLanguageOf(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;
    .locals 0

    .line 121
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->Companion:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice$Companion;

    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice$Companion;->fromTag(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    move-result-object p0

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->explicitOrNull()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object p0

    return-object p0
.end method

.method public static final followsSystem()Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 113
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->getFollowsSystem()Z

    move-result v0

    return v0
.end method

.method public static final localizeKnown(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "raw"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 105
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;

    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->getCurrent()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageText;->trim(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final refresh(Landroid/content/Context;)V
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 90
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 91
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;

    invoke-virtual {v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->load(Landroid/content/Context;)V

    .line 92
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p0, v1, v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->syncSystemLanguage$default(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;ILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object p0

    .line 90
    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public static final resolveTag(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "tag"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 109
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/UiLanguage;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/UiLanguage;

    invoke-direct {v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/UiLanguage;->explicitLanguageOf(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;->getTag()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static final text(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "zh"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "en"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ja"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->getCurrent()Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object v0

    invoke-static {v0, p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
