.class final Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$3$1$2;
.super Ljava/lang/Object;
.source "AiScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$3$1;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$3$1$2$WhenMappings;
    }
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

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAiScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AiScreen.kt\ncom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$3$1$2\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,686:1\n1225#2,6:687\n*S KotlinDebug\n*F\n+ 1 AiScreen.kt\ncom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$3$1$2\n*L\n304#1:687,6\n*E\n"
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

.field final synthetic $displayMode$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field final synthetic $overlayAllowed$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$6vvcOuLL11Zd5azbe291U2v8t2A(Landroid/content/Context;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$3$1$2;->invoke$lambda$1$lambda$0(Landroid/content/Context;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
            "Landroid/content/Context;",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$3$1$2;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$3$1$2;->$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$3$1$2;->$displayMode$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$3$1$2;->$overlayAllowed$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final invoke$lambda$1$lambda$0(Landroid/content/Context;)Lkotlin/Unit;
    .locals 4

    .line 305
    new-instance v0, Landroid/content/Intent;

    .line 306
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "package:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 305
    const-string v2, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 307
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 282
    check-cast p1, Landroidx/compose/foundation/layout/ColumnScope;

    check-cast p2, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$3$1$2;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v14, p2

    move/from16 v1, p3

    const-string v2, "$this$ManagerDisclosure"

    move-object/from16 v3, p1

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v2, v1, 0x11

    const/16 v3, 0x10

    if-ne v2, v3, :cond_1

    .line 283
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 322
    :cond_0
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_3

    .line 283
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, -0x1

    const-string v3, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:282)"

    const v4, -0x32a7dc18

    invoke-static {v4, v1, v2, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$3$1$2;->$displayMode$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt;->access$AiScreen$lambda$4(Landroidx/compose/runtime/MutableState;)Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    move-result-object v1

    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$3$1$2$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;->ordinal()I

    move-result v1

    aget v1, v2, v1

    const/4 v15, 0x1

    if-eq v1, v15, :cond_7

    const/4 v2, 0x2

    if-ne v1, v2, :cond_6

    const v1, 0x45ea4cda

    .line 290
    invoke-interface {v14, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    .line 291
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$3$1$2;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 293
    const-string v2, "Floating window: only the standalone window and the hint overlay are used; no handle or hint is created inside the game window."

    .line 294
    const-string v3, "\u30d5\u30ed\u30fc\u30c6\u30a3\u30f3\u30b0\u30a6\u30a3\u30f3\u30c9\u30a6\uff1a\u72ec\u7acb\u3057\u305f\u30a6\u30a3\u30f3\u30c9\u30a6\u3068\u30d2\u30f3\u30c8\u306e\u30aa\u30fc\u30d0\u30fc\u30ec\u30a4\u306e\u307f\u3092\u4f7f\u7528\u3057\u3001\u30b2\u30fc\u30e0\u30a6\u30a3\u30f3\u30c9\u30a6\u5185\u306b\u30cf\u30f3\u30c9\u30eb\u3084\u30d2\u30f3\u30c8\u306f\u4f5c\u6210\u3057\u307e\u305b\u3093\u3002"

    .line 291
    const-string v4, "\u7cfb\u7edf\u60ac\u6d6e\u7a97\uff1a\u53ea\u4f7f\u7528\u72ec\u7acb\u7684\u60ac\u6d6e\u7a97\u548c\u724c\u9762\u63d0\u793a\u6d6e\u5c42\uff0c\u4e0d\u4f1a\u5728\u6e38\u620f\u7a97\u53e3\u5185\u521b\u5efa\u628a\u624b\u6216\u63d0\u793a\u3002"

    invoke-static {v1, v4, v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v24, 0x0

    const v25, 0x1fffe

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v16, 0x0

    move-wide/from16 v14, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v23, 0x0

    move-object/from16 v22, p2

    invoke-static/range {v1 .. v25}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 295
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$3$1$2;->$overlayAllowed$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt;->access$AiScreen$lambda$1(Landroidx/compose/runtime/MutableState;)Z

    move-result v1

    if-eqz v1, :cond_3

    const v1, 0x45eff7cc

    move-object/from16 v14, p2

    invoke-interface {v14, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    .line 296
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$3$1$2;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 297
    const-string v2, "Overlay permission granted; the window appears as soon as the assistant starts."

    .line 298
    const-string v3, "\u30d5\u30ed\u30fc\u30c6\u30a3\u30f3\u30b0\u6a29\u9650\u3092\u53d6\u5f97\u6e08\u307f\u3067\u3059\u3002\u30a2\u30b7\u30b9\u30c8\u3092\u8d77\u52d5\u3059\u308b\u3068\u30a6\u30a3\u30f3\u30c9\u30a6\u304c\u8868\u793a\u3055\u308c\u307e\u3059\u3002"

    .line 296
    const-string v4, "\u5df2\u83b7\u5f97\u60ac\u6d6e\u7a97\u6743\u9650\uff0c\u52a9\u624b\u5f00\u542f\u540e\u60ac\u6d6e\u7a97\u5373\u53ef\u663e\u793a\u3002"

    invoke-static {v1, v4, v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v24, 0x0

    const v25, 0x1fffe

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v15, 0x0

    move-wide v14, v15

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v23, 0x0

    move-object/from16 v22, p2

    invoke-static/range {v1 .. v25}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 295
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    move-object/from16 v14, p2

    goto/16 :goto_1

    :cond_3
    const v1, 0x45f4beb9

    move-object/from16 v14, p2

    .line 299
    invoke-interface {v14, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    .line 300
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$3$1$2;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 302
    const-string v2, "Overlay permission is not granted: the assistant still runs in window mode but shows no UI, and it never falls back to the in-game hook on its own; the reason is recorded in the log."

    .line 303
    const-string v3, "\u30d5\u30ed\u30fc\u30c6\u30a3\u30f3\u30b0\u6a29\u9650\u304c\u3042\u308a\u307e\u305b\u3093\u3002\u30a2\u30b7\u30b9\u30c8\u306f\u30a6\u30a3\u30f3\u30c9\u30a6\u30e2\u30fc\u30c9\u306e\u307e\u307e\u52d5\u4f5c\u3057\u307e\u3059\u304c UI \u306f\u8868\u793a\u3055\u308c\u305a\u3001\u81ea\u52d5\u3067\u30b2\u30fc\u30e0\u5185\u30d5\u30c3\u30af\u306b\u5207\u308a\u66ff\u308f\u308b\u3053\u3068\u3082\u3042\u308a\u307e\u305b\u3093\u3002\u7406\u7531\u306f\u30ed\u30b0\u306b\u8a18\u9332\u3055\u308c\u307e\u3059\u3002"

    .line 300
    const-string v4, "\u5c1a\u672a\u83b7\u5f97\u60ac\u6d6e\u7a97\u6743\u9650\uff1a\u52a9\u624b\u4ecd\u6309\u60ac\u6d6e\u7a97\u6a21\u5f0f\u8fd0\u884c\uff0c\u4f46\u4e0d\u4f1a\u663e\u793a\u754c\u9762\uff0c\u4e5f\u4e0d\u4f1a\u81ea\u52a8\u6539\u7528\u6e38\u620f\u5185 Hook\uff1b\u65e5\u5fd7\u4f1a\u8bb0\u5f55\u539f\u56e0\u3002"

    invoke-static {v1, v4, v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v24, 0x0

    const v25, 0x1fffe

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v15, 0x0

    move-wide v14, v15

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v23, 0x0

    move-object/from16 v22, p2

    invoke-static/range {v1 .. v25}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    const v1, -0x5052b153

    move-object/from16 v14, p2

    invoke-interface {v14, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$3$1$2;->$context:Landroid/content/Context;

    invoke-interface {v14, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v1

    .line 304
    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$3$1$2;->$context:Landroid/content/Context;

    .line 687
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v3

    if-nez v1, :cond_4

    .line 688
    sget-object v1, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v1}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v1

    if-ne v3, v1, :cond_5

    .line 304
    :cond_4
    new-instance v3, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$3$1$2$$ExternalSyntheticLambda0;

    invoke-direct {v3, v2}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$3$1$2$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    .line 690
    invoke-interface {v14, v3}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 304
    :cond_5
    move-object v1, v3

    check-cast v1, Lkotlin/jvm/functions/Function0;

    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 307
    new-instance v2, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$3$1$2$2;

    iget-object v3, v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$3$1$2;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-direct {v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$3$1$2$2;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V

    const/16 v3, 0x36

    const v4, -0x27cbffd

    const/4 v5, 0x1

    invoke-static {v4, v5, v2, v14, v3}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lkotlin/jvm/functions/Function3;

    const/16 v6, 0xc00

    const/4 v7, 0x6

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v5, p2

    .line 304
    invoke-static/range {v1 .. v7}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt;->ManagerTextButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    .line 299
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 290
    :goto_1
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    goto :goto_2

    :cond_6
    const v0, -0x50539a3d

    .line 283
    invoke-interface {v14, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    :cond_7
    const v1, 0x45e088c0    # 7185.0938f

    .line 284
    invoke-interface {v14, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    .line 285
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$3$1$2;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 287
    const-string v2, "In-game hook (default): the edge grips, drawer menu and tile hints are drawn inside the game window, so no overlay permission is needed. After changing this, fully restart the game so its UI is created with the new choice."

    .line 288
    const-string v3, "\u30b2\u30fc\u30e0\u5185\u30d5\u30c3\u30af\uff08\u65e2\u5b9a\uff09\uff1a\u30b5\u30a4\u30c9\u30cf\u30f3\u30c9\u30eb\u3001\u30c9\u30ed\u30ef\u30fc\u30e1\u30cb\u30e5\u30fc\u3001\u724c\u306e\u30d2\u30f3\u30c8\u306f\u30b2\u30fc\u30e0\u30a6\u30a3\u30f3\u30c9\u30a6\u5185\u306b\u63cf\u753b\u3055\u308c\u308b\u305f\u3081\u3001\u30d5\u30ed\u30fc\u30c6\u30a3\u30f3\u30b0\u6a29\u9650\u306f\u4e0d\u8981\u3067\u3059\u3002\u5909\u66f4\u5f8c\u306f\u30b2\u30fc\u30e0\u3092\u5b8c\u5168\u306b\u518d\u8d77\u52d5\u3059\u308b\u3068\u3001\u65b0\u3057\u3044\u9078\u629e\u3067 UI \u304c\u4f5c\u6210\u3055\u308c\u307e\u3059\u3002"

    .line 285
    const-string v4, "\u6e38\u620f\u5185 Hook\uff08\u9ed8\u8ba4\uff09\uff1a\u4fa7\u8fb9\u628a\u624b\u3001\u62bd\u5c49\u83dc\u5355\u548c\u724c\u9762\u63d0\u793a\u90fd\u753b\u5728\u6e38\u620f\u7a97\u53e3\u5185\uff0c\u4e0d\u9700\u8981\u60ac\u6d6e\u7a97\u6743\u9650\u3002\u6539\u9009\u540e\u8bf7\u5b8c\u5168\u91cd\u542f\u6e38\u620f\uff0c\u6e38\u620f\u5185\u754c\u9762\u624d\u4f1a\u6309\u65b0\u9009\u62e9\u521b\u5efa\u3002"

    invoke-static {v1, v4, v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v24, 0x0

    const v25, 0x1fffe

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v15, 0x0

    move-wide v14, v15

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v23, 0x0

    move-object/from16 v22, p2

    invoke-static/range {v1 .. v25}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 284
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 313
    :goto_2
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$3$1$2;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 315
    const-string v2, "In Majsoul, tap either edge grip or swipe inward from it to open the menu. Drag a grip vertically to reposition it. The menu turns unattended mode on or off; turning it off keeps the app and foreground notification running."

    .line 316
    const-string v3, "\u96c0\u9b42\u3067\u306f\u5de6\u53f3\u7aef\u306e\u30cf\u30f3\u30c9\u30eb\u3092\u30bf\u30c3\u30d7\u3059\u308b\u304b\u3001\u5185\u5074\u3078\u30b9\u30ef\u30a4\u30d7\u3057\u3066\u30e1\u30cb\u30e5\u30fc\u3092\u958b\u304d\u307e\u3059\u3002\u4e0a\u4e0b\u306b\u30c9\u30e9\u30c3\u30b0\u3059\u308b\u3068\u4f4d\u7f6e\u3092\u5909\u66f4\u3067\u304d\u307e\u3059\u3002\u30e1\u30cb\u30e5\u30fc\u3067\u653e\u7f6e\u30e2\u30fc\u30c9\u3092\u5207\u308a\u66ff\u3048\u3089\u308c\u307e\u3059\u3002\u30aa\u30d5\u306b\u3057\u3066\u3082\u672c\u30a2\u30d7\u30ea\u3068\u5e38\u99d0\u901a\u77e5\u306f\u7dad\u6301\u3055\u308c\u307e\u3059\u3002"

    .line 313
    const-string v4, "\u8fdb\u5165\u96c0\u9b42\u540e\uff0c\u70b9\u51fb\u5de6\u53f3\u4fa7\u8fb9\u628a\u624b\uff0c\u6216\u4ece\u628a\u624b\u5411\u5c4f\u5e55\u5185\u6ed1\u52a8\u5373\u53ef\u6253\u5f00\u83dc\u5355\uff1b\u4e0a\u4e0b\u62d6\u52a8\u628a\u624b\u53ef\u8c03\u6574\u4f4d\u7f6e\u3002\u83dc\u5355\u91cc\u53ef\u76f4\u63a5\u5f00\u542f\u6216\u5173\u95ed\u65e0\u4eba\u503c\u5b88\u3002\u5173\u95ed\u65e0\u4eba\u503c\u5b88\u4e0d\u4f1a\u505c\u6b62\u672c\u5e94\u7528\uff1b\u524d\u53f0\u901a\u77e5\u4ecd\u4fdd\u7559\u3002"

    invoke-static {v1, v4, v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 317
    sget-object v2, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v3, Landroidx/compose/material3/MaterialTheme;->$stable:I

    move-object/from16 v14, p2

    invoke-virtual {v2, v14, v3}, Landroidx/compose/material3/MaterialTheme;->getTypography(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/Typography;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/material3/Typography;->getBodySmall()Landroidx/compose/ui/text/TextStyle;

    move-result-object v21

    const/16 v24, 0x0

    const v25, 0xfffe

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v15, 0x0

    move-wide v14, v15

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v23, 0x0

    move-object/from16 v22, p2

    .line 313
    invoke-static/range {v1 .. v25}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 318
    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$3$1$2;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 320
    const-string v1, "You can open Majsoul first and start the assistant from inside the game; restart the game after updating the module. If you start it mid-match or messages were lost, you may need to re-enter the match to restore the full state."

    .line 321
    const-string v2, "\u96c0\u9b42\u3092\u5148\u306b\u958b\u3044\u3066\u3001\u30b2\u30fc\u30e0\u5185\u304b\u3089\u30a2\u30b7\u30b9\u30c8\u3092\u8d77\u52d5\u3059\u308b\u3053\u3068\u3082\u3067\u304d\u307e\u3059\u3002\u30e2\u30b8\u30e5\u30fc\u30eb\u66f4\u65b0\u5f8c\u306f\u30b2\u30fc\u30e0\u3092\u518d\u8d77\u52d5\u3057\u3066\u304f\u3060\u3055\u3044\u3002\u9014\u4e2d\u3067\u8d77\u52d5\u3057\u305f\u5834\u5408\u3084\u30e1\u30c3\u30bb\u30fc\u30b8\u304c\u6b20\u843d\u3057\u305f\u5834\u5408\u306f\u3001\u5bfe\u5c40\u306b\u5165\u308a\u76f4\u3057\u3066\u72b6\u614b\u3092\u5fa9\u5143\u3059\u308b\u5fc5\u8981\u304c\u3042\u308a\u307e\u3059\u3002"

    .line 318
    const-string v3, "\u53ef\u76f4\u63a5\u8fdb\u5165\u96c0\u9b42\uff0c\u5728\u6e38\u620f\u5185\u5f00\u542f\u52a9\u624b\uff1b\u66f4\u65b0\u6a21\u5757\u540e\u8bf7\u91cd\u542f\u6e38\u620f\u3002\u4e2d\u9014\u5f00\u542f\u6216\u4e22\u5931\u6d88\u606f\u65f6\uff0c\u53ef\u80fd\u9700\u8981\u91cd\u65b0\u8fdb\u5165\u724c\u5c40\u6062\u590d\u5b8c\u6574\u72b6\u6001\u3002"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 322
    sget-object v1, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v2, Landroidx/compose/material3/MaterialTheme;->$stable:I

    move-object/from16 v15, p2

    invoke-virtual {v1, v15, v2}, Landroidx/compose/material3/MaterialTheme;->getTypography(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/Typography;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/compose/material3/Typography;->getBodySmall()Landroidx/compose/ui/text/TextStyle;

    move-result-object v20

    const v24, 0xfffe

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const-wide/16 v13, 0x0

    move/from16 v15, v16

    const/16 v19, 0x0

    const/16 v22, 0x0

    move-object/from16 v21, p2

    .line 318
    invoke-static/range {v0 .. v24}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_8
    :goto_3
    return-void
.end method
