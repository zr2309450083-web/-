.class final Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$8;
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

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$8;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 182
    check-cast p1, Landroidx/compose/foundation/layout/ColumnScope;

    check-cast p2, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$8;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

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

    .line 183
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 190
    :cond_0
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_1

    .line 183
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, -0x1

    const-string v3, "com.yefeng.majmax.hookprobe.manager.GitHubConnectionCard.<anonymous>.<anonymous> (CatalogSettings.kt:182)"

    const v4, 0x1f1d7998

    invoke-static {v4, v1, v2, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$8;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 184
    const-string v2, "Applies to the unlock catalog, update checks and APK downloads. The selected mirror is tried first and falls back to direct GitHub on failure. Public mirrors are third-party services."

    .line 185
    const-string v3, "\u4fdd\u5b58\u3059\u308b\u3068\u30ab\u30bf\u30ed\u30b0\u3001\u66f4\u65b0\u78ba\u8a8d\u3001APK \u30c0\u30a6\u30f3\u30ed\u30fc\u30c9\u306b\u5171\u901a\u9069\u7528\u3055\u308c\u307e\u3059\u3002\u9078\u629e\u3057\u305f\u30df\u30e9\u30fc\u3092\u512a\u5148\u3057\u3001\u5931\u6557\u6642\u306f GitHub \u3078\u76f4\u63a5\u63a5\u7d9a\u3057\u307e\u3059\u3002"

    .line 183
    const-string v4, "\u4fdd\u5b58\u540e\u540c\u65f6\u7528\u4e8e\u89e3\u9501\u6e05\u5355\u3001\u66f4\u65b0\u68c0\u67e5\u548c APK \u4e0b\u8f7d\u3002\u4f18\u5148\u4f7f\u7528\u6240\u9009\u52a0\u901f\u6e90\uff0c\u5931\u8d25\u540e\u81ea\u52a8\u5c1d\u8bd5\u76f4\u8fde GitHub\u3002\u516c\u5171\u52a0\u901f\u670d\u52a1\u7531\u7b2c\u4e09\u65b9\u63d0\u4f9b\uff0c\u53ef\u6309\u7f51\u7edc\u60c5\u51b5\u5207\u6362\u3002"

    invoke-static {v1, v4, v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 186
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

    .line 183
    invoke-static/range {v1 .. v25}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 187
    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$GitHubConnectionCard$3$8;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 188
    const-string v1, "Speed testing compares catalog latency across all presets and any valid custom URL, then enables and saves the fastest route; if all fail, previous settings are kept. Minimum 30 s between tests."

    .line 189
    const-string v2, "\u901f\u5ea6\u6e2c\u5b9a\u306f\u3059\u3079\u3066\u306e\u30d7\u30ea\u30bb\u30c3\u30c8\u3068\u6709\u52b9\u306a\u30ab\u30b9\u30bf\u30e0 URL \u306e\u5fdc\u7b54\u6642\u9593\u3092\u6bd4\u8f03\u3057\u3001\u6700\u901f\u306e\u7d4c\u8def\u3092\u81ea\u52d5\u3067\u6709\u52b9\u5316\u30fb\u4fdd\u5b58\u3057\u307e\u3059\u3002\u3059\u3079\u3066\u5931\u6557\u3057\u305f\u5834\u5408\u306f\u5143\u306e\u8a2d\u5b9a\u3092\u4fdd\u6301\u3057\u307e\u3059\uff08\u518d\u6e2c\u5b9a\u306f 30 \u79d2\u9593\u9694\uff09\u3002"

    .line 187
    const-string v3, "\u6d4b\u901f\u4f1a\u6bd4\u8f83\u6240\u6709\u9884\u8bbe\u548c\u6709\u6548\u81ea\u5b9a\u4e49\u5730\u5740\u7684\u6e05\u5355\u8bf7\u6c42\u8017\u65f6\uff0c\u5b8c\u6210\u540e\u81ea\u52a8\u542f\u7528\u5e76\u4fdd\u5b58\u6700\u5feb\u7ebf\u8def\uff1b\u5168\u90e8\u5931\u8d25\u4fdd\u7559\u539f\u8bbe\u7f6e\u3002\u4e24\u6b21\u6d4b\u8bd5\u81f3\u5c11\u95f4\u9694 30 \u79d2\u3002"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 190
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

    .line 187
    invoke-static/range {v0 .. v24}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_3
    :goto_1
    return-void
.end method
