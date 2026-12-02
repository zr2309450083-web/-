.class public final synthetic Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine$$ExternalSyntheticLambda0;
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
    check-cast p1, Ljava/util/zip/ZipEntry;

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/manager/LspatchEmbeddingEngine;->$r8$lambda$7X6HkRU4axHgd6wbPwFq2-_V2As(Ljava/util/zip/ZipEntry;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
