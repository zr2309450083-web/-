.class Lcom/beust/jcommander/JCommander$Options;
.super Ljava/lang/Object;
.source "JCommander.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/beust/jcommander/JCommander;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Options"
.end annotation


# instance fields
.field private acceptUnknownOptions:Z

.field private allowAbbreviatedOptions:Z

.field private allowParameterOverwriting:Z

.field private atFileCharset:Ljava/nio/charset/Charset;

.field private bundle:Ljava/util/ResourceBundle;

.field private caseSensitiveOptions:Z

.field private columnSize:I

.field private final converterInstanceFactories:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/beust/jcommander/IStringConverterInstanceFactory;",
            ">;"
        }
    .end annotation
.end field

.field private defaultProvider:Lcom/beust/jcommander/IDefaultProvider;

.field private expandAtSign:Z

.field private parameterDescriptionComparator:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "-",
            "Lcom/beust/jcommander/ParameterDescription;",
            ">;"
        }
    .end annotation
.end field

.field private verbose:I


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 169
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 178
    new-instance v0, Lcom/beust/jcommander/JCommander$Options$1;

    invoke-direct {v0, p0}, Lcom/beust/jcommander/JCommander$Options$1;-><init>(Lcom/beust/jcommander/JCommander$Options;)V

    iput-object v0, p0, Lcom/beust/jcommander/JCommander$Options;->parameterDescriptionComparator:Ljava/util/Comparator;

    const/16 v0, 0x4f

    .line 195
    iput v0, p0, Lcom/beust/jcommander/JCommander$Options;->columnSize:I

    const/4 v0, 0x0

    .line 196
    iput-boolean v0, p0, Lcom/beust/jcommander/JCommander$Options;->acceptUnknownOptions:Z

    .line 197
    iput-boolean v0, p0, Lcom/beust/jcommander/JCommander$Options;->allowParameterOverwriting:Z

    const/4 v1, 0x1

    .line 198
    iput-boolean v1, p0, Lcom/beust/jcommander/JCommander$Options;->expandAtSign:Z

    .line 199
    iput v0, p0, Lcom/beust/jcommander/JCommander$Options;->verbose:I

    .line 200
    iput-boolean v1, p0, Lcom/beust/jcommander/JCommander$Options;->caseSensitiveOptions:Z

    .line 201
    iput-boolean v0, p0, Lcom/beust/jcommander/JCommander$Options;->allowAbbreviatedOptions:Z

    .line 205
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/beust/jcommander/JCommander$Options;->converterInstanceFactories:Ljava/util/List;

    .line 206
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v0

    iput-object v0, p0, Lcom/beust/jcommander/JCommander$Options;->atFileCharset:Ljava/nio/charset/Charset;

    return-void
.end method

.method synthetic constructor <init>(Lcom/beust/jcommander/JCommander$1;)V
    .locals 0

    .line 169
    invoke-direct {p0}, Lcom/beust/jcommander/JCommander$Options;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/beust/jcommander/JCommander$Options;)Ljava/util/List;
    .locals 0

    .line 169
    iget-object p0, p0, Lcom/beust/jcommander/JCommander$Options;->converterInstanceFactories:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/beust/jcommander/JCommander$Options;)Ljava/util/Comparator;
    .locals 0

    .line 169
    iget-object p0, p0, Lcom/beust/jcommander/JCommander$Options;->parameterDescriptionComparator:Ljava/util/Comparator;

    return-object p0
.end method

.method static synthetic access$1602(Lcom/beust/jcommander/JCommander$Options;Ljava/util/Comparator;)Ljava/util/Comparator;
    .locals 0

    .line 169
    iput-object p1, p0, Lcom/beust/jcommander/JCommander$Options;->parameterDescriptionComparator:Ljava/util/Comparator;

    return-object p1
.end method

.method static synthetic access$1700(Lcom/beust/jcommander/JCommander$Options;)I
    .locals 0

    .line 169
    iget p0, p0, Lcom/beust/jcommander/JCommander$Options;->columnSize:I

    return p0
.end method

.method static synthetic access$1702(Lcom/beust/jcommander/JCommander$Options;I)I
    .locals 0

    .line 169
    iput p1, p0, Lcom/beust/jcommander/JCommander$Options;->columnSize:I

    return p1
.end method

.method static synthetic access$1800(Lcom/beust/jcommander/JCommander$Options;)I
    .locals 0

    .line 169
    iget p0, p0, Lcom/beust/jcommander/JCommander$Options;->verbose:I

    return p0
.end method

.method static synthetic access$1802(Lcom/beust/jcommander/JCommander$Options;I)I
    .locals 0

    .line 169
    iput p1, p0, Lcom/beust/jcommander/JCommander$Options;->verbose:I

    return p1
.end method

