.class final Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2;
.super Ljava/lang/Object;
.source "SettingsScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt;->SettingsScreen(Landroidx/compose/foundation/layout/PaddingValues;Lcom/yefeng/majmax/hookprobe/manager/UpdateState;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function3<",
        "Landroidx/compose/foundation/layout/ColumnScope;",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $context:Landroid/content/Context;

.field final synthetic $language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field final synthetic $languageChoice:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

.field final synthetic $showLanguage$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $systemDark:Z

.field final synthetic $theme:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;Landroidx/compose/runtime/MutableState;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;",
            "Z",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2;->$theme:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    iput-boolean p3, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2;->$systemDark:Z

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2;->$languageChoice:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2;->$showLanguage$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2;->$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 71
    check-cast p1, Landroidx/compose/foundation/layout/ColumnScope;

    check-cast p2, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
    .locals 7

    const-string v0, "$this$managerSection"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 p1, p3, 0x11

    const/16 v0, 0x10

    if-ne p1, v0, :cond_1

    .line 72
    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 93
    :cond_0
    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto :goto_1

    .line 72
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, -0x1

    const-string v0, "com.yefeng.majmax.hookprobe.manager.SettingsScreen.<anonymous>.<anonymous>.<anonymous> (SettingsScreen.kt:71)"

    const v1, -0x3937fdef

    invoke-static {v1, p3, p1, v0}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    const-string p3, "Appearance"

    const-string v0, "\u5916\u89b3"

    const-string v1, "\u5916\u89c2"

    invoke-static {p1, v1, p3, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt;->access$SettingsGroupTitle(Ljava/lang/String;Landroidx/compose/runtime/Composer;I)V

    .line 73
    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2$1;

    iget-object v1, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2;->$theme:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    iget-boolean v3, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2;->$systemDark:Z

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2;->$languageChoice:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2;->$showLanguage$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v6, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2;->$context:Landroid/content/Context;

    move-object v0, p1

    invoke-direct/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$2$1;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;Landroidx/compose/runtime/MutableState;Landroid/content/Context;)V

    const/16 p0, 0x36

    const p3, -0x17117330

    const/4 v0, 0x1

    invoke-static {p3, v0, p1, p2, p0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object p0

    move-object v3, p0

    check-cast v3, Lkotlin/jvm/functions/Function3;

    const/16 v5, 0xc00

    const/4 v6, 0x7

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v4, p2

    invoke-static/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt;->ManagerCard(Landroidx/compose/ui/Modifier;Landroidx/compose/material3/CardColors;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_3
    :goto_1
    return-void
.end method
