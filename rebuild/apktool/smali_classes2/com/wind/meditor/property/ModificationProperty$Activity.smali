.class public Lcom/wind/meditor/property/ModificationProperty$Activity;
.super Ljava/lang/Object;
.source "ModificationProperty.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/wind/meditor/property/ModificationProperty;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Activity"
.end annotation


# instance fields
.field private exported:Ljava/lang/Boolean;

.field private name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 176
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 177
    iput-object p1, p0, Lcom/wind/meditor/property/ModificationProperty$Activity;->name:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getExported()Ljava/lang/Boolean;
    .locals 0

    .line 189
    iget-object p0, p0, Lcom/wind/meditor/property/ModificationProperty$Activity;->exported:Ljava/lang/Boolean;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 181
    iget-object p0, p0, Lcom/wind/meditor/property/ModificationProperty$Activity;->name:Ljava/lang/String;

    return-object p0
.end method

.method public setExported(Ljava/lang/Boolean;)V
    .locals 0

    .line 193
    iput-object p1, p0, Lcom/wind/meditor/property/ModificationProperty$Activity;->exported:Ljava/lang/Boolean;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 185
    iput-object p1, p0, Lcom/wind/meditor/property/ModificationProperty$Activity;->name:Ljava/lang/String;

    return-void
.end method
