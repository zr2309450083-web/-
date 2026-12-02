.class public final synthetic Lcom/android/tools/build/apkzlib/zip/AlignmentRules$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/tools/build/apkzlib/zip/AlignmentRule;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/AlignmentRules$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    iput p2, p0, Lcom/android/tools/build/apkzlib/zip/AlignmentRules$$ExternalSyntheticLambda1;->f$1:I

    return-void
.end method


# virtual methods
.method public final alignment(Ljava/lang/String;)I
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/AlignmentRules$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    iget p0, p0, Lcom/android/tools/build/apkzlib/zip/AlignmentRules$$ExternalSyntheticLambda1;->f$1:I

    invoke-static {v0, p0, p1}, Lcom/android/tools/build/apkzlib/zip/AlignmentRules;->lambda$constantForSuffix$1(Ljava/lang/String;ILjava/lang/String;)I

    move-result p0

    return p0
.end method
