.class Lcom/wind/meditor/core/ManifestEditor$1;
.super Lpxb/android/axml/AxmlVisitor;
.source "ManifestEditor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/wind/meditor/core/ManifestEditor;->processManifest()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/wind/meditor/core/ManifestEditor;


# direct methods
.method constructor <init>(Lcom/wind/meditor/core/ManifestEditor;Lpxb/android/axml/NodeVisitor;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 62
    iput-object p1, p0, Lcom/wind/meditor/core/ManifestEditor$1;->this$0:Lcom/wind/meditor/core/ManifestEditor;

    invoke-direct {p0, p2}, Lpxb/android/axml/AxmlVisitor;-><init>(Lpxb/android/axml/NodeVisitor;)V

    return-void
.end method


# virtual methods
.method public child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;
    .locals 0

    .line 65
    invoke-super {p0, p1, p2}, Lpxb/android/axml/AxmlVisitor;->child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;

    move-result-object p1

    .line 66
    new-instance p2, Lcom/wind/meditor/visitor/ManifestTagVisitor;

    iget-object p0, p0, Lcom/wind/meditor/core/ManifestEditor$1;->this$0:Lcom/wind/meditor/core/ManifestEditor;

    invoke-static {p0}, Lcom/wind/meditor/core/ManifestEditor;->-$$Nest$fgetproperties(Lcom/wind/meditor/core/ManifestEditor;)Lcom/wind/meditor/property/ModificationProperty;

    move-result-object p0

    invoke-direct {p2, p1, p0}, Lcom/wind/meditor/visitor/ManifestTagVisitor;-><init>(Lpxb/android/axml/NodeVisitor;Lcom/wind/meditor/property/ModificationProperty;)V

    return-object p2
.end method
