.class public final Lcom/yefeng/majmax/hookprobe/manager/HideHandleSettings;
.super Ljava/lang/Object;
.source "HideHandleSettings.java"


# static fields
.field public static final KEY_HIDDEN:Ljava/lang/String; = "hideHandle"

.field public static final PREFS:Ljava/lang/String; = "majmax-game-drawer"

.field public static final RECORD_OFF:Ljava/lang/String; = "{\"majmax.hideHandle\":false}"

.field public static final RECORD_ON:Ljava/lang/String; = "{\"majmax.hideHandle\":true}"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static describe(Z)Ljava/lang/String;
    .locals 0

    if-eqz p0, :cond_0

    .line 89
    const-string p0, "hidden"

    goto :goto_0

    :cond_0
    const-string p0, "visible"

    :goto_0
    return-object p0
.end method

.method public static hidden(Landroid/content/Context;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 50
    :cond_0
    :try_start_0
    const-string v1, "majmax-game-drawer"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "hideHandle"

    .line 51
    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    return v0
.end method

.method public static save(Landroid/content/Context;Z)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 77
    :cond_0
    :try_start_0
    const-string v1, "majmax-game-drawer"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "hideHandle"

    .line 78
    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    if-eqz v0, :cond_1

    goto :goto_0

    .line 84
    :cond_1
    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/HideHandleSettings;->hidden(Landroid/content/Context;)Z

    move-result p1

    :goto_0
    return p1
.end method
