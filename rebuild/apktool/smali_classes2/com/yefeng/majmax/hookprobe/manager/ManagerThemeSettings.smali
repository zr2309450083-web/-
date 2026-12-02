.class public final Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeSettings;
.super Ljava/lang/Object;
.source "ManagerTheme.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007J\u0016\u0010\u0008\u001a\u00020\t2\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\n\u001a\u00020\u0005\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeSettings;",
        "",
        "<init>",
        "()V",
        "read",
        "Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;",
        "context",
        "Landroid/content/Context;",
        "save",
        "",
        "choice",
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
.field public static final $stable:I

.field public static final INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeSettings;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeSettings;

    invoke-direct {v0}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeSettings;-><init>()V

    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeSettings;->INSTANCE:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeSettings;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final read(Landroid/content/Context;)Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;
    .locals 2

    const-string p0, "context"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 49
    sget-object p0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->Companion:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice$Companion;

    .line 50
    const-string v0, "manager-theme"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "theme"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 49
    invoke-virtual {p0, p1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice$Companion;->fromTag(Ljava/lang/String;)Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    move-result-object p0

    return-object p0
.end method

.method public final save(Landroid/content/Context;Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;)V
    .locals 1

    const-string p0, "context"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "choice"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 52
    const-string p0, "manager-theme"

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "theme"

    invoke-virtual {p2}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->getTag()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
