.class final Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$3;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3;->invoke(Landroidx/compose/runtime/Composer;I)V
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

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\ncom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$3\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,1180:1\n149#2:1181\n149#2:1182\n*S KotlinDebug\n*F\n+ 1 MainActivity.kt\ncom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$3\n*L\n661#1:1181\n662#1:1182\n*E\n"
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
.field final synthetic $displayTime:Ljava/lang/String;

.field final synthetic $expanded$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field final synthetic $log:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Landroidx/compose/runtime/MutableState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
            "Ljava/lang/String;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$3;->$log:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$3;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$3;->$displayTime:Ljava/lang/String;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$3;->$expanded$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 660
    check-cast p1, Landroidx/compose/foundation/layout/ColumnScope;

    check-cast p2, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$3;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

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

    .line 661
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 697
    :cond_0
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_2

    .line 661
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, -0x1

    const-string v3, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:660)"

    const v4, -0x4ef3859b

    invoke-static {v4, v1, v2, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    sget-object v1, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    const/16 v2, 0x8

    int-to-float v2, v2

    .line 1181
    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    .line 661
    invoke-virtual {v1, v2}, Landroidx/compose/foundation/layout/Arrangement;->spacedBy-0680j_4(F)Landroidx/compose/foundation/layout/Arrangement$HorizontalOrVertical;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Landroidx/compose/foundation/layout/Arrangement$Horizontal;

    .line 662
    sget-object v1, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    const/4 v3, 0x4

    int-to-float v3, v3

    .line 1182
    invoke-static {v3}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    .line 662
    invoke-virtual {v1, v3}, Landroidx/compose/foundation/layout/Arrangement;->spacedBy-0680j_4(F)Landroidx/compose/foundation/layout/Arrangement$HorizontalOrVertical;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Landroidx/compose/foundation/layout/Arrangement$Vertical;

    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$3$1;

    iget-object v4, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$3;->$displayTime:Ljava/lang/String;

    iget-object v5, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$3;->$log:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    invoke-direct {v1, v4, v5}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$3$1;-><init>(Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;)V

    const v4, -0x66bdfbf6

    const/4 v15, 0x1

    const/16 v13, 0x36

    invoke-static {v4, v15, v1, v14, v13}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Lkotlin/jvm/functions/Function3;

    const v9, 0x1801b0

    const/16 v10, 0x39

    const/4 v1, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 v8, p2

    .line 661
    invoke-static/range {v1 .. v10}, Landroidx/compose/foundation/layout/FlowLayoutKt;->FlowRow(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/foundation/layout/Arrangement$Vertical;IILandroidx/compose/foundation/layout/FlowRowOverflow;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    .line 669
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$3;->$log:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$3;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-static {v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLogQueryKt;->summary(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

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

    const/16 v16, 0x0

    move-object/from16 v13, v16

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

    .line 670
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$3;->$expanded$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3;->access$invoke$lambda$31$lambda$30$lambda$29$lambda$28$lambda$23(Landroidx/compose/runtime/MutableState;)Z

    move-result v1

    if-eqz v1, :cond_3

    const v1, 0x10c0b038

    move-object/from16 v15, p2

    invoke-interface {v15, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    .line 671
    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$3$2;

    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$3;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$3;->$log:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    invoke-direct {v1, v2, v0}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$3$2;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;)V

    const v0, -0x6f08e7dd

    const/16 v2, 0x36

    const/4 v3, 0x1

    invoke-static {v0, v3, v1, v15, v2}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    check-cast v0, Lkotlin/jvm/functions/Function2;

    const/16 v1, 0x30

    const/4 v2, 0x0

    invoke-static {v2, v0, v15, v1, v3}, Landroidx/compose/foundation/text/selection/SelectionContainerKt;->SelectionContainer(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    .line 670
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    goto :goto_1

    :cond_3
    move-object/from16 v15, p2

    const v1, 0x10d5d234

    .line 692
    invoke-interface {v15, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    .line 693
    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$3;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    const-string v1, "Tap to see details"

    .line 694
    const-string v2, "\u30bf\u30c3\u30d7\u3067\u8a3a\u65ad\u306e\u8a73\u7d30\u3092\u8868\u793a"

    .line 693
    const-string v3, "\u70b9\u6309\u67e5\u770b\u8bca\u65ad\u8be6\u60c5"

    invoke-static {v0, v3, v1, v2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 695
    sget-object v1, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v2, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v1, v15, v2}, Landroidx/compose/material3/MaterialTheme;->getTypography(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/Typography;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/compose/material3/Typography;->getLabelSmall()Landroidx/compose/ui/text/TextStyle;

    move-result-object v20

    .line 696
    sget-object v1, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v2, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v1, v15, v2}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/compose/material3/ColorScheme;->getOnSurfaceVariant-0d7_KjU()J

    move-result-wide v2

    const/16 v23, 0x0

    const v24, 0xfffa

    const/4 v1, 0x0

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

    const/16 v22, 0x0

    move-object/from16 v21, p2

    .line 693
    invoke-static/range {v0 .. v24}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 692
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    :goto_1
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_4
    :goto_2
    return-void
.end method
