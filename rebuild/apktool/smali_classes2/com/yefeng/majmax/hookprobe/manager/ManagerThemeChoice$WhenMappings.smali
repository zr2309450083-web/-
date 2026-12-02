.class public final synthetic Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice$WhenMappings;
.super Ljava/lang/Object;
.source "ManagerTheme.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = "WhenMappings"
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


# static fields
.field public static final synthetic $EnumSwitchMapping$0:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->values()[Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->SYSTEM:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->LIGHT:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->DARK:Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerThemeChoice$WhenMappings;->$EnumSwitchMapping$0:[I

    return-void
.end method
