.class Lcom/beust/jcommander/JCommander$MainParameter;
.super Ljava/lang/Object;
.source "JCommander.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/beust/jcommander/JCommander;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "MainParameter"
.end annotation


# instance fields
.field private annotation:Lcom/beust/jcommander/Parameter;

.field private description:Lcom/beust/jcommander/ParameterDescription;

.field private firstTimeMainParameter:Z

.field private multipleValue:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field object:Ljava/lang/Object;

.field parameterized:Lcom/beust/jcommander/Parameterized;

.field private singleValue:Ljava/lang/Object;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 87
    iput-object v0, p0, Lcom/beust/jcommander/JCommander$MainParameter;->multipleValue:Ljava/util/List;

    .line 92
    iput-object v0, p0, Lcom/beust/jcommander/JCommander$MainParameter;->singleValue:Ljava/lang/Object;

    const/4 v0, 0x1

    .line 94
    iput-boolean v0, p0, Lcom/beust/jcommander/JCommander$MainParameter;->firstTimeMainParameter:Z

    return-void
.end method

.method static synthetic access$1000(Lcom/beust/jcommander/JCommander$MainParameter;)Lcom/beust/jcommander/Parameter;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/beust/jcommander/JCommander$MainParameter;->annotation:Lcom/beust/jcommander/Parameter;

    return-object p0
.end method

.method static synthetic access$1002(Lcom/beust/jcommander/JCommander$MainParameter;Lcom/beust/jcommander/Parameter;)Lcom/beust/jcommander/Parameter;
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/beust/jcommander/JCommander$MainParameter;->annotation:Lcom/beust/jcommander/Parameter;

    return-object p1
.end method

.method static synthetic access$1400(Lcom/beust/jcommander/JCommander$MainParameter;)Z
    .locals 0

    .line 67
    iget-boolean p0, p0, Lcom/beust/jcommander/JCommander$MainParameter;->firstTimeMainParameter:Z

    return p0
.end method

.method static synthetic access$1402(Lcom/beust/jcommander/JCommander$MainParameter;Z)Z
    .locals 0

    .line 67
    iput-boolean p1, p0, Lcom/beust/jcommander/JCommander$MainParameter;->firstTimeMainParameter:Z

    return p1
.end method

.method static synthetic access$1502(Lcom/beust/jcommander/JCommander$MainParameter;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/beust/jcommander/JCommander$MainParameter;->multipleValue:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$500(Lcom/beust/jcommander/JCommander$MainParameter;)Lcom/beust/jcommander/ParameterDescription;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/beust/jcommander/JCommander$MainParameter;->description:Lcom/beust/jcommander/ParameterDescription;

    return-object p0
.end method

.method static synthetic access$502(Lcom/beust/jcommander/JCommander$MainParameter;Lcom/beust/jcommander/ParameterDescription;)Lcom/beust/jcommander/ParameterDescription;
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/beust/jcommander/JCommander$MainParameter;->description:Lcom/beust/jcommander/ParameterDescription;

    return-object p1
.end method


# virtual methods
.method public addValue(Ljava/lang/Object;)V
    .locals 3

    .line 101
    iget-object v0, p0, Lcom/beust/jcommander/JCommander$MainParameter;->multipleValue:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 102
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 103
    :cond_0
    iget-object v0, p0, Lcom/beust/jcommander/JCommander$MainParameter;->singleValue:Ljava/lang/Object;

    if-nez v0, :cond_1

    .line 107
    iput-object p1, p0, Lcom/beust/jcommander/JCommander$MainParameter;->singleValue:Ljava/lang/Object;

    .line 108
    iget-object v0, p0, Lcom/beust/jcommander/JCommander$MainParameter;->parameterized:Lcom/beust/jcommander/Parameterized;

    iget-object p0, p0, Lcom/beust/jcommander/JCommander$MainParameter;->object:Ljava/lang/Object;

    invoke-virtual {v0, p0, p1}, Lcom/beust/jcommander/Parameterized;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_0
    return-void

    .line 104
    :cond_1
    new-instance v0, Lcom/beust/jcommander/ParameterException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Only one main parameter allowed but found several: \""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/beust/jcommander/JCommander$MainParameter;->singleValue:Ljava/lang/Object;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\" and \""

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\""

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getDescription()Lcom/beust/jcommander/ParameterDescription;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/beust/jcommander/JCommander$MainParameter;->description:Lcom/beust/jcommander/ParameterDescription;

    return-object p0
.end method
