.class Lcom/beust/jcommander/ParameterDescription$SubParameterIndex;
.super Ljava/lang/Object;
.source "ParameterDescription.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/beust/jcommander/ParameterDescription;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SubParameterIndex"
.end annotation


# instance fields
.field field:Ljava/lang/reflect/Field;

.field order:I

.field final synthetic this$0:Lcom/beust/jcommander/ParameterDescription;


# direct methods
.method public constructor <init>(Lcom/beust/jcommander/ParameterDescription;ILjava/lang/reflect/Field;)V
    .locals 0

    .line 322
    iput-object p1, p0, Lcom/beust/jcommander/ParameterDescription$SubParameterIndex;->this$0:Lcom/beust/jcommander/ParameterDescription;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 323
    iput p2, p0, Lcom/beust/jcommander/ParameterDescription$SubParameterIndex;->order:I

    .line 324
    iput-object p3, p0, Lcom/beust/jcommander/ParameterDescription$SubParameterIndex;->field:Ljava/lang/reflect/Field;

    return-void
.end method
