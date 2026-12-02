.class public final Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$invoke$lambda$31$lambda$30$lambda$29$$inlined$items$3;
.super Lkotlin/jvm/internal/Lambda;
.source "LazyDsl.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function4;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3;->invoke(Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function4<",
        "Landroidx/compose/foundation/lazy/LazyItemScope;",
        "Ljava/lang/Integer;",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLazyDsl.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LazyDsl.kt\nandroidx/compose/foundation/lazy/LazyDslKt$items$4\n+ 2 MainActivity.kt\ncom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3\n+ 3 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,433:1\n650#2:434\n651#2:441\n652#2,6:448\n660#2:460\n699#2:467\n1225#3,6:435\n1225#3,6:442\n1225#3,6:454\n1225#3,6:461\n*S KotlinDebug\n*F\n+ 1 MainActivity.kt\ncom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3\n*L\n650#1:435,6\n651#1:442,6\n657#1:454,6\n660#1:461,6\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0016\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\u0010\u0000\u001a\u00020\u0001\"\u0004\u0008\u0000\u0010\u0002*\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u000b\u00a2\u0006\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "<anonymous>",
        "",
        "T",
        "Landroidx/compose/foundation/lazy/LazyItemScope;",
        "it",
        "",
        "invoke",
        "(Landroidx/compose/foundation/lazy/LazyItemScope;ILandroidx/compose/runtime/Composer;I)V",
        "androidx/compose/foundation/lazy/LazyDslKt$items$4"
    }
    k = 0x3
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $items:Ljava/util/List;

.field final synthetic $language$inlined:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;


