.class final Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$6;
.super Ljava/lang/Object;
.source "CatalogSettings.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function3<",
        "Landroidx/compose/ui/Modifier;",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCatalogSettings.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CatalogSettings.kt\ncom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$6\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,194:1\n1225#2,6:195\n*S KotlinDebug\n*F\n+ 1 CatalogSettings.kt\ncom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$6\n*L\n154#1:195,6\n*E\n"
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

.field final synthetic $cooldownSeconds:J

.field final synthetic $error$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field final synthetic $message$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $prefix$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $speed$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedStatus;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$XFU96W4Yl-9B6KxbXcaOYzLfYdk(Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$6;->invoke$lambda$1$lambda$0(Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(JLandroid/content/Context;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Landroid/content/Context;",
            "Landroidx/compose/runtime/State<",
            "Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedStatus;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
            ")V"
        }
    .end annotation

    iput-wide p1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$6;->$cooldownSeconds:J

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$6;->$context:Landroid/content/Context;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$6;->$speed$delegate:Landroidx/compose/runtime/State;

    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$6;->$message$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$6;->$error$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p7, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$6;->$prefix$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$6;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final invoke$lambda$1$lambda$0(Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 1

    .line 155
    const-string v0, ""

    invoke-static {p1, v0}, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt;->access$GitHubConnectionCard$lambda$21(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-static {p2, p1}, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt;->access$GitHubConnectionCard$lambda$24(Landroidx/compose/runtime/MutableState;Z)V

    .line 156
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests;

    invoke-static {p3}, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt;->access$GitHubConnectionCard$lambda$14(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedTests;->start(Landroid/content/Context;Ljava/lang/String;)V

    .line 157
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 153
    check-cast p1, Landroidx/compose/ui/Modifier;

    check-cast p2, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$6;->invoke(Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V
    .locals 10

    const-string v0, "modifier"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v0, p3, 0x6

    if-nez v0, :cond_1

    invoke-interface {p2, p1}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr p3, v0

    :cond_1
    and-int/lit8 v0, p3, 0x13

    const/16 v1, 0x12

    if-ne v0, v1, :cond_3

    .line 154
    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_1

    .line 161
    :cond_2
    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_3

    .line 154
    :cond_3
    :goto_1
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, -0x1

    const-string v1, "com.yefeng.majmax.hookprobe.manager.GitHubConnectionCard.<anonymous>.<anonymous> (CatalogSettings.kt:153)"

    const v2, -0x53585c1e

    invoke-static {v2, p3, v0, v1}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_4
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$6;->$speed$delegate:Landroidx/compose/runtime/State;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt;->access$GitHubConnectionCard$lambda$2(Landroidx/compose/runtime/State;)Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedStatus;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yefeng/majmax/hookprobe/manager/GitHubSpeedStatus;->getTesting()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_5

    iget-wide v2, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$6;->$cooldownSeconds:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_5

    move v4, v1

    goto :goto_2

    :cond_5
    const/4 v0, 0x0

    move v4, v0

    :goto_2
    const v0, -0x4169aded

    invoke-interface {p2, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$6;->$context:Landroid/content/Context;

    invoke-interface {p2, v0}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v0

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$6;->$context:Landroid/content/Context;

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$6;->$message$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$6;->$error$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v6, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$6;->$prefix$delegate:Landroidx/compose/runtime/MutableState;

    .line 195
    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v7

    if-nez v0, :cond_6

    .line 196
    sget-object v0, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v0}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v0

    if-ne v7, v0, :cond_7

    .line 154
    :cond_6
    new-instance v7, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$6$$ExternalSyntheticLambda0;

    invoke-direct {v7, v2, v3, v5, v6}, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$6$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V

    .line 198
    invoke-interface {p2, v7}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 154
    :cond_7
    move-object v2, v7

    check-cast v2, Lkotlin/jvm/functions/Function0;

    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 157
    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$6$2;

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$6;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iget-wide v5, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$6;->$cooldownSeconds:J

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$6;->$speed$delegate:Landroidx/compose/runtime/State;

    invoke-direct {v0, v3, v5, v6, p0}, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$6$2;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;JLandroidx/compose/runtime/State;)V

    const/16 p0, 0x36

    const v3, 0x82c21cc

    invoke-static {v3, v1, v0, p2, p0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object p0

    move-object v6, p0

    check-cast v6, Lkotlin/jvm/functions/Function3;

    shl-int/lit8 p0, p3, 0x3

    and-int/lit8 p0, p0, 0x70

    or-int/lit16 v8, p0, 0x6000

    const/16 v9, 0x8

    const/4 v5, 0x0

    move-object v3, p1

    move-object v7, p2

    .line 154
    invoke-static/range {v2 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt;->ManagerOutlinedButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZZLkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_8

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_8
    :goto_3
    return-void
.end method
