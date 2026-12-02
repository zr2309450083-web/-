.class public final synthetic Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/tools/build/apkzlib/utils/IOExceptionFunction;


# instance fields
.field public final synthetic f$0:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

.field public final synthetic f$1:Lcom/android/tools/build/apkzlib/zip/StoredEntry;


# direct methods
.method public synthetic constructor <init>(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Lcom/android/tools/build/apkzlib/zip/StoredEntry;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda9;->f$0:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    iput-object p2, p0, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda9;->f$1:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda9;->f$0:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/zip/ZFile$$ExternalSyntheticLambda9;->f$1:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    check-cast p1, Lcom/android/tools/build/apkzlib/zip/ZFileExtension;

    invoke-static {v0, p0, p1}, Lcom/android/tools/build/apkzlib/zip/ZFile;->lambda$addToEntries$5(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Lcom/android/tools/build/apkzlib/zip/StoredEntry;Lcom/android/tools/build/apkzlib/zip/ZFileExtension;)Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;

    move-result-object p0

    return-object p0
.end method
