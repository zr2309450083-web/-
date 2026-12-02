.class final Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$4$1$9;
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

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$4$1$9;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 404
    check-cast p1, Landroidx/compose/foundation/layout/ColumnScope;

    check-cast p2, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$4$1$9;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
    .locals 29

    move/from16 v0, p3

    const-string v1, "$this$ManagerDisclosure"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v1, v0, 0x11

    const/16 v2, 0x10

    if-ne v1, v2, :cond_1

    .line 405
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 409
    :cond_0
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto :goto_1

    .line 405
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, -0x1

    const-string v2, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:404)"

    const v3, 0x366a17d2

    invoke-static {v3, v0, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$4$1$9;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 407
    const-string v1, "Off by default and independent of the unattended switch. It also works when you play manually, but not during a model self-check. It only presses the game\'s own settlement, reward and next-game buttons; no new or forged requests. It pauses and waits on unknown screens, interrupted games or manual input. It does not retry after a failed or manually cancelled match, and an unknown reward dialog may need to be handled by hand."

    .line 408
    const-string v2, "\u521d\u671f\u72b6\u614b\u306f\u30aa\u30d5\u3067\u3001\u653e\u7f6e\u30e2\u30fc\u30c9\u306e\u30b9\u30a4\u30c3\u30c1\u3068\u306f\u72ec\u7acb\u3057\u3066\u3044\u307e\u3059\u3002\u624b\u52d5\u3067\u6253\u3064\u5834\u5408\u3082\u81ea\u52d5\u3067\u6b21\u5c40\u3078\u9032\u307f\u307e\u3059\u304c\u3001\u30e2\u30c7\u30eb\u81ea\u5df1\u8a3a\u65ad\u4e2d\u306f\u52d5\u4f5c\u3057\u307e\u305b\u3093\u3002\u30b2\u30fc\u30e0\u672c\u6765\u306e\u7cbe\u7b97\u30fb\u5831\u916c\u30fb\u6b21\u5c40\u306e\u30dc\u30bf\u30f3\u3092\u62bc\u3059\u3060\u3051\u3067\u3001\u65b0\u305f\u306a\u8981\u6c42\u3084\u507d\u306e\u8981\u6c42\u306f\u9001\u308a\u307e\u305b\u3093\u3002\u672a\u77e5\u306e\u753b\u9762\u3001\u5bfe\u5c40\u306e\u4e2d\u65ad\u3001\u624b\u52d5\u64cd\u4f5c\u3092\u691c\u77e5\u3059\u308b\u3068\u4e00\u6642\u505c\u6b62\u3057\u3066\u5f85\u6a5f\u3057\u307e\u3059\u3002\u3053\u306e\u5bfe\u5c40\u3067\u5931\u6557\u3057\u305f\u3001\u307e\u305f\u306f\u624b\u52d5\u3067\u30ad\u30e3\u30f3\u30bb\u30eb\u3057\u305f\u5f8c\u306f\u518d\u8a66\u884c\u3057\u307e\u305b\u3093\u3002\u672a\u77e5\u306e\u5831\u916c\u30c0\u30a4\u30a2\u30ed\u30b0\u306f\u624b\u52d5\u3067\u306e\u5bfe\u5fdc\u304c\u5fc5\u8981\u306a\u5834\u5408\u304c\u3042\u308a\u307e\u3059\u3002"

    .line 405
    const-string v3, "\u9ed8\u8ba4\u5173\u95ed\u3002\u4e0e\u65e0\u4eba\u503c\u5b88\u5f00\u5173\u72ec\u7acb\uff1b\u624b\u52a8\u6253\u724c\u4e5f\u53ef\u81ea\u52a8\u7eed\u5c40\uff0c\u6a21\u578b\u81ea\u68c0\u65f6\u4e0d\u751f\u6548\u3002\u53ea\u8c03\u7528\u6e38\u620f\u5df2\u6709\u7684\u7ed3\u7b97\u3001\u6536\u76ca\u548c\u4e0b\u4e00\u5c40\u539f\u6309\u94ae\uff0c\u4e0d\u65b0\u589e\u6216\u4f2a\u9020\u8bf7\u6c42\uff1b\u9047\u5230\u672a\u77e5\u754c\u9762\u3001\u5bf9\u5c40\u4e2d\u65ad\u6216\u624b\u52a8\u64cd\u4f5c\u65f6\u6682\u505c\u5e76\u7b49\u5f85\u3002\u672c\u573a\u81ea\u52a8\u5339\u914d\u5931\u8d25\u6216\u624b\u52a8\u53d6\u6d88\u540e\u4e0d\u518d\u91cd\u8bd5\uff1b\u672a\u77e5\u6536\u76ca\u5f39\u7a97\u53ef\u80fd\u9700\u8981\u624b\u52a8\u5904\u7406\u3002"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 409
    sget-object v0, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v1, Landroidx/compose/material3/MaterialTheme;->$stable:I

    move-object/from16 v2, p2

    invoke-virtual {v0, v2, v1}, Landroidx/compose/material3/MaterialTheme;->getTypography(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/Typography;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/compose/material3/Typography;->getBodySmall()Landroidx/compose/ui/text/TextStyle;

    move-result-object v24

    const/16 v27, 0x0

    const v28, 0xfffe

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v26, 0x0

    move-object/from16 v25, p2

    .line 405
    invoke-static/range {v4 .. v28}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_3
    :goto_1
    return-void
.end method
