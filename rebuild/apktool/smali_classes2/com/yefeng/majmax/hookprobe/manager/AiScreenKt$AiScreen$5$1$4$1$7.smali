.class final Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$4$1$7;
.super Ljava/lang/Object;
.source "AiScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$4$1;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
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


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V
    .locals 0

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$4$1$7;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 363
    check-cast p1, Landroidx/compose/foundation/layout/ColumnScope;

    check-cast p2, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$4$1$7;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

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

    .line 364
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 378
    :cond_0
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_1

    .line 364
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, -0x1

    const-string v3, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:363)"

    const v4, -0x5c889f17

    invoke-static {v4, v1, v2, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$4$1$7;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 366
    const-string v2, "Range 0\u20135 s in steps of 0.1 s; equal ends mean a fixed delay. Defaults to 2\u20135 s. Changes are saved automatically and apply from the next action; a countdown already running is unchanged. Discard, riichi, calls, win, skip and settlement all share this setting."

    .line 367
    const-string v3, "\u7bc4\u56f2\u306f 0\u301c5 \u79d2\u30010.1 \u79d2\u523b\u307f\u3002\u4e21\u7aef\u304c\u540c\u3058\u306a\u3089\u56fa\u5b9a\u30c7\u30a3\u30ec\u30a4\u3067\u3059\u3002\u521d\u671f\u5024\u306f 2\u301c5 \u79d2\u3002\u8a2d\u5b9a\u306f\u81ea\u52d5\u4fdd\u5b58\u3055\u308c\u3001\u6b21\u306e\u64cd\u4f5c\u304b\u3089\u9069\u7528\u3055\u308c\u307e\u3059\uff08\u9032\u884c\u4e2d\u306e\u5f85\u6a5f\u306f\u5909\u308f\u308a\u307e\u305b\u3093\uff09\u3002\u6253\u724c\u30fb\u7acb\u76f4\u30fb\u526f\u9732\u30fb\u548c\u4e86\u30fb\u30b9\u30ad\u30c3\u30d7\u30fb\u7cbe\u7b97\u306f\u3059\u3079\u3066\u3053\u306e\u8a2d\u5b9a\u3092\u5171\u6709\u3057\u307e\u3059\u3002"

    .line 364
    const-string v4, "\u8303\u56f4 0\u20135 \u79d2\uff0c\u6b65\u8fdb 0.1 \u79d2\uff1b\u4e24\u7aef\u76f8\u540c\u65f6\u4e3a\u56fa\u5b9a\u5ef6\u8fdf\u3002\u9ed8\u8ba4 2\u20135 \u79d2\uff0c\u8bbe\u7f6e\u81ea\u52a8\u4fdd\u5b58\uff0c\u4e0b\u6b21\u64cd\u4f5c\u751f\u6548\uff0c\u5f53\u524d\u5012\u8ba1\u65f6\u4e0d\u53d8\u3002\u51fa\u724c\u3001\u7acb\u76f4\u3001\u9e23\u724c\u3001\u548c\u724c\u3001\u8df3\u8fc7\u548c\u7ed3\u7b97\u7ee7\u7eed\u5171\u7528\u6b64\u8bbe\u7f6e\u3002"

    invoke-static {v1, v4, v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 368
    sget-object v2, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v3, Landroidx/compose/material3/MaterialTheme;->$stable:I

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

    .line 364
    invoke-static/range {v1 .. v25}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 369
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$4$1$7;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 371
    const-string v2, "Off by default; the switch state is remembered. It plays the AI\'s preferred move and moves on to the next hand after settlement. After a disconnect or game exit it tries to recover and continues once a full game state is available. Every move waits within the range above. Playing manually or stopping the assistant turns the mode off."

    .line 372
    const-string v3, "\u521d\u671f\u72b6\u614b\u306f\u30aa\u30d5\u3067\u3001\u30aa\u30f3\u30fb\u30aa\u30d5\u306f\u4fdd\u5b58\u3055\u308c\u307e\u3059\u3002AI \u306e\u63a8\u5968\u624b\u3092\u6253\u3061\u3001\u7cbe\u7b97\u5f8c\u306f\u6b21\u306e\u5c40\u3078\u9032\u307f\u307e\u3059\u3002\u5207\u65ad\u3084\u30b2\u30fc\u30e0\u7d42\u4e86\u306e\u5f8c\u306f\u5fa9\u5e30\u3092\u8a66\u307f\u3001\u5bfe\u5c40\u72b6\u614b\u304c\u63c3\u3044\u6b21\u7b2c\u7d9a\u884c\u3057\u307e\u3059\u3002\u3059\u3079\u3066\u306e\u64cd\u4f5c\u306f\u4e0a\u306e\u7bc4\u56f2\u3067\u5f85\u6a5f\u3057\u307e\u3059\u3002\u624b\u52d5\u3067\u6253\u724c\u3059\u308b\u304b\u30a2\u30b7\u30b9\u30c8\u3092\u505c\u6b62\u3059\u308b\u3068\u3001\u3053\u306e\u30e2\u30fc\u30c9\u306f\u30aa\u30d5\u306b\u306a\u308a\u307e\u3059\u3002"

    .line 369
    const-string v4, "\u9996\u6b21\u9ed8\u8ba4\u5173\u95ed\uff1b\u5f00\u542f\u72b6\u6001\u4f1a\u4fdd\u5b58\u3002\u6309 AI \u9996\u9009\u64cd\u4f5c\uff0c\u7ed3\u7b97\u540e\u7ee7\u7eed\u4e0b\u4e00\u5c40\uff1b\u65ad\u7ebf\u6216\u6e38\u620f\u9000\u51fa\u540e\u5c1d\u8bd5\u6062\u590d\uff0c\u53d6\u5f97\u5b8c\u6574\u724c\u5c40\u540e\u7ee7\u7eed\u3002\u6240\u6709\u64cd\u4f5c\u6309\u4e0a\u65b9\u8303\u56f4\u7b49\u5f85\u3002\u624b\u52a8\u51fa\u724c\u6216\u505c\u6b62\u52a9\u624b\u4f1a\u5173\u95ed\u6b64\u6a21\u5f0f\u3002"

    invoke-static {v1, v4, v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 373
    sget-object v2, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v3, Landroidx/compose/material3/MaterialTheme;->$stable:I

    move-object/from16 v14, p2

    invoke-virtual {v2, v14, v3}, Landroidx/compose/material3/MaterialTheme;->getTypography(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/Typography;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/material3/Typography;->getBodySmall()Landroidx/compose/ui/text/TextStyle;

    move-result-object v21

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const-wide/16 v15, 0x0

    move-wide v14, v15

    const/16 v16, 0x0

    .line 369
    invoke-static/range {v1 .. v25}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 374
    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$4$1$7;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 376
    const-string v1, "With the mode off you can exit the game normally. You can also turn it off from the in-game side menu; that never stops this app\'s service. Whether to keep matching after the whole game ends is a separate switch below."

    .line 377
    const-string v2, "\u30e2\u30fc\u30c9\u3092\u30aa\u30d5\u306b\u3059\u308c\u3070\u901a\u5e38\u3069\u304a\u308a\u30b2\u30fc\u30e0\u3092\u7d42\u4e86\u3067\u304d\u307e\u3059\u3002\u30b2\u30fc\u30e0\u5185\u306e\u30b5\u30a4\u30c9\u30e1\u30cb\u30e5\u30fc\u304b\u3089\u3082\u30aa\u30d5\u306b\u3067\u304d\u3001\u305d\u306e\u5834\u5408\u3082\u672c\u30a2\u30d7\u30ea\u306e\u30b5\u30fc\u30d3\u30b9\u306f\u505c\u6b62\u3057\u307e\u305b\u3093\u3002\u5bfe\u5c40\u7d42\u4e86\u5f8c\u306b\u7d9a\u3051\u3066\u30de\u30c3\u30c1\u30f3\u30b0\u3059\u308b\u304b\u306f\u3001\u4e0b\u306e\u72ec\u7acb\u3057\u305f\u30b9\u30a4\u30c3\u30c1\u3067\u8a2d\u5b9a\u3057\u307e\u3059\u3002"

    .line 374
    const-string v3, "\u5173\u95ed\u6a21\u5f0f\u540e\u53ef\u6b63\u5e38\u9000\u51fa\u6e38\u620f\uff1b\u4e5f\u53ef\u901a\u8fc7\u6e38\u620f\u5185\u4fa7\u8fb9\u83dc\u5355\u76f4\u63a5\u5173\u95ed\uff0c\u5173\u95ed\u65f6\u672c\u5e94\u7528\u670d\u52a1\u4e0d\u4f1a\u505c\u6b62\u3002\u6574\u573a\u7ed3\u675f\u540e\u662f\u5426\u7ee7\u7eed\u5339\u914d\u7531\u4e0b\u65b9\u72ec\u7acb\u5f00\u5173\u63a7\u5236\u3002"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 378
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

    .line 374
    invoke-static/range {v0 .. v24}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_3
    :goto_1
    return-void
.end method
