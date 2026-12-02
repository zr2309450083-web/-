.class final Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$7;
.super Ljava/lang/Object;
.source "AiScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt;->AiScreen(Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function2<",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAiScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AiScreen.kt\ncom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$7\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,686:1\n1225#2,6:687\n*S KotlinDebug\n*F\n+ 1 AiScreen.kt\ncom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$7\n*L\n499#1:687,6\n*E\n"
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

.field final synthetic $showStop$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$8KKAThfZcOZQKC4dAdMbjzNAXjY(Landroid/content/Context;Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$7;->invoke$lambda$1$lambda$0(Landroid/content/Context;Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Landroid/content/Context;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$7;->$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$7;->$showStop$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$7;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final invoke$lambda$1$lambda$0(Landroid/content/Context;Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 1

    const/4 v0, 0x0

    .line 499
    invoke-static {p1, v0}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt;->access$AiScreen$lambda$11(Landroidx/compose/runtime/MutableState;Z)V

    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService;->Companion:Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;

    invoke-virtual {p1, p0}, Lcom/yefeng/majmax/hookprobe/manager/AiOverlayService$Companion;->stop(Landroid/content/Context;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 499
    check-cast p1, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$7;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 14

    move-object v0, p0

    move-object v10, p1

    move/from16 v1, p2

    and-int/lit8 v2, v1, 0x3

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1

    .line 499
    invoke-interface {p1}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 500
    :cond_0
    invoke-interface {p1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_1

    .line 499
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, -0x1

    const-string v3, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous> (AiScreen.kt:498)"

    const v4, 0x43a88995

    invoke-static {v4, v1, v2, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    const v1, 0x58edda8c

    invoke-interface {p1, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$7;->$context:Landroid/content/Context;

    invoke-interface {p1, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v1

    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$7;->$context:Landroid/content/Context;

    iget-object v3, v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$7;->$showStop$delegate:Landroidx/compose/runtime/MutableState;

    .line 687
    invoke-interface {p1}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v4

    if-nez v1, :cond_3

    .line 688
    sget-object v1, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v1}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v1

    if-ne v4, v1, :cond_4

    .line 499
    :cond_3
    new-instance v4, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$7$$ExternalSyntheticLambda0;

    invoke-direct {v4, v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$7$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Landroidx/compose/runtime/MutableState;)V

    .line 690
    invoke-interface {p1, v4}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 499
    :cond_4
    move-object v1, v4

    check-cast v1, Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    new-instance v2, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$7$2;

    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$7;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-direct {v2, v0}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$7$2;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V

    const/16 v0, 0x36

    const v3, 0x452fe092

    const/4 v4, 0x1

    invoke-static {v3, v4, v2, p1, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lkotlin/jvm/functions/Function3;

    const/high16 v11, 0x30000000

    const/16 v12, 0x1fe

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v13, 0x0

    move-object v0, v1

    move-object v1, v2

    move v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v13

    move-object v10, p1

    invoke-static/range {v0 .. v12}, Landroidx/compose/material3/ButtonKt;->TextButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLandroidx/compose/ui/graphics/Shape;Landroidx/compose/material3/ButtonColors;Landroidx/compose/material3/ButtonElevation;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_5
    :goto_1
    return-void
.end method
