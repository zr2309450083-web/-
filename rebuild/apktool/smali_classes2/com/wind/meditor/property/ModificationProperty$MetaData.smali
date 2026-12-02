.class public Lcom/wind/meditor/property/ModificationProperty$MetaData;
.super Ljava/lang/Object;
.source "ModificationProperty.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/wind/meditor/property/ModificationProperty;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MetaData"
.end annotation


# instance fields
.field private name:Ljava/lang/String;

.field private value:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 130
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 131
    iput-object p1, p0, Lcom/wind/meditor/property/ModificationProperty$MetaData;->name:Ljava/lang/String;

    .line 132
    iput-object p2, p0, Lcom/wind/meditor/property/ModificationProperty$MetaData;->value:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 0

    .line 136
    iget-object p0, p0, Lcom/wind/meditor/property/ModificationProperty$MetaData;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getValue()Ljava/lang/String;
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/wind/meditor/property/ModificationProperty$MetaData;->value:Ljava/lang/String;

    return-object p0
.end method

.method public setValue(Ljava/lang/String;)V
    .locals 0

    .line 140
    iput-object p1, p0, Lcom/wind/meditor/property/ModificationProperty$MetaData;->value:Ljava/lang/String;

    return-void
.end method
