.class synthetic Lcom/android/tools/build/apkzlib/sign/SigningExtension$2;
.super Ljava/lang/Object;
.source "SigningExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/build/apkzlib/sign/SigningExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$android$tools$build$apkzlib$sign$SigningOptions$Validation:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 148
    invoke-static {}, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;->values()[Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/android/tools/build/apkzlib/sign/SigningExtension$2;->$SwitchMap$com$android$tools$build$apkzlib$sign$SigningOptions$Validation:[I

    :try_start_0
    sget-object v1, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;->ALWAYS_VALIDATE:Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/android/tools/build/apkzlib/sign/SigningExtension$2;->$SwitchMap$com$android$tools$build$apkzlib$sign$SigningOptions$Validation:[I

    sget-object v1, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;->ASSUME_VALID:Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lcom/android/tools/build/apkzlib/sign/SigningExtension$2;->$SwitchMap$com$android$tools$build$apkzlib$sign$SigningOptions$Validation:[I

    sget-object v1, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;->ASSUME_INVALID:Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;

    invoke-virtual {v1}, Lcom/android/tools/build/apkzlib/sign/SigningOptions$Validation;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    return-void
.end method
