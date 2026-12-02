.class public final synthetic Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# instance fields
.field public final synthetic f$0:Landroidx/compose/runtime/MutableIntState;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/runtime/MutableIntState;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$$ExternalSyntheticLambda3;->f$0:Landroidx/compose/runtime/MutableIntState;

    return-void
.end method


# virtual methods
.method public final onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt$$ExternalSyntheticLambda3;->f$0:Landroidx/compose/runtime/MutableIntState;

    invoke-static {p0, p1, p2}, Lcom/yefeng/majmax/hookprobe/manager/AiScreenKt;->$r8$lambda$0_SJ0n2H9uVVKo7sajfswFyohRY(Landroidx/compose/runtime/MutableIntState;Landroid/content/SharedPreferences;Ljava/lang/String;)V

    return-void
.end method
