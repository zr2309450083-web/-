.class final Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$UnlockCatalogCard$1$4;
.super Ljava/lang/Object;
.source "CatalogSettings.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$UnlockCatalogCard$1;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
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

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$UnlockCatalogCard$1$4;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 67
    check-cast p1, Landroidx/compose/foundation/layout/ColumnScope;

    check-cast p2, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$UnlockCatalogCard$1$4;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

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

    .line 68
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 71
    :cond_0
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto :goto_1

    .line 68
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, -0x1

    const-string v2, "com.yefeng.majmax.hookprobe.manager.UnlockCatalogCard.<anonymous>.<anonymous> (CatalogSettings.kt:67)"

    const v3, 0x438091b4

    invoke-static {v3, v0, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/manager/CatalogSettingsKt$UnlockCatalogCard$1$4;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 69
    const-string v1, "Checks the repository version on startup and downloads verified updates automatically. Offline or failed checks keep the local catalog and never affect your character, skin or MOD settings."

    .line 70
    const-string v2, "\u30a2\u30d7\u30ea\u8d77\u52d5\u6642\u306b\u30ea\u30dd\u30b8\u30c8\u30ea\u306e\u30d0\u30fc\u30b8\u30e7\u30f3\u3092\u81ea\u52d5\u78ba\u8a8d\u3057\u3001\u66f4\u65b0\u304c\u3042\u308c\u3070\u691c\u8a3c\u3057\u3066\u4fdd\u5b58\u3057\u307e\u3059\u3002\u30aa\u30d5\u30e9\u30a4\u30f3\u3084\u78ba\u8a8d\u5931\u6557\u6642\u306f\u30ed\u30fc\u30ab\u30eb\u306e\u30ab\u30bf\u30ed\u30b0\u3092\u4fdd\u6301\u3057\u3001\u30ad\u30e3\u30e9\u30fb\u30b9\u30ad\u30f3\u30fbMOD \u8a2d\u5b9a\u306b\u306f\u5f71\u97ff\u3057\u307e\u305b\u3093\u3002"

    .line 68
    const-string v3, "\u6bcf\u6b21\u5e94\u7528\u542f\u52a8\u81ea\u52a8\u68c0\u67e5\u4ed3\u5e93\u7248\u672c\uff1b\u6709\u65b0\u7248\u672c\u65f6\u81ea\u52a8\u4e0b\u8f7d\u5e76\u6821\u9a8c\u3002\u79bb\u7ebf\u6216\u68c0\u67e5\u5931\u8d25\u4f1a\u4fdd\u7559\u672c\u5730\u6e05\u5355\uff0c\u4e0d\u5f71\u54cd\u89d2\u8272\u3001\u76ae\u80a4\u9009\u62e9\u548c MOD \u8bbe\u7f6e\u3002"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 71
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

    .line 68
    invoke-static/range {v4 .. v28}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_3
    :goto_1
    return-void
.end method
