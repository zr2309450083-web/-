.class final Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$6$1$1;
.super Ljava/lang/Object;
.source "AiScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$6$1;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nAiScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AiScreen.kt\ncom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$6$1$1\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,686:1\n149#2:687\n*S KotlinDebug\n*F\n+ 1 AiScreen.kt\ncom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$6$1$1\n*L\n478#1:687\n*E\n"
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

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$6$1$1;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 472
    check-cast p1, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$6$1$1;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 25

    move-object/from16 v15, p1

    move/from16 v0, p2

    and-int/lit8 v1, v0, 0x3

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    .line 473
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 479
    :cond_0
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto :goto_1

    .line 473
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, -0x1

    const-string v2, "com.yefeng.majmax.hookprobe.manager.AiScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (AiScreen.kt:472)"

    const v3, -0x20a0ec33

    invoke-static {v3, v0, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$5$1$6$1$1;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    .line 476
    const-string v1, "Experimental Mortal supports four-player v3 (934\u00d734 \u2192 46), four-player v4 (1012\u00d734 \u2192 46) and sanma v4 (775\u00d734 \u2192 44). Compatible models can use unattended mode when enabled manually. Features include approximations and have not passed full upstream parity validation."

    .line 477
    const-string v2, "\u8a66\u9a13\u7684\u306a Mortal \u306f\u56db\u4eba\u6253\u3061 v3\uff08934\u00d734 \u2192 46\uff09\u3001\u56db\u4eba\u6253\u3061 v4\uff081012\u00d734 \u2192 46\uff09\u3001\u4e09\u4eba\u6253\u3061 v4\uff08775\u00d734 \u2192 44\uff09\u306b\u5bfe\u5fdc\u3057\u307e\u3059\u3002\u4e92\u63db\u30e2\u30c7\u30eb\u3067\u306f\u653e\u7f6e\u30e2\u30fc\u30c9\u3092\u624b\u52d5\u3067\u6709\u52b9\u306b\u3067\u304d\u307e\u3059\u3002\u7279\u5fb4\u91cf\u306b\u306f\u8fd1\u4f3c\u8a08\u7b97\u304c\u542b\u307e\u308c\u3001\u4e0a\u6d41\u3068\u306e\u5b8c\u5168\u306a\u4e00\u81f4\u691c\u8a3c\u306f\u672a\u5b8c\u4e86\u3067\u3059\u3002"

    .line 473
    const-string v3, "\u5b9e\u9a8c\u6027 Mortal \u652f\u6301\u56db\u9ebb v3\uff08934\u00d734 \u2192 46\uff09\u3001\u56db\u9ebb v4\uff081012\u00d734 \u2192 46\uff09\u53ca\u4e09\u9ebb v4\uff08775\u00d734 \u2192 44\uff09\u3002\u517c\u5bb9\u6a21\u578b\u53ef\u624b\u52a8\u5f00\u542f\u65e0\u4eba\u503c\u5b88\uff1b\u7279\u5f81\u542b\u8fd1\u4f3c\u8ba1\u7b97\uff0c\u5c1a\u672a\u5b8c\u6210\u4e0e\u4e0a\u6e38\u7684\u5b8c\u6574\u4e00\u81f4\u6027\u9a8c\u8bc1\u3002"

    const-string v4, "\u5be6\u9a57\u6027 Mortal \u652f\u63f4\u56db\u9ebb v3\uff08934\u00d734 \u2192 46\uff09\u3001\u56db\u9ebb v4\uff081012\u00d734 \u2192 46\uff09\u53ca\u4e09\u9ebb v4\uff08775\u00d734 \u2192 44\uff09\u3002\u76f8\u5bb9\u6a21\u578b\u53ef\u624b\u52d5\u958b\u555f\u7121\u4eba\u503c\u5b88\uff1b\u7279\u5fb5\u542b\u8fd1\u4f3c\u8a08\u7b97\uff0c\u5c1a\u672a\u5b8c\u6210\u8207\u4e0a\u6e38\u7684\u5b8c\u6574\u4e00\u81f4\u6027\u9a57\u8b49\u3002"

    invoke-static {v0, v3, v4, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt;->access$policyCopy(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 478
    sget-object v1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v1, Landroidx/compose/ui/Modifier;

    const/16 v2, 0x10

    int-to-float v2, v2

    .line 687
    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    .line 478
    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/PaddingKt;->padding-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v1

    sget-object v2, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v3, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v2, v15, v3}, Landroidx/compose/material3/MaterialTheme;->getTypography(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/Typography;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/material3/Typography;->getBodySmall()Landroidx/compose/ui/text/TextStyle;

    move-result-object v20

    .line 479
    sget-object v2, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v3, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v2, v15, v3}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/material3/ColorScheme;->getOnTertiaryContainer-0d7_KjU()J

    move-result-wide v2

    const/16 v23, 0x0

    const v24, 0xfff8

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/16 v16, 0x0

    move/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v22, 0x30

    move-object/from16 v21, p1

    .line 473
    invoke-static/range {v0 .. v24}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_3
    :goto_1
    return-void
.end method
