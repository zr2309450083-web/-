.class public final synthetic Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice$WhenMappings;
.super Ljava/lang/Object;
.source "ManagerLanguage.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;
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

    invoke-static {}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->values()[Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->SYSTEM:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->SIMPLIFIED:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->TRADITIONAL:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->ENGLISH:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :try_start_4
    sget-object v1, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->JAPANESE:Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;

    invoke-virtual {v1}, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    sput-object v0, Lcom/yefeng/majmax/hookprobe/manager/ManagerLanguageChoice$WhenMappings;->$EnumSwitchMapping$0:[I

    return-void
.end method
