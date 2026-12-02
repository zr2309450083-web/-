.class final Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$8$1$4;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$8;->invoke(Landroidx/compose/runtime/Composer;I)V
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
.field final synthetic $assistantLines$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $hookLines$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
            ">;>;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lcom/yefeng/majmax/hookprobe/manager/DiagnosticRecord;",
            ">;>;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$8$1$4;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$8$1$4;->$hookLines$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$8$1$4;->$assistantLines$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 719
    check-cast p1, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$8$1$4;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 29

    move-object/from16 v0, p0

    move/from16 v1, p2

    and-int/lit8 v2, v1, 0x3

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1

    .line 720
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 722
    :cond_0
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_1

    .line 720
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, -0x1

    const-string v3, "com.yefeng.majmax.hookprobe.manager.LogsScreen.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:719)"

    const v4, -0x1f1ee397

    invoke-static {v4, v1, v2, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    iget-object v1, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$8$1$4;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iget-object v2, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$8$1$4;->$hookLines$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$LogsScreen$lambda$59(Landroidx/compose/runtime/MutableState;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    iget-object v3, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$8$1$4;->$assistantLines$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v3}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$LogsScreen$lambda$62(Landroidx/compose/runtime/MutableState;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    add-int/2addr v2, v3

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u5168\u90e8\u65e5\u5fd7\uff08"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u6761\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 721
    iget-object v3, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$8$1$4;->$hookLines$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v3}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$LogsScreen$lambda$59(Landroidx/compose/runtime/MutableState;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    iget-object v4, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$8$1$4;->$assistantLines$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v4}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$LogsScreen$lambda$62(Landroidx/compose/runtime/MutableState;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    add-int/2addr v3, v4

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "All logs ("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 722
    iget-object v4, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$8$1$4;->$hookLines$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v4}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$LogsScreen$lambda$59(Landroidx/compose/runtime/MutableState;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    iget-object v0, v0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$LogsScreen$8$1$4;->$assistantLines$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt;->access$LogsScreen$lambda$62(Landroidx/compose/runtime/MutableState;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/2addr v4, v0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "\u3059\u3079\u3066\u306e\u30ed\u30b0\uff08"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " \u4ef6\uff09"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 720
    invoke-static {v1, v2, v3, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/16 v27, 0x0

    const v28, 0x1fffe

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

    const/16 v24, 0x0

    const/16 v26, 0x0

    move-object/from16 v25, p1

    invoke-static/range {v4 .. v28}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_3
    :goto_1
    return-void
.end method
