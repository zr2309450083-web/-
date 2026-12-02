.class public final Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$lambda$50$lambda$49$$inlined$onDispose$1;
.super Ljava/lang/Object;
.source "Effects.kt"

# interfaces
.implements Landroidx/compose/runtime/DisposableEffectResult;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt;->AiScreen(Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEffects.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Effects.kt\nandroidx/compose/runtime/DisposableEffectScope$onDispose$1\n+ 2 AiScreen.kt\ncom/yefeng/majmax/hookprobe/manager/AiScreenKt\n*L\n1#1,490:1\n111#2:491\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004\u00b8\u0006\u0000"
    }
    d2 = {
        "androidx/compose/runtime/DisposableEffectScope$onDispose$1",
        "Landroidx/compose/runtime/DisposableEffectResult;",
        "dispose",
        "",
        "runtime_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $listener$inlined:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

.field final synthetic $preferences$inlined:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V
    .locals 0

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$lambda$50$lambda$49$$inlined$onDispose$1;->$preferences$inlined:Landroid/content/SharedPreferences;

    iput-object p2, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$lambda$50$lambda$49$$inlined$onDispose$1;->$listener$inlined:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public dispose()V
    .locals 1

    .line 491
    iget-object v0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$lambda$50$lambda$49$$inlined$onDispose$1;->$preferences$inlined:Landroid/content/SharedPreferences;

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$AiScreen$lambda$50$lambda$49$$inlined$onDispose$1;->$listener$inlined:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    return-void
.end method
