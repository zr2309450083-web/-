.class public final synthetic Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/google/common/base/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;

.field public final synthetic f$1:Lcom/google/common/base/Predicate;


# direct methods
.method public synthetic constructor <init>(Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;Lcom/google/common/base/Predicate;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator$$ExternalSyntheticLambda1;->f$0:Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;

    iput-object p2, p0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator$$ExternalSyntheticLambda1;->f$1:Lcom/google/common/base/Predicate;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator$$ExternalSyntheticLambda1;->f$0:Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator$$ExternalSyntheticLambda1;->f$1:Lcom/google/common/base/Predicate;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p0, p1}, Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;->$r8$lambda$dGpSB36mcBrgFDmbHfRInK9UdVc(Lcom/android/tools/build/apkzlib/zfile/ApkZFileCreator;Lcom/google/common/base/Predicate;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method
