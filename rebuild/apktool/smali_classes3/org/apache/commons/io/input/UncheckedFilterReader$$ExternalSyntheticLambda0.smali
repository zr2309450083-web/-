.class public final synthetic Lorg/apache/commons/io/input/UncheckedFilterReader$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/apache/commons/io/function/IOIntSupplier;


# instance fields
.field public final synthetic f$0:Lorg/apache/commons/io/input/UncheckedFilterReader;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/commons/io/input/UncheckedFilterReader;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/commons/io/input/UncheckedFilterReader$$ExternalSyntheticLambda0;->f$0:Lorg/apache/commons/io/input/UncheckedFilterReader;

    return-void
.end method


# virtual methods
.method public final getAsInt()I
    .locals 0

    .line 0
    iget-object p0, p0, Lorg/apache/commons/io/input/UncheckedFilterReader$$ExternalSyntheticLambda0;->f$0:Lorg/apache/commons/io/input/UncheckedFilterReader;

    invoke-virtual {p0}, Lorg/apache/commons/io/input/UncheckedFilterReader;->lambda$read$2$org-apache-commons-io-input-UncheckedFilterReader()I

    move-result p0

    return p0
.end method
