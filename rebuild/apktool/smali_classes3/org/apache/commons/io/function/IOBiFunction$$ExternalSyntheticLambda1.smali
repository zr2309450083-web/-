.class public final synthetic Lorg/apache/commons/io/function/IOBiFunction$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiFunction;


# instance fields
.field public final synthetic f$0:Lorg/apache/commons/io/function/IOBiFunction;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/commons/io/function/IOBiFunction;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/commons/io/function/IOBiFunction$$ExternalSyntheticLambda1;->f$0:Lorg/apache/commons/io/function/IOBiFunction;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lorg/apache/commons/io/function/IOBiFunction$$ExternalSyntheticLambda1;->f$0:Lorg/apache/commons/io/function/IOBiFunction;

    invoke-static {p0, p1, p2}, Lorg/apache/commons/io/function/IOBiFunction;->lambda$asBiFunction$1(Lorg/apache/commons/io/function/IOBiFunction;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
