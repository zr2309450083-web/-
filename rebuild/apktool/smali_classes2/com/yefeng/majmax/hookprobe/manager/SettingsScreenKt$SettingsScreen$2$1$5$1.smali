.class final Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$5$1;
.super Ljava/lang/Object;
.source "SettingsScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$5;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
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
.field final synthetic $embedded$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field final synthetic $onEmbed:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$5$1;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$5$1;->$onEmbed:Lkotlin/jvm/functions/Function0;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$5$1;->$embedded$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 107
    check-cast p1, Landroidx/compose/foundation/layout/ColumnScope;

    check-cast p2, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$5$1;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
    .locals 10

    const-string v0, "$this$ManagerCard"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 p1, p3, 0x11

    const/16 v0, 0x10

    if-ne p1, v0, :cond_1

    .line 108
    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 110
    :cond_0
    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto :goto_1

    .line 108
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, -0x1

    const-string v0, "com.yefeng.majmax.hookprobe.manager.SettingsScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous> (SettingsScreen.kt:107)"

    const v1, 0x624015d5

    invoke-static {v1, p3, p1, v0}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$5$1;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    const-string p3, "LSPatch module embedding"

    const-string v0, "LSPatch \u57cb\u3081\u8fbc\u307f"

    const-string v1, "LSPatch \u5d4c\u5165\u6a21\u5757"

    invoke-static {p1, v1, p3, v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageKt;->tr(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 109
    iget-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$5$1;->$embedded$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt;->access$SettingsScreen$lambda$5(Landroidx/compose/runtime/MutableState;)Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;

    move-result-object p1

    iget-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$5$1;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-static {p1, p3}, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt;->access$embeddedSummary(Lcom/yefeng/majmax/hookprobe/manager/EmbeddingInspection;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)Ljava/lang/String;

    move-result-object v3

    sget-object p1, Landroidx/compose/material/icons/Icons;->INSTANCE:Landroidx/compose/material/icons/Icons;

    invoke-virtual {p1}, Landroidx/compose/material/icons/Icons;->getDefault()Landroidx/compose/material/icons/Icons$Filled;

    move-result-object p1

    invoke-static {p1}, Landroidx/compose/material/icons/filled/ExtensionKt;->getExtension(Landroidx/compose/material/icons/Icons$Filled;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v4

    iget-object v5, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$5$1;->$onEmbed:Lkotlin/jvm/functions/Function0;

    .line 110
    new-instance p1, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$5$1$1;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$5$1;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-direct {p1, p0}, Lcom/yefeng/majmax/hookprobe/manager/SettingsScreenKt$SettingsScreen$2$1$5$1$1;-><init>(Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V

    const/16 p0, 0x36

    const p3, 0x1b55288d

    const/4 v0, 0x1

    invoke-static {p3, v0, p1, p2, p0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object p0

    move-object v6, p0

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/16 v8, 0x6000

    const/4 v9, 0x0

    move-object v7, p2

    .line 108
    invoke-static/range {v2 .. v9}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLayoutKt;->ManagerSettingRow(Ljava/lang/String;Ljava/lang/String;Landroidx/compose/ui/graphics/vector/ImageVector;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_3
    :goto_1
    return-void
.end method
