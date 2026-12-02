.class final Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$6$1;
.super Ljava/lang/Object;
.source "AiScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$6;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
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
.field final synthetic $language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field final synthetic $showLicense$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Landroidx/compose/runtime/MutableState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$6$1;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$6$1;->$showLicense$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 466
    check-cast p1, Landroidx/compose/foundation/layout/ColumnScope;

    check-cast p2, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$6$1;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v14, p2

    move/from16 v1, p3

    const-string v2, "$this$ManagerCard"

    move-object/from16 v3, p1

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v2, v1, 0x11

    const/16 v3, 0x10

    if-ne v2, v3, :cond_1

    .line 467
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 492
    :cond_0
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_1

    .line 467
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, -0x1

    const-string v3, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:466)"

    const v4, -0x2b19cdf8

    invoke-static {v4, v1, v2, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$6$1;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    const-string v2, "How to read these numbers"

    const-string v3, "\u3053\u308c\u3089\u306e\u6570\u5024\u306e\u898b\u65b9"

    const-string v4, "\u5982\u4f55\u7406\u89e3\u8fd9\u4e9b\u6307\u6807"

    invoke-static {v1, v4, v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 468
    sget-object v2, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v3, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v2, v14, v3}, Landroidx/compose/material3/MaterialTheme;->getTypography(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/Typography;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/material3/Typography;->getTitleMedium()Landroidx/compose/ui/text/TextStyle;

    move-result-object v21

    sget-object v2, Landroidx/compose/ui/text/font/FontWeight;->Companion:Landroidx/compose/ui/text/font/FontWeight$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/text/font/FontWeight$Companion;->getSemiBold()Landroidx/compose/ui/text/font/FontWeight;

    move-result-object v8

    const/16 v24, 0x0

    const v25, 0xffde

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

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

    const/high16 v23, 0x30000

    move-object/from16 v22, p2

    .line 467
    invoke-static/range {v1 .. v25}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 469
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$6$1;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    const-string v2, "Win rate is shown only in tenpai. Otherwise, you\u2019ll see shanten and tile acceptance. The deal-in risk score also factors in hand value: lower is better, but it is not a deal-in probability. Analysis uses only your hand and visible tiles."

    const-string v3, "\u548c\u4e86\u7387\u306f\u30c6\u30f3\u30d1\u30a4\u6642\u306e\u307f\u8868\u793a\u3055\u308c\u307e\u3059\u3002\u30c6\u30f3\u30d1\u30a4\u524d\u306f\u30b7\u30e3\u30f3\u30c6\u30f3\u6570\u3068\u53d7\u3051\u5165\u308c\u3092\u8868\u793a\u3057\u307e\u3059\u3002\u653e\u9283\u30ea\u30b9\u30af\u6307\u6570\u306f\u6253\u70b9\u3082\u52a0\u5473\u3057\u305f\u76ee\u5b89\u3067\u3001\u4f4e\u3044\u307b\u3069\u5b89\u5168\u3067\u3059\u304c\u3001\u5b9f\u969b\u306e\u653e\u9283\u7387\u3067\u306f\u3042\u308a\u307e\u305b\u3093\u3002\u5206\u6790\u306b\u306f\u81ea\u5206\u306e\u624b\u724c\u3068\u516c\u958b\u60c5\u5831\u306e\u307f\u3092\u4f7f\u3044\u307e\u3059\u3002"

    const-string v4, "\u548c\u724c\u7387\u4ec5\u5728\u542c\u724c\u65f6\u663e\u793a\uff1b\u672a\u542c\u724c\u65f6\u663e\u793a\u5411\u542c\u6570\u548c\u8fdb\u5f20\u3002\u653e\u94f3\u98ce\u9669\u6307\u6570\u5305\u542b\u6253\u70b9\u6743\u91cd\uff0c\u8d8a\u4f4e\u8d8a\u597d\uff0c\u5e76\u975e\u5b9e\u9645\u653e\u94f3\u6982\u7387\u3002\u5206\u6790\u53ea\u4f7f\u7528\u5df1\u65b9\u624b\u724c\u4e0e\u516c\u5f00\u724c\u9762\u3002"

    invoke-static {v1, v4, v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 470
    sget-object v2, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v3, Landroidx/compose/material3/MaterialTheme;->$stable:I

    move-object/from16 v14, p2

    invoke-virtual {v2, v14, v3}, Landroidx/compose/material3/MaterialTheme;->getTypography(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/Typography;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/material3/Typography;->getBodySmall()Landroidx/compose/ui/text/TextStyle;

    move-result-object v21

    sget-object v2, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v3, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v2, v14, v3}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/material3/ColorScheme;->getOnSurfaceVariant-0d7_KjU()J

    move-result-wide v3

    const v25, 0xfffa

    const/4 v2, 0x0

    const/4 v8, 0x0

    const-wide/16 v15, 0x0

    move-wide v14, v15

    const/16 v16, 0x0

    const/16 v23, 0x0

    .line 469
    invoke-static/range {v1 .. v25}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 471
    sget-object v1, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v2, Landroidx/compose/material3/MaterialTheme;->$stable:I

    move-object/from16 v14, p2

    invoke-virtual {v1, v14, v2}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/compose/material3/ColorScheme;->getTertiaryContainer-0d7_KjU()J

    move-result-wide v3

    .line 472
    sget-object v1, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v2, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v1, v14, v2}, Landroidx/compose/material3/MaterialTheme;->getShapes(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/Shapes;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/compose/material3/Shapes;->getMedium()Landroidx/compose/foundation/shape/CornerBasedShape;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Landroidx/compose/ui/graphics/Shape;

    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$6$1$1;

    iget-object v5, v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$6$1;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-direct {v1, v5}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$6$1$1;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V

    const v5, -0x20a0ec33

    const/4 v15, 0x1

    const/16 v13, 0x36

    invoke-static {v5, v15, v1, v14, v13}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Lkotlin/jvm/functions/Function2;

    const/high16 v12, 0xc00000

    const/16 v16, 0x79

    const/4 v1, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v11, p2

    move/from16 v13, v16

    .line 471
    invoke-static/range {v1 .. v13}, Landroidx/compose/material3/SurfaceKt;->Surface-T9BRK9s(Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/Shape;JJFFLandroidx/compose/foundation/BorderStroke;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    .line 481
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$6$1;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    const-string v2, "Help and licenses"

    const-string v3, "\u30d8\u30eb\u30d7\u3068\u30e9\u30a4\u30bb\u30f3\u30b9"

    const-string v4, "\u5e2e\u52a9\u4e0e\u5f00\u6e90\u8bb8\u53ef"

    invoke-static {v1, v4, v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$6$1$2;

    iget-object v3, v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$6$1;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$6$1;->$showLicense$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {v2, v3, v0}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$6$1$2;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Landroidx/compose/runtime/MutableState;)V

    const v0, 0x4fb5daeb

    const/16 v3, 0x36

    invoke-static {v0, v15, v2, v14, v3}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lkotlin/jvm/functions/Function3;

    const/16 v5, 0x180

    const/4 v6, 0x2

    const-wide/16 v7, 0x0

    move-object v0, v1

    move-wide v1, v7

    move-object/from16 v4, p2

    invoke-static/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt;->ManagerDisclosure-3IgeMak(Ljava/lang/String;JLkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_3
    :goto_1
    return-void
.end method
