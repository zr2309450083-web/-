.class public Lcom/wind/meditor/property/AttributeItem;
.super Ljava/lang/Object;
.source "AttributeItem.java"


# instance fields
.field private name:Ljava/lang/String;

.field private namespace:Ljava/lang/String;

.field private resourceId:I

.field private type:I

.field private value:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    const-string v0, "http://schemas.android.com/apk/res/android"

    iput-object v0, p0, Lcom/wind/meditor/property/AttributeItem;->namespace:Ljava/lang/String;

    const/4 v0, -0x1

    .line 14
    iput v0, p0, Lcom/wind/meditor/property/AttributeItem;->resourceId:I

    const/4 v0, 0x0

    .line 15
    iput v0, p0, Lcom/wind/meditor/property/AttributeItem;->type:I

    .line 20
    iput-object p1, p0, Lcom/wind/meditor/property/AttributeItem;->name:Ljava/lang/String;

    .line 21
    iput-object p2, p0, Lcom/wind/meditor/property/AttributeItem;->value:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/wind/meditor/property/AttributeItem;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getNamespace()Ljava/lang/String;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/wind/meditor/property/AttributeItem;->namespace:Ljava/lang/String;

    return-object p0
.end method

.method public getResourceId()I
    .locals 2

    .line 33
    iget v0, p0, Lcom/wind/meditor/property/AttributeItem;->resourceId:I

    if-lez v0, :cond_0

    return v0

    .line 36
    :cond_0
    const-string v0, "http://schemas.android.com/apk/res/android"

    iget-object v1, p0, Lcom/wind/meditor/property/AttributeItem;->namespace:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 37
    invoke-virtual {p0}, Lcom/wind/meditor/property/AttributeItem;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/wind/meditor/xml/ResourceIdXmlReader;->parseIdFromXml(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/wind/meditor/property/AttributeItem;->resourceId:I

    .line 39
    :cond_1
    iget p0, p0, Lcom/wind/meditor/property/AttributeItem;->resourceId:I

    return p0
.end method

.method public getType()I
    .locals 2

    .line 43
    iget v0, p0, Lcom/wind/meditor/property/AttributeItem;->type:I

    if-nez v0, :cond_1

    .line 44
    iget-object v0, p0, Lcom/wind/meditor/property/AttributeItem;->value:Ljava/lang/Object;

    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_0

    const/4 v0, 0x3

    .line 45
    iput v0, p0, Lcom/wind/meditor/property/AttributeItem;->type:I

    goto :goto_0

    .line 46
    :cond_0
    instance-of v0, v0, Ljava/lang/Boolean;

    if-eqz v0, :cond_1

    const/16 v0, 0x12

    .line 47
    iput v0, p0, Lcom/wind/meditor/property/AttributeItem;->type:I

    .line 50
    :cond_1
    :goto_0
    iget p0, p0, Lcom/wind/meditor/property/AttributeItem;->type:I

    return p0
.end method

.method public getValue()Ljava/lang/Object;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/wind/meditor/property/AttributeItem;->value:Ljava/lang/Object;

    return-object p0
.end method

.method public setNamespace(Ljava/lang/String;)Lcom/wind/meditor/property/AttributeItem;
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/wind/meditor/property/AttributeItem;->namespace:Ljava/lang/String;

    return-object p0
.end method

.method public setResourceId(I)Lcom/wind/meditor/property/AttributeItem;
    .locals 0

    .line 63
    iput p1, p0, Lcom/wind/meditor/property/AttributeItem;->resourceId:I

    return-object p0
.end method

.method public setType(I)Lcom/wind/meditor/property/AttributeItem;
    .locals 0

    .line 68
    iput p1, p0, Lcom/wind/meditor/property/AttributeItem;->type:I

    return-object p0
.end method
