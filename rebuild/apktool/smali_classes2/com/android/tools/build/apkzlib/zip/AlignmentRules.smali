.class public final Lcom/android/tools/build/apkzlib/zip/AlignmentRules;
.super Ljava/lang/Object;
.source "AlignmentRules.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static varargs compose([Lcom/android/tools/build/apkzlib/zip/AlignmentRule;)Lcom/android/tools/build/apkzlib/zip/AlignmentRule;
    .locals 1

    .line 63
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/AlignmentRules$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/android/tools/build/apkzlib/zip/AlignmentRules$$ExternalSyntheticLambda2;-><init>([Lcom/android/tools/build/apkzlib/zip/AlignmentRule;)V

    return-object v0
.end method

.method public static constant(I)Lcom/android/tools/build/apkzlib/zip/AlignmentRule;
    .locals 2

    if-lez p0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 33
    :goto_0
    const-string v1, "alignment <= 0"

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 35
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/AlignmentRules$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/tools/build/apkzlib/zip/AlignmentRules$$ExternalSyntheticLambda0;-><init>(I)V

    return-object v0
.end method

.method public static constantForSuffix(Ljava/lang/String;I)Lcom/android/tools/build/apkzlib/zip/AlignmentRule;
    .locals 3

    .line 47
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    const-string v2, "suffix.isEmpty()"

    invoke-static {v0, v2}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    if-lez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 48
    :goto_0
    const-string v0, "alignment <= 0"

    invoke-static {v1, v0}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 50
    new-instance v0, Lcom/android/tools/build/apkzlib/zip/AlignmentRules$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/android/tools/build/apkzlib/zip/AlignmentRules$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;I)V

    return-object v0
.end method

.method static synthetic lambda$compose$2([Lcom/android/tools/build/apkzlib/zip/AlignmentRule;Ljava/lang/String;)I
    .locals 4

    .line 64
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x1

    if-ge v1, v0, :cond_1

    aget-object v3, p0, v1

    .line 65
    invoke-interface {v3, p1}, Lcom/android/tools/build/apkzlib/zip/AlignmentRule;->alignment(Ljava/lang/String;)I

    move-result v3

    if-eq v3, v2, :cond_0

    return v3

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method static synthetic lambda$constant$0(ILjava/lang/String;)I
    .locals 0

    return p0
.end method

.method static synthetic lambda$constantForSuffix$1(Ljava/lang/String;ILjava/lang/String;)I
    .locals 0

    .line 50
    invoke-virtual {p2, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    :goto_0
    return p1
.end method
