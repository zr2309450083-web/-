.class public final synthetic Lcom/android/tools/build/apkzlib/sign/SigningExtension$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/tools/build/apkzlib/utils/IOExceptionRunnable;


# instance fields
.field public final synthetic f$0:Lcom/android/tools/build/apkzlib/sign/SigningExtension$1;

.field public final synthetic f$1:Lcom/android/tools/build/apkzlib/zip/StoredEntry;


# direct methods
.method public synthetic constructor <init>(Lcom/android/tools/build/apkzlib/sign/SigningExtension$1;Lcom/android/tools/build/apkzlib/zip/StoredEntry;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension$1$$ExternalSyntheticLambda0;->f$0:Lcom/android/tools/build/apkzlib/sign/SigningExtension$1;

    iput-object p2, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension$1$$ExternalSyntheticLambda0;->f$1:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension$1$$ExternalSyntheticLambda0;->f$0:Lcom/android/tools/build/apkzlib/sign/SigningExtension$1;

    iget-object p0, p0, Lcom/android/tools/build/apkzlib/sign/SigningExtension$1$$ExternalSyntheticLambda0;->f$1:Lcom/android/tools/build/apkzlib/zip/StoredEntry;

    invoke-static {v0, p0}, Lcom/android/tools/build/apkzlib/sign/SigningExtension$1;->$r8$lambda$UfQYfTNJobXOkWPoggOdPlM_DyY(Lcom/android/tools/build/apkzlib/sign/SigningExtension$1;Lcom/android/tools/build/apkzlib/zip/StoredEntry;)V

    return-void
.end method
