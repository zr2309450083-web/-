.class public final enum Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;
.super Ljava/lang/Enum;
.source "SigningOptions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/build/apkzlib/sign/SigningOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Validation"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

.field public static final enum ALWAYS_VALIDATE:Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

.field public static final enum ASSUME_INVALID:Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

.field public static final enum ASSUME_VALID:Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;


# direct methods
.method private static synthetic $values()[Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;
    .locals 3

    .line 93
    sget-object v0, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;->ALWAYS_VALIDATE:Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    sget-object v1, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;->ASSUME_VALID:Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    sget-object v2, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;->ASSUME_INVALID:Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    filled-new-array {v0, v1, v2}, [Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 95
    new-instance v0, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    const-string v1, "ALWAYS_VALIDATE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;->ALWAYS_VALIDATE:Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    .line 99
    new-instance v0, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    const-string v1, "ASSUME_VALID"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;->ASSUME_VALID:Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    .line 101
    new-instance v0, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    const-string v1, "ASSUME_INVALID"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;->ASSUME_INVALID:Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    .line 93
    invoke-static {}, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;->$values()[Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    move-result-object v0

    sput-object v0, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;->$VALUES:[Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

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

    .line 93
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 93
    const-class v0, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    return-object p0
.end method

.method public static values()[Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;
    .locals 1

    .line 93
    sget-object v0, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;->$VALUES:[Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    invoke-virtual {v0}, [Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    return-object v0
.end method
