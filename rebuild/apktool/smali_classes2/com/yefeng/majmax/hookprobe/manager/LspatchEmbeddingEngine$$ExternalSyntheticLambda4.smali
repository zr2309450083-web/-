.class public final synthetic Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    check-cast p1, Ljava/lang/Byte;

    invoke-virtual {p1}, Ljava/lang/Byte;->byteValue()B

    move-result p0

    invoke-static {p0}, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;->$r8$lambda$LnMELjFdrt0JKLkqVohxGkzg9mM(B)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method
