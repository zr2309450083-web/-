.class final Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$1;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4;->invoke(Landroidx/compose/runtime/Composer;I)V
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
.field final synthetic $context:Landroid/content/Context;

.field final synthetic $embedOpen$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

.field final synthetic $languageChoice:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

.field final synthetic $languageMenu$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $secondary:Z


# direct methods
.method constructor <init>(ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    iput-boolean p1, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$1;->$secondary:Z

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$1;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$1;->$embedOpen$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$1;->$languageMenu$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$1;->$languageChoice:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    iput-object p6, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$1;->$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 271
    check-cast p1, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$1;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 12

    and-int/lit8 v2, p2, 0x3

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1

    .line 272
    invoke-interface {p1}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 302
    :cond_0
    invoke-interface {p1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto :goto_1

    .line 272
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, -0x1

    const-string v3, "com.yefeng.majmax.hookprobe.manager.HookManagerApp.<anonymous>.<anonymous> (MainActivity.kt:271)"

    const v4, 0x417bc9f6

    invoke-static {v4, p2, v2, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 278
    :cond_2
    new-instance v1, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$1$1;

    iget-boolean v2, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$1;->$secondary:Z

    iget-object v3, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$1;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-direct {v1, v2, v3}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$1$1;-><init>(ZLcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V

    const v2, -0x7babe4e

    const/4 v3, 0x1

    const/16 v4, 0x36

    invoke-static {v2, v3, v1, p1, v4}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    check-cast v1, Lkotlin/jvm/functions/Function2;

    .line 273
    new-instance v2, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$1$2;

    iget-boolean v5, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$1;->$secondary:Z

    iget-object v6, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$1;->$embedOpen$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$1;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    invoke-direct {v2, v5, v6, v7}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$1$2;-><init>(ZLandroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;)V

    const v5, -0x3bcdd290

    invoke-static {v5, v3, v2, p1, v4}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v2

    check-cast v2, Lkotlin/jvm/functions/Function2;

    .line 290
    new-instance v5, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$1$3;

    iget-object v6, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$1;->$languageMenu$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$1;->$languageChoice:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    iget-object v9, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$1;->$language:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;

    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$1;->$context:Landroid/content/Context;

    invoke-direct {v5, v6, v7, v9, v0}, Lcom/yefeng/majmax/hookprobe/manager/MainActivityKt$HookManagerApp$4$1$3;-><init>(Landroidx/compose/runtime/MutableState;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguage;Landroid/content/Context;)V

    const v0, -0x6f0f9d59

    invoke-static {v0, v3, v5, p1, v4}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lkotlin/jvm/functions/Function3;

    const/16 v9, 0xd86

    const/16 v10, 0xf2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v11, 0x0

    move-object v0, v1

    move-object v1, v4

    move v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v11

    move-object v8, p1

    .line 272
    invoke-static/range {v0 .. v10}, Landroidx/compose/material3/AppBarKt;->TopAppBar-GHTll3U(Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function3;FLandroidx/compose/foundation/layout/WindowInsets;Landroidx/compose/material3/TopAppBarColors;Landroidx/compose/material3/TopAppBarScrollBehavior;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_3
    :goto_1
    return-void
.end method
