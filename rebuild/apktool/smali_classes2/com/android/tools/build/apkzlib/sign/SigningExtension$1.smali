.class Lcom/android/tools/build/apkzlib/sign/SigningExtension$1;
.super Lcom/android/tools/build/apkzlib/zip/ZFileExtension;
.source "SigningExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/build/apkzlib/sign/SigningExtension;->register(Lcom/android/tools/build/apkzlib/zip/ZFile;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/build/apkzlib/sign/SigningExtension;


# direct methods
.method public static synthetic $r8$lambda$H-aEqXC9IkjqoaN9lY5346CKtvY(Lcom/android/tools/build/apkzlib/sign/SigningExtension$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/sign/SigningExtension$1;->lambda$beforeUpdate$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$TuxgaxQtf2oED3Jt7PvlFdVmeUM(Lcom/android/tools/build/apkzlib/sign/SigningExtension$1;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/tools/build/apkzlib/sign/SigningExtension$1;->lambda$removed$1(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$UfQYfTNJobXOkWPoggOdPlM_DyY(Lcom/android/tools/build/apkzlib/sign/SigningExtension$1;Lcom/android/tools/build/apkzlib/zip/StoredEntry;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/tools/build/apkzlib/sign/SigningExtension$1;->lambda$added$0(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)V

    return-void
.end method

.method constructor <init>(Lcom/android/tools/build/apkzlib/sign/SigningExtension;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 174
    iput-object p1, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension$1;->this$0:Lcom/android/tools/build/apkzlib/sign/SigningExtension;

    invoke-direct {p0}, Lcom/android/tools/build/apkzlib/zip/ZFileExtension;-><init>()V

    return-void
.end method

.method private synthetic lambda$added$0(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 177
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension$1;->this$0:Lcom/android/tools/build/apkzlib/sign/SigningExtension;

    invoke-static {p0, p1}, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->-$$Nest$monZipEntryOutput(Lcom/android/tools/build/apkzlib/sign/SigningExtension;Lcom/android/tools/build/apkzlib/zip/StoredEntry;)V

    return-void
.end method

.method private synthetic lambda$beforeUpdate$2()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 188
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension$1;->this$0:Lcom/android/tools/build/apkzlib/sign/SigningExtension;

    invoke-static {p0}, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->-$$Nest$monOutputZipReadyForUpdate(Lcom/android/tools/build/apkzlib/sign/SigningExtension;)V

    return-void
.end method

.method private synthetic lambda$removed$1(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 183
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension$1;->this$0:Lcom/android/tools/build/apkzlib/sign/SigningExtension;

    invoke-static {p0, p1}, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->-$$Nest$monZipEntryRemovedFromOutput(Lcom/android/tools/build/apkzlib/sign/SigningExtension;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public added(Lcom/android/tools/build/apkzlib/zip/StoredEntry;Lcom/android/tools/build/apkzlib/zip/StoredEntry;)Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;
    .locals 0
    .param p2    # Lcom/android/tools/build/apkzlib/zip/StoredEntry;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    .line 177
    new-instance p2, Lcom/android/tools/build/apkzlib/sign/SigningExtension$1$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, p1}, Lcom/android/tools/build/apkzlib/sign/SigningExtension$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/tools/build/apkzlib/sign/SigningExtension$1;Lcom/android/tools/build/apkzlib/zip/StoredEntry;)V

    return-object p2
.end method

.method public beforeUpdate()Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 188
    new-instance v0, Lcom/android/tools/build/apkzlib/sign/SigningExtension$1$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/tools/build/apkzlib/sign/SigningExtension$1$$ExternalSyntheticLambda1;-><init>(Lcom/android/tools/build/apkzlib/sign/SigningExtension$1;)V

    return-object v0
.end method

.method public closed()V
    .locals 0

    .line 198
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension$1;->this$0:Lcom/android/tools/build/apkzlib/sign/SigningExtension;

    invoke-static {p0}, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->-$$Nest$monOutputClosed(Lcom/android/tools/build/apkzlib/sign/SigningExtension;)V

    return-void
.end method

.method public entriesWritten()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 193
    iget-object p0, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension$1;->this$0:Lcom/android/tools/build/apkzlib/sign/SigningExtension;

    invoke-static {p0}, Lcom/android/tools/build/apkzlib/sign/SigningExtension;->-$$Nest$monOutputZipEntriesWritten(Lcom/android/tools/build/apkzlib/sign/SigningExtension;)V

    return-void
.end method

.method public removed(Lcom/android/tools/build/apkzlib/zip/StoredEntry;)Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;
    .locals 1

    .line 182
    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/StoredEntry;->getCentralDirectoryHeader()Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/tools/build/apkzlib/zip/CentralDirectoryHeader;->getName()Ljava/lang/String;

    move-result-object p1

    .line 183
    new-instance v0, Lcom/android/tools/build/apkzlib/sign/SigningExtension$1$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/android/tools/build/apkzlib/sign/SigningExtension$1$$ExternalSyntheticLambda2;-><init>(Lcom/android/tools/build/apkzlib/sign/SigningExtension$1;Ljava/lang/String;)V

    return-object v0
.end method
