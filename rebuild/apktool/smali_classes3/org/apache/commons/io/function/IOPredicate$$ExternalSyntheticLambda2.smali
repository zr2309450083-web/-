.class public final synthetic Lorg/apache/commons/io/function/IOPredicate$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/apache/commons/io/function/IOPredicate;


# instance fields
.field public final synthetic f$0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/commons/io/function/IOPredicate$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    .line 0
    iget-object p0, p0, Lorg/apache/commons/io/function/IOPredicate$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Object;

    invoke-static {p0, p1}, Lorg/apache/commons/io/function/IOPredicate;->lambda$isEqual$0(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method
