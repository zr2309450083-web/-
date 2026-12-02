.class public final Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayModeSettings;
.super Ljava/lang/Object;
.source "AssistantDisplayMode.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nJ\u0016\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\r\u001a\u00020\u0008J\u0016\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\r\u001a\u00020\u0008R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayModeSettings;",
        "",
        "<init>",
        "()V",
        "PREFS",
        "",
        "KEY_MODE",
        "read",
        "Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;",
        "context",
        "Landroid/content/Context;",
        "save",
        "",
        "mode",
        "selectedIs",
        "",
        "MajsoulHookProbe_arm64Release"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I = 0x0

.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayModeSettings;

.field private static final KEY_MODE:Ljava/lang/String; = "mode"

.field private static final PREFS:Ljava/lang/String; = "assistant-display"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayModeSettings;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayModeSettings;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayModeSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayModeSettings;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final read(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;
    .locals 1

    const-string p0, "context"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    const-string p0, "assistant-display"

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 59
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;->HOOK:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    invoke-virtual {p1}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;->getWire()Ljava/lang/String;

    move-result-object p1

    const-string v0, "mode"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 60
    sget-object p1, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;->Companion:Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode$Companion;

    invoke-virtual {p1, p0}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode$Companion;->fromWire(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    move-result-object p0

    return-object p0
.end method

.method public final save(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;)V
    .locals 7

    const-string p0, "context"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "mode"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 71
    const-string v0, "assistant-display"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 72
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;->getWire()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 73
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;

    .line 74
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;->getWire()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    .line 75
    const-string p2, "overlayPermission"

    invoke-static {p1}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    invoke-virtual {p0, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    .line 76
    const-string p2, "appliesTo"

    const-string v0, "next-start"

    invoke-virtual {p0, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    const-string p0, "put(...)"

    invoke-static {v6, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 73
    const-string v3, "INFO"

    const-string v4, "assistant.display"

    const-string v5, "MODE_SELECTED"

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Lcom/yefeng/majmax/hookprobe/manager/DiagnosticsStore;->appendAssistant(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public final selectedIs(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;)Z
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mode"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 83
    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayModeSettings;->read(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/AssistantDisplayMode;

    move-result-object p0

    if-ne p0, p2, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