# direct methods
.method public constructor <init>(Ljava/util/List;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V
    .locals 0

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$invoke$lambda$31$lambda$30$lambda$29$$inlined$items$3;->$items:Ljava/util/List;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$invoke$lambda$31$lambda$30$lambda$29$$inlined$items$3;->$language$inlined:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    const/4 p1, 0x4

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 152
    check-cast p1, Landroidx/compose/foundation/lazy/LazyItemScope;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    check-cast p3, Landroidx/compose/runtime/Composer;

    check-cast p4, Ljava/lang/Number;

    invoke-virtual {p4}, Ljava/lang/Number;->intValue()I

    move-result p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$invoke$lambda$31$lambda$30$lambda$29$$inlined$items$3;->invoke(Landroidx/compose/foundation/lazy/LazyItemScope;ILandroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/foundation/lazy/LazyItemScope;ILandroidx/compose/runtime/Composer;I)V
    .locals 9

    const-string v2, "C152@7074L22:LazyDsl.kt#428nma"

    invoke-static {p3, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v2, p4, 0x6

    if-nez v2, :cond_1

    invoke-interface {p3, p1}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    or-int/2addr v2, p4

    goto :goto_1

    :cond_1
    move v2, p4

    :goto_1
    and-int/lit8 v3, p4, 0x30

    if-nez v3, :cond_3

    invoke-interface {p3, p2}, Landroidx/compose/runtime/Composer;->changed(I)Z

    move-result v3

    if-eqz v3, :cond_2

    const/16 v3, 0x20

    goto :goto_2

    :cond_2
    const/16 v3, 0x10

    :goto_2
    or-int/2addr v2, v3

    :cond_3
    and-int/lit16 v3, v2, 0x93

    const/16 v4, 0x92

    if-ne v3, v4, :cond_5

    .line 153
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v3

    if-nez v3, :cond_4

    goto :goto_3

    :cond_4
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_5

    :cond_5
    :goto_3
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v3

    if-eqz v3, :cond_6

    const/4 v3, -0x1

    const-string v4, "androidx.compose.foundation.lazy.items.<anonymous> (LazyDsl.kt:152)"

    const v5, -0x25b7f321

    invoke-static {v5, v2, v3, v4}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_6
    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$invoke$lambda$31$lambda$30$lambda$29$$inlined$items$3;->$items:Ljava/util/List;

    invoke-interface {v2, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;

    const v1, 0x54f971cd

    .line 434
    invoke-interface {p3, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-virtual {v8}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getSession()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getSeq()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v8}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getCode()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    const v2, 0x3c8c2754

    invoke-interface {p3, v2}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    .line 435
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v2

    .line 436
    sget-object v3, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v3}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v3

    if-ne v2, v3, :cond_7

    .line 434
    sget-object v2, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$expanded$2$1;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$expanded$2$1;

    check-cast v2, Lkotlin/jvm/functions/Function0;

    .line 438
    invoke-interface {p3, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 434
    :cond_7
    move-object v4, v2

    check-cast v4, Lkotlin/jvm/functions/Function0;

    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    const/16 v6, 0xc00

    const/4 v7, 0x6

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v5, p3

    invoke-static/range {v1 .. v7}, Landroidx/compose/runtime/saveable/RememberSaveableKt;->rememberSaveable([Ljava/lang/Object;Landroidx/compose/runtime/saveable/Saver;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/compose/runtime/MutableState;

    .line 441
    invoke-virtual {v8}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getTimeUtcMs()J

    move-result-wide v2

    const v4, 0x3c8c300f

    invoke-interface {p3, v4}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface {p3, v2, v3}, Landroidx/compose/runtime/Composer;->changed(J)Z

    move-result v2

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$invoke$lambda$31$lambda$30$lambda$29$$inlined$items$3;->$language$inlined:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-interface {p3, v3}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v2, v3

    .line 442
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_8

    .line 443
    sget-object v2, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v2}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v2

    if-ne v3, v2, :cond_9

    .line 441
    :cond_8
    invoke-virtual {v8}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getTimeUtcMs()J

    move-result-wide v2

    iget-object v4, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$invoke$lambda$31$lambda$30$lambda$29$$inlined$items$3;->$language$inlined:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-static {v2, v3, v4}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->formatManagerDateTime(JLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object v3

    .line 445
    invoke-interface {p3, v3}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 441
    :cond_9
    check-cast v3, Ljava/lang/String;

    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 448
    invoke-virtual {v8}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;->getLevel()Ljava/lang/String;

    move-result-object v2

    .line 449
    const-string v4, "ERROR"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    const v2, 0x3c8c4980

    invoke-interface {p3, v2}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    sget-object v2, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v4, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v2, p3, v4}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/material3/ColorScheme;->getError-0d7_KjU()J

    move-result-wide v4

    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    goto :goto_4

    .line 450
    :cond_a
    const-string v4, "WARN"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    const v2, 0x3c8c5243

    invoke-interface {p3, v2}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    sget-object v2, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v4, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v2, p3, v4}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/material3/ColorScheme;->getTertiary-0d7_KjU()J

    move-result-wide v4

    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    goto :goto_4

    :cond_b
    const v2, 0x3c8c5b22

    .line 451
    invoke-interface {p3, v2}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    sget-object v2, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v4, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v2, p3, v4}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/material3/ColorScheme;->getOutline-0d7_KjU()J

    move-result-wide v4

    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 453
    :goto_4
    sget-object v2, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v2, Landroidx/compose/ui/Modifier;

    sget-object v6, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayout;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLayout;

    invoke-virtual {v6}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayout;->getCardShape()Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v6

    check-cast v6, Landroidx/compose/ui/graphics/Shape;

    invoke-static {v2, v6}, Landroidx/compose/ui/draw/ClipKt;->clip(Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;

    move-result-object v2

    const v6, 0x3c8c6cb4

    invoke-interface {p3, v6}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface {p3, v4, v5}, Landroidx/compose/runtime/Composer;->changed(J)Z

    move-result v6

    .line 454
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v7

    if-nez v6, :cond_c

    .line 455
    sget-object v6, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v6}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v6

    if-ne v7, v6, :cond_d

    .line 453
    :cond_c
    new-instance v6, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$1$1;

    invoke-direct {v6, v4, v5}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$1$1;-><init>(J)V

    move-object v7, v6

    check-cast v7, Lkotlin/jvm/functions/Function1;

    .line 457
    invoke-interface {p3, v7}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 453
    :cond_d
    check-cast v7, Lkotlin/jvm/functions/Function1;

    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    invoke-static {v2, v7}, Landroidx/compose/ui/draw/DrawModifierKt;->drawWithContent(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;)Landroidx/compose/ui/Modifier;

    move-result-object v2

    const v4, 0x3c8c80d3

    invoke-interface {p3, v4}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface {p3, v1}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v4

    .line 461
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v5

    if-nez v4, :cond_e

    .line 462
    sget-object v4, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v4}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v4

    if-ne v5, v4, :cond_f

    .line 460
    :cond_e
    new-instance v4, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$2$1;

    invoke-direct {v4, v1}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$2$1;-><init>(Landroidx/compose/runtime/MutableState;)V

    move-object v5, v4

    check-cast v5, Lkotlin/jvm/functions/Function0;

    .line 464
    invoke-interface {p3, v5}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 460
    :cond_f
    move-object v4, v5

    check-cast v4, Lkotlin/jvm/functions/Function0;

    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    new-instance v5, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$3;

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$invoke$lambda$31$lambda$30$lambda$29$$inlined$items$3;->$language$inlined:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-direct {v5, v8, v0, v3, v1}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$3$1$2$1$3$3;-><init>(Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Landroidx/compose/runtime/MutableState;)V

    const/16 v0, 0x36

    const v1, -0x4ef3859b

    const/4 v3, 0x1

    invoke-static {v1, v3, v5, p3, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lkotlin/jvm/functions/Function3;

    const/16 v5, 0xc00

    const/4 v6, 0x2

    const/4 v1, 0x0

    move-object v0, v2

    move-object v2, v4

    move-object v4, p3

    .line 453
    invoke-static/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt;->ManagerCard(Landroidx/compose/ui/Modifier;Landroidx/compose/material3/CardColors;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 153
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_10
    :goto_5
    return-void
.end method
