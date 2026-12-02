.class public final Lcom/yefeng/majmax/hookprobe/manager/AiEndpointProviderKt;
.super Ljava/lang/Object;
.source "AiEndpointProvider.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0016\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u001a\u0014\u0010\u0004\u001a\u00020\u0005*\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0000\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0080T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0001X\u0080T\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0003\u001a\u00020\u0001X\u0080T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0008"
    }
    d2 = {
        "KEY_UI_LANGUAGE",
        "",
        "KEY_NAMING",
        "DISPLAY_MODE_UNAVAILABLE",
        "putUiLanguage",
        "Landroid/os/Bundle;",
        "context",
        "Landroid/content/Context;",
        "MajsoulHookProbe_arm64Release"
    }
    k = 0x2
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final DISPLAY_MODE_UNAVAILABLE:Ljava/lang/String; = "display_mode_unavailable"

.field public static final KEY_NAMING:Ljava/lang/String; = "naming"

.field public static final KEY_UI_LANGUAGE:Ljava/lang/String; = "uiLanguage"


# direct methods
.method public static final putUiLanguage(Landroid/os/Bundle;Landroid/content/Context;)Landroid/os/Bundle;
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 67
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 68
    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/manager/UiLanguage;->refresh(Landroid/content/Context;)V

    .line 69
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/UiLanguage;->currentTag()Ljava/lang/String;

    move-result-object v0

    .line 67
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

    .line 70
    :goto_0
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    :cond_0
    check-cast v0, Ljava/lang/String;

    .line 71
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_2

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    const-string v1, "uiLanguage"

    invoke-virtual {p0, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    :cond_2
    :goto_1
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageSettings;

    invoke-virtual {v0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageSettings;->readChoice(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->getTag()Ljava/lang/String;

    move-result-object p1

    const-string v0, "uiLanguageChoice"

    invoke-virtual {p0, v0, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method
