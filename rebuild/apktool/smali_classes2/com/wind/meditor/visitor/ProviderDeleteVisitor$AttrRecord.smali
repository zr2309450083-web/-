.class Lcom/wind/meditor/visitor/ProviderDeleteVisitor$AttrRecord;
.super Ljava/lang/Object;
.source "ProviderDeleteVisitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/wind/meditor/visitor/ProviderDeleteVisitor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AttrRecord"
.end annotation


# instance fields
.field final name:Ljava/lang/String;

.field final ns:Ljava/lang/String;

.field final obj:Ljava/lang/Object;

.field final resourceId:I

.field final type:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor$AttrRecord;->ns:Ljava/lang/String;

    .line 33
    iput-object p2, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor$AttrRecord;->name:Ljava/lang/String;

    .line 34
    iput p3, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor$AttrRecord;->resourceId:I

    .line 35
    iput p4, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor$AttrRecord;->type:I

    .line 36
    iput-object p5, p0, Lcom/wind/meditor/visitor/ProviderDeleteVisitor$AttrRecord;->obj:Ljava/lang/Object;

    return-void
.end method
