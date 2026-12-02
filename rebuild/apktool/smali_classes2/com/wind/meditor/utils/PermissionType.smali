.class public final enum Lcom/wind/meditor/utils/PermissionType;
.super Ljava/lang/Enum;
.source "PermissionType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/wind/meditor/utils/PermissionType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/wind/meditor/utils/PermissionType;

.field public static final enum COMPONENT_PERMISSION:Lcom/wind/meditor/utils/PermissionType;

.field public static final enum DECLARED_PERMISSION:Lcom/wind/meditor/utils/PermissionType;

.field public static final enum USES_PERMISSION:Lcom/wind/meditor/utils/PermissionType;


# direct methods
.method private static synthetic $values()[Lcom/wind/meditor/utils/PermissionType;
    .locals 3

    .line 3
    sget-object v0, Lcom/wind/meditor/utils/PermissionType;->USES_PERMISSION:Lcom/wind/meditor/utils/PermissionType;

    sget-object v1, Lcom/wind/meditor/utils/PermissionType;->DECLARED_PERMISSION:Lcom/wind/meditor/utils/PermissionType;

    sget-object v2, Lcom/wind/meditor/utils/PermissionType;->COMPONENT_PERMISSION:Lcom/wind/meditor/utils/PermissionType;

    filled-new-array {v0, v1, v2}, [Lcom/wind/meditor/utils/PermissionType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 4
    new-instance v0, Lcom/wind/meditor/utils/PermissionType;

    const-string v1, "USES_PERMISSION"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/wind/meditor/utils/PermissionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/wind/meditor/utils/PermissionType;->USES_PERMISSION:Lcom/wind/meditor/utils/PermissionType;

    .line 5
    new-instance v0, Lcom/wind/meditor/utils/PermissionType;

    const-string v1, "DECLARED_PERMISSION"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/wind/meditor/utils/PermissionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/wind/meditor/utils/PermissionType;->DECLARED_PERMISSION:Lcom/wind/meditor/utils/PermissionType;

    .line 6
    new-instance v0, Lcom/wind/meditor/utils/PermissionType;

    const-string v1, "COMPONENT_PERMISSION"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/wind/meditor/utils/PermissionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/wind/meditor/utils/PermissionType;->COMPONENT_PERMISSION:Lcom/wind/meditor/utils/PermissionType;

    .line 3
    invoke-static {}, Lcom/wind/meditor/utils/PermissionType;->$values()[Lcom/wind/meditor/utils/PermissionType;

    move-result-object v0

    sput-object v0, Lcom/wind/meditor/utils/PermissionType;->$VALUES:[Lcom/wind/meditor/utils/PermissionType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/wind/meditor/utils/PermissionType;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 3
    const-class v0, Lcom/wind/meditor/utils/PermissionType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/wind/meditor/utils/PermissionType;

    return-object p0
.end method

.method public static values()[Lcom/wind/meditor/utils/PermissionType;
    .locals 1

    .line 3
    sget-object v0, Lcom/wind/meditor/utils/PermissionType;->$VALUES:[Lcom/wind/meditor/utils/PermissionType;

    invoke-virtual {v0}, [Lcom/wind/meditor/utils/PermissionType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/wind/meditor/utils/PermissionType;

    return-object v0
.end method
