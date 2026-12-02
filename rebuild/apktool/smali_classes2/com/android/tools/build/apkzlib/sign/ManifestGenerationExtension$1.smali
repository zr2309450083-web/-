.class Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension$1;
.super Lcom/android/tools/build/apkzlib/zip/ZFileExtension;
.source "ManifestGenerationExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->register(Lcom/android/tools/build/apkzlib/zip/ZFile;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;


# direct methods
.method public static synthetic $r8$lambda$nXsr28Vmi4drWFBBGOB92BovFQE(Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;)V
    .locals 0

    invoke-static {p0}, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;->-$$Nest$mupdateManifest(Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;)V

    return-void
.end method

.method constructor <init>(Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 145
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension$1;->this$0:Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFileExtension;-><init>()V

    return-void
.end method


# virtual methods
.method public beforeUpdate()Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 149
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension$1;->this$0:Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;

    new-instance v0, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/tools/build/apkzlib/sign/ManifestGenerationExtension;)V

    return-object v0
.end method
