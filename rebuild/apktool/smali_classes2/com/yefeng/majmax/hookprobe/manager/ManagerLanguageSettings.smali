.class public final Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageSettings;
.super Ljava/lang/Object;
.source "ManagerLanguage.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nJ\u0016\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\r\u001a\u00020\u0008R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageSettings;",
        "",
        "<init>",
        "()V",
        "PREFS",
        "",
        "KEY_LANGUAGE",
        "readChoice",
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;",
        "context",
        "Landroid/content/Context;",
        "save",
        "",
        "choice",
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

.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageSettings;

.field private static final KEY_LANGUAGE:Ljava/lang/String; = "language"

.field private static final PREFS:Ljava/lang/String; = "manager-language"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageSettings;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageSettings;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageSettings;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 193
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final readChoice(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 198
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageSettings;

    .line 199
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->Companion:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice$Companion;

    .line 200
    const-string v0, "manager-language"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "language"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 199
    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice$Companion;->fromStored(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    move-result-object p0

    .line 198
    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 202
    :goto_0
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->SYSTEM:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    invoke-static {p0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move-object p0, p1

    :cond_0
    check-cast p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    return-object p0
.end method

.method public final save(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;)V
    .locals 1

    const-string p0, "context"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "choice"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 206
    const-string p0, "manager-language"

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 207
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "language"

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->getTag()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method
