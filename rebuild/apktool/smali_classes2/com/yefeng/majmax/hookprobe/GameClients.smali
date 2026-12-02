.class public final Lcom/yefeng/majmax/hookprobe/GameClients;
.super Ljava/lang/Object;
.source "GameClients.java"


# static fields
.field public static final CHINA:Ljava/lang/String; = "com.soulgamechst.majsoul"

.field public static final GLOBAL:Ljava/lang/String; = "com.YoStarEN.MahjongSoul"

.field public static final JAPAN:Ljava/lang/String; = "com.YoStarJP.MajSoul"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static packageForUid(Landroid/content/Context;I)Ljava/lang/String;
    .locals 7

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    if-gez p1, :cond_0

    goto :goto_2

    .line 25
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 28
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    if-nez v1, :cond_1

    return-object v0

    .line 33
    :cond_1
    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_4

    aget-object v5, v1, v4

    .line 34
    invoke-static {v5}, Lcom/yefeng/majmax/hookprobe/GameClients;->supports(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_1

    .line 36
    :cond_2
    :try_start_1
    invoke-virtual {p0, v5, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v6

    iget v6, v6, Landroid/content/pm/ApplicationInfo;->uid:I
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    if-ne v6, p1, :cond_3

    return-object v5

    :catch_0
    :cond_3
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :catch_1
    :cond_4
    :goto_2
    return-object v0
.end method

.method public static packages()[Ljava/lang/String;
    .locals 3

    const/4 v0, 0x3

    .line 19
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "com.soulgamechst.majsoul"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "com.YoStarEN.MahjongSoul"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "com.YoStarJP.MajSoul"

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static supports(Ljava/lang/String;)Z
    .locals 1

    .line 15
    const-string v0, "com.soulgamechst.majsoul"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "com.YoStarEN.MahjongSoul"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "com.YoStarJP.MajSoul"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method
