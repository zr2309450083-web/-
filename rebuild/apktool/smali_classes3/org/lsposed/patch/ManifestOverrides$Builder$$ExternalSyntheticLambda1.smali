.class public final synthetic Lorg/lsposed/patch/ManifestOverrides$Builder$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/lsposed/patch/ManifestOverrides$Builder;


# direct methods
.method public synthetic constructor <init>(Lorg/lsposed/patch/ManifestOverrides$Builder;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lsposed/patch/ManifestOverrides$Builder$$ExternalSyntheticLambda1;->f$0:Lorg/lsposed/patch/ManifestOverrides$Builder;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 0

    .line 0
    iget-object p0, p0, Lorg/lsposed/patch/ManifestOverrides$Builder$$ExternalSyntheticLambda1;->f$0:Lorg/lsposed/patch/ManifestOverrides$Builder;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lorg/lsposed/patch/ManifestOverrides$Builder;->addPermission(Ljava/lang/String;)Lorg/lsposed/patch/ManifestOverrides$Builder;

    return-void
.end method
