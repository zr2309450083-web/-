.class public Lcom/wind/meditor/property/ModificationProperty$Provider;
.super Ljava/lang/Object;
.source "ModificationProperty.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/wind/meditor/property/ModificationProperty;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Provider"
.end annotation


# instance fields
.field private final attributes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/AttributeItem;",
            ">;"
        }
    .end annotation
.end field

.field private final filterAction:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/AttributeItem;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 160
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 161
    iput-object p1, p0, Lcom/wind/meditor/property/ModificationProperty$Provider;->attributes:Ljava/util/List;

    .line 162
    iput-object p2, p0, Lcom/wind/meditor/property/ModificationProperty$Provider;->filterAction:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAttributes()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/wind/meditor/property/AttributeItem;",
            ">;"
        }
    .end annotation

    .line 165
    iget-object p0, p0, Lcom/wind/meditor/property/ModificationProperty$Provider;->attributes:Ljava/util/List;

    return-object p0
.end method

.method public getFilterAction()Ljava/lang/String;
    .locals 0

    .line 168
    iget-object p0, p0, Lcom/wind/meditor/property/ModificationProperty$Provider;->filterAction:Ljava/lang/String;

    return-object p0
.end method
