.class public final Lcom/yefeng/majmax/hookprobe/manager/MainActivity;
.super Landroidx/activity/ComponentActivity;
.source "MainActivity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0007\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0012\u0010\u0008\u001a\u00020\t2\u0008\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0014J\u0008\u0010\u000c\u001a\u00020\tH\u0014J\u0010\u0010\r\u001a\u00020\t2\u0006\u0010\u000e\u001a\u00020\u000fH\u0016J\u0008\u0010\u0010\u001a\u00020\tH\u0014R\u0014\u0010\u0004\u001a\u00020\u0005X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/MainActivity;",
        "Landroidx/activity/ComponentActivity;",
        "<init>",
        "()V",
        "exportScope",
        "Lkotlinx/coroutines/CoroutineScope;",
        "getExportScope$MajsoulHookProbe_arm64Release",
        "()Lkotlinx/coroutines/CoroutineScope;",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onResume",
        "onConfigurationChanged",
        "newConfig",
        "Landroid/content/res/Configuration;",
        "onDestroy",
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
.field public static final $stable:I = 0x8


# instance fields
.field private final exportScope:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 106
    invoke-direct {p0}, Landroidx/activity/ComponentActivity;-><init>()V

    .line 108
    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$newExportScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivity;->exportScope:Lkotlinx/coroutines/CoroutineScope;

    return-void
.end method


# virtual methods
.method public final getExportScope$MajsoulHookProbe_arm64Release()Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    .line 108
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivity;->exportScope:Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3

    const-string v0, "newConfig"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 151
    invoke-super {p0, p1}, Landroidx/activity/ComponentActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 152
    invoke-virtual {p1}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/LocaleList;->size()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p1}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 153
    :goto_0
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;

    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;

    invoke-virtual {v2, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerSystemLanguage;->resolve(Ljava/util/Locale;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->syncSystemLanguage(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 154
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeState;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeState;->getChoice()Landroidx/compose/runtime/MutableState;

    move-result-object v0

    invoke-interface {v0}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    .line 155
    check-cast p0, Landroidx/activity/ComponentActivity;

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeKt;->managerSystemDark(Landroid/content/res/Configuration;)Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->dark(Z)Z

    move-result p1

    invoke-static {p0, v0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeKt;->applyManagerWindow(Landroidx/activity/ComponentActivity;Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;Z)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7

    .line 111
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeState;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeState;->load(Landroid/content/Context;)V

    .line 112
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeState;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeState;->getChoice()Landroidx/compose/runtime/MutableState;

    move-result-object v0

    invoke-interface {v0}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    .line 113
    move-object v2, p0

    check-cast v2, Landroidx/activity/ComponentActivity;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    const-string v4, "getConfiguration(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v3}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeKt;->managerSystemDark(Landroid/content/res/Configuration;)Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->dark(Z)Z

    move-result v3

    invoke-static {v2, v0, v3}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeKt;->applyManagerWindow(Landroidx/activity/ComponentActivity;Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;Z)V

    .line 114
    invoke-super {p0, p1}, Landroidx/activity/ComponentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 117
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;

    invoke-virtual {p1, v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->load(Landroid/content/Context;)V

    .line 118
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->syncSystemLanguage$default(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;ILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 119
    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/MainActivity$onCreate$1;

    invoke-direct {p1, p0}, Lcom/yefeng/majmax/hookprobe/manager/MainActivity$onCreate$1;-><init>(Lcom/yefeng/majmax/hookprobe/manager/MainActivity;)V

    const v3, -0x7f105291

    invoke-static {v3, v1, p1}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object p1

    check-cast p1, Lkotlin/jvm/functions/Function2;

    invoke-static {v2, v0, p1, v1, v0}, Landroidx/activity/compose/ComponentActivityKt;->setContent$default(Landroidx/activity/ComponentActivity;Landroidx/compose/runtime/CompositionContext;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)V

    .line 120
    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 121
    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivity;->exportScope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p0

    move-object v2, p0

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    new-instance p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivity$onCreate$2;

    invoke-direct {p0, p1, v0}, Lcom/yefeng/majmax/hookprobe/manager/MainActivity$onCreate$2;-><init>(Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    move-object v4, p0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 159
    invoke-super {p0}, Landroidx/activity/ComponentActivity;->onDestroy()V

    .line 162
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivity;->exportScope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1, v0}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    return-void
.end method

.method protected onResume()V
    .locals 3

    .line 133
    invoke-super {p0}, Landroidx/activity/ComponentActivity;->onResume()V

    .line 134
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;->syncSystemLanguage$default(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageState;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;ILjava/lang/Object;)Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 135
    sget-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeState;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeState;

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeState;->getChoice()Landroidx/compose/runtime/MutableState;

    move-result-object v0

    invoke-interface {v0}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    .line 136
    move-object v1, p0

    check-cast v1, Landroidx/activity/ComponentActivity;

    invoke-virtual {p0}, Lcom/yefeng/majmax/hookprobe/manager/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    const-string v2, "getConfiguration(...)"

    invoke-static {p0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeKt;->managerSystemDark(Landroid/content/res/Configuration;)Z

    move-result p0

    invoke-virtual {v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->dark(Z)Z

    move-result p0

    invoke-static {v1, v0, p0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeKt;->applyManagerWindow(Landroidx/activity/ComponentActivity;Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;Z)V

    return-void
.end method