.method static synthetic access$200(Lcom/beust/jcommander/JCommander$Options;)Z
    .locals 0

    .line 169
    iget-boolean p0, p0, Lcom/beust/jcommander/JCommander$Options;->expandAtSign:Z

    return p0
.end method

.method static synthetic access$2000(Lcom/beust/jcommander/JCommander$Options;)Z
    .locals 0

    .line 169
    iget-boolean p0, p0, Lcom/beust/jcommander/JCommander$Options;->allowParameterOverwriting:Z

    return p0
.end method

.method static synthetic access$2002(Lcom/beust/jcommander/JCommander$Options;Z)Z
    .locals 0

    .line 169
    iput-boolean p1, p0, Lcom/beust/jcommander/JCommander$Options;->allowParameterOverwriting:Z

    return p1
.end method

.method static synthetic access$202(Lcom/beust/jcommander/JCommander$Options;Z)Z
    .locals 0

    .line 169
    iput-boolean p1, p0, Lcom/beust/jcommander/JCommander$Options;->expandAtSign:Z

    return p1
.end method

.method static synthetic access$300(Lcom/beust/jcommander/JCommander$Options;)Ljava/util/ResourceBundle;
    .locals 0

    .line 169
    iget-object p0, p0, Lcom/beust/jcommander/JCommander$Options;->bundle:Ljava/util/ResourceBundle;

    return-object p0
.end method

.method static synthetic access$302(Lcom/beust/jcommander/JCommander$Options;Ljava/util/ResourceBundle;)Ljava/util/ResourceBundle;
    .locals 0

    .line 169
    iput-object p1, p0, Lcom/beust/jcommander/JCommander$Options;->bundle:Ljava/util/ResourceBundle;

    return-object p1
.end method

.method static synthetic access$400(Lcom/beust/jcommander/JCommander$Options;)Lcom/beust/jcommander/IDefaultProvider;
    .locals 0

    .line 169
    iget-object p0, p0, Lcom/beust/jcommander/JCommander$Options;->defaultProvider:Lcom/beust/jcommander/IDefaultProvider;

    return-object p0
.end method

.method static synthetic access$402(Lcom/beust/jcommander/JCommander$Options;Lcom/beust/jcommander/IDefaultProvider;)Lcom/beust/jcommander/IDefaultProvider;
    .locals 0

    .line 169
    iput-object p1, p0, Lcom/beust/jcommander/JCommander$Options;->defaultProvider:Lcom/beust/jcommander/IDefaultProvider;

    return-object p1
.end method

.method static synthetic access$600(Lcom/beust/jcommander/JCommander$Options;)Z
    .locals 0

    .line 169
    iget-boolean p0, p0, Lcom/beust/jcommander/JCommander$Options;->caseSensitiveOptions:Z

    return p0
.end method

.method static synthetic access$602(Lcom/beust/jcommander/JCommander$Options;Z)Z
    .locals 0

    .line 169
    iput-boolean p1, p0, Lcom/beust/jcommander/JCommander$Options;->caseSensitiveOptions:Z

    return p1
.end method

.method static synthetic access$700(Lcom/beust/jcommander/JCommander$Options;)Z
    .locals 0

    .line 169
    iget-boolean p0, p0, Lcom/beust/jcommander/JCommander$Options;->allowAbbreviatedOptions:Z

    return p0
.end method

.method static synthetic access$702(Lcom/beust/jcommander/JCommander$Options;Z)Z
    .locals 0

    .line 169
    iput-boolean p1, p0, Lcom/beust/jcommander/JCommander$Options;->allowAbbreviatedOptions:Z

    return p1
.end method

.method static synthetic access$800(Lcom/beust/jcommander/JCommander$Options;)Z
    .locals 0

    .line 169
    iget-boolean p0, p0, Lcom/beust/jcommander/JCommander$Options;->acceptUnknownOptions:Z

    return p0
.end method

.method static synthetic access$802(Lcom/beust/jcommander/JCommander$Options;Z)Z
    .locals 0

    .line 169
    iput-boolean p1, p0, Lcom/beust/jcommander/JCommander$Options;->acceptUnknownOptions:Z

    return p1
.end method

.method static synthetic access$900(Lcom/beust/jcommander/JCommander$Options;)Ljava/nio/charset/Charset;
    .locals 0

    .line 169
    iget-object p0, p0, Lcom/beust/jcommander/JCommander$Options;->atFileCharset:Ljava/nio/charset/Charset;

    return-object p0
.end method

.method static synthetic access$902(Lcom/beust/jcommander/JCommander$Options;Ljava/nio/charset/Charset;)Ljava/nio/charset/Charset;
    .locals 0

    .line 169
    iput-object p1, p0, Lcom/beust/jcommander/JCommander$Options;->atFileCharset:Ljava/nio/charset/Charset;

    return-object p1
.end method
