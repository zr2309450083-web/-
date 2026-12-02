.class public Lcom/beust/jcommander/JCommander;
.super Ljava/lang/Object;
.source "JCommander.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/beust/jcommander/JCommander$ProgramName;,
        Lcom/beust/jcommander/JCommander$Builder;,
        Lcom/beust/jcommander/JCommander$DefaultVariableArity;,
        Lcom/beust/jcommander/JCommander$Options;,
        Lcom/beust/jcommander/JCommander$MainParameter;
    }
.end annotation


# static fields
.field public static final DEBUG_PROPERTY:Ljava/lang/String; = "jcommander.debug"


# instance fields
.field private final DEFAULT_VARIABLE_ARITY:Lcom/beust/jcommander/IVariableArity;

.field private aliasMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/beust/jcommander/FuzzyMap$IKey;",
            "Lcom/beust/jcommander/JCommander$ProgramName;",
            ">;"
        }
    .end annotation
.end field

.field private commands:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/beust/jcommander/JCommander$ProgramName;",
            "Lcom/beust/jcommander/JCommander;",
            ">;"
        }
    .end annotation
.end field

.field private console:Lcom/beust/jcommander/internal/Console;

.field private descriptions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/beust/jcommander/FuzzyMap$IKey;",
            "Lcom/beust/jcommander/ParameterDescription;",
            ">;"
        }
    .end annotation
.end field

.field private fields:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/beust/jcommander/Parameterized;",
            "Lcom/beust/jcommander/ParameterDescription;",
            ">;"
        }
    .end annotation
.end field

.field private helpWasSpecified:Z

.field private mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

.field private objects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final options:Lcom/beust/jcommander/JCommander$Options;

.field protected parameterizedParser:Lcom/beust/jcommander/IParameterizedParser;

.field private parsedAlias:Ljava/lang/String;

.field private parsedCommand:Ljava/lang/String;

.field private programName:Lcom/beust/jcommander/JCommander$ProgramName;

.field private requiredFields:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/beust/jcommander/Parameterized;",
            "Lcom/beust/jcommander/ParameterDescription;",
            ">;"
        }
    .end annotation
.end field

.field private unknownArgs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private usageFormatter:Lcom/beust/jcommander/IUsageFormatter;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 223
    new-instance v0, Lcom/beust/jcommander/JCommander$Options;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/beust/jcommander/JCommander$Options;-><init>(Lcom/beust/jcommander/JCommander$1;)V

    invoke-direct {p0, v0}, Lcom/beust/jcommander/JCommander;-><init>(Lcom/beust/jcommander/JCommander$Options;)V

    return-void
.end method

.method private constructor <init>(Lcom/beust/jcommander/JCommander$Options;)V
    .locals 2

    .line 209
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    new-instance v0, Lcom/beust/jcommander/parser/DefaultParameterizedParser;

    invoke-direct {v0}, Lcom/beust/jcommander/parser/DefaultParameterizedParser;-><init>()V

    iput-object v0, p0, Lcom/beust/jcommander/JCommander;->parameterizedParser:Lcom/beust/jcommander/IParameterizedParser;

    .line 61
    invoke-static {}, Lcom/beust/jcommander/internal/Lists;->newArrayList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/beust/jcommander/JCommander;->objects:Ljava/util/List;

    .line 116
    new-instance v0, Lcom/beust/jcommander/DefaultUsageFormatter;

    invoke-direct {v0, p0}, Lcom/beust/jcommander/DefaultUsageFormatter;-><init>(Lcom/beust/jcommander/JCommander;)V

    iput-object v0, p0, Lcom/beust/jcommander/JCommander;->usageFormatter:Lcom/beust/jcommander/IUsageFormatter;

    const/4 v0, 0x0

    .line 118
    iput-object v0, p0, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    .line 128
    invoke-static {}, Lcom/beust/jcommander/internal/Maps;->newHashMap()Ljava/util/Map;

    move-result-object v1

    iput-object v1, p0, Lcom/beust/jcommander/JCommander;->requiredFields:Ljava/util/Map;

    .line 133
    invoke-static {}, Lcom/beust/jcommander/internal/Maps;->newHashMap()Ljava/util/Map;

    move-result-object v1

    iput-object v1, p0, Lcom/beust/jcommander/JCommander;->fields:Ljava/util/Map;

    .line 138
    invoke-static {}, Lcom/beust/jcommander/internal/Maps;->newLinkedHashMap()Ljava/util/Map;

    move-result-object v1

    iput-object v1, p0, Lcom/beust/jcommander/JCommander;->commands:Ljava/util/Map;

    .line 143
    invoke-static {}, Lcom/beust/jcommander/internal/Maps;->newLinkedHashMap()Ljava/util/Map;

    move-result-object v1

    iput-object v1, p0, Lcom/beust/jcommander/JCommander;->aliasMap:Ljava/util/Map;

    .line 160
    invoke-static {}, Lcom/beust/jcommander/internal/Lists;->newArrayList()Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/beust/jcommander/JCommander;->unknownArgs:Ljava/util/List;

    .line 847
    new-instance v1, Lcom/beust/jcommander/JCommander$DefaultVariableArity;

    invoke-direct {v1, p0, v0}, Lcom/beust/jcommander/JCommander$DefaultVariableArity;-><init>(Lcom/beust/jcommander/JCommander;Lcom/beust/jcommander/JCommander$1;)V

    iput-object v1, p0, Lcom/beust/jcommander/JCommander;->DEFAULT_VARIABLE_ARITY:Lcom/beust/jcommander/IVariableArity;

    if-eqz p1, :cond_1

    .line 213
    iput-object p1, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    .line 214
    invoke-static {p1}, Lcom/beust/jcommander/JCommander$Options;->access$000(Lcom/beust/jcommander/JCommander$Options;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 215
    new-instance p1, Lcom/beust/jcommander/internal/DefaultConverterFactory;

    invoke-direct {p1}, Lcom/beust/jcommander/internal/DefaultConverterFactory;-><init>()V

    invoke-virtual {p0, p1}, Lcom/beust/jcommander/JCommander;->addConverterFactory(Lcom/beust/jcommander/IStringConverterFactory;)V

    :cond_0
    return-void

    .line 211
    :cond_1
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "options"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .locals 2

    const/4 v0, 0x0

    .line 230
    move-object v1, v0

    check-cast v1, Ljava/util/ResourceBundle;

    invoke-direct {p0, p1, v0}, Lcom/beust/jcommander/JCommander;-><init>(Ljava/lang/Object;Ljava/util/ResourceBundle;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;Ljava/util/ResourceBundle;)V
    .locals 2
    .param p2    # Ljava/util/ResourceBundle;
        .annotation runtime Lcom/beust/jcommander/internal/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 238
    move-object v1, v0

    check-cast v1, [Ljava/lang/String;

    invoke-direct {p0, p1, p2, v0}, Lcom/beust/jcommander/JCommander;-><init>(Ljava/lang/Object;Ljava/util/ResourceBundle;[Ljava/lang/String;)V

    return-void
.end method

.method public varargs constructor <init>(Ljava/lang/Object;Ljava/util/ResourceBundle;[Ljava/lang/String;)V
    .locals 0
    .param p2    # Ljava/util/ResourceBundle;
        .annotation runtime Lcom/beust/jcommander/internal/Nullable;
        .end annotation
    .end param

    .line 247
    invoke-direct {p0}, Lcom/beust/jcommander/JCommander;-><init>()V

    .line 248
    invoke-virtual {p0, p1}, Lcom/beust/jcommander/JCommander;->addObject(Ljava/lang/Object;)V

    if-eqz p2, :cond_0

    .line 250
    invoke-virtual {p0, p2}, Lcom/beust/jcommander/JCommander;->setDescriptionsBundle(Ljava/util/ResourceBundle;)V

    .line 252
    :cond_0
    invoke-virtual {p0}, Lcom/beust/jcommander/JCommander;->createDescriptions()V

    if-eqz p3, :cond_1

    .line 254
    invoke-virtual {p0, p3}, Lcom/beust/jcommander/JCommander;->parse([Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public varargs constructor <init>(Ljava/lang/Object;[Ljava/lang/String;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 266
    invoke-direct {p0, p1}, Lcom/beust/jcommander/JCommander;-><init>(Ljava/lang/Object;)V

    .line 267
    invoke-virtual {p0, p2}, Lcom/beust/jcommander/JCommander;->parse([Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/beust/jcommander/JCommander;Ljava/lang/String;)Z
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lcom/beust/jcommander/JCommander;->isOption(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1900(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InstantiationException;,
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/reflect/InvocationTargetException;
        }
    .end annotation

    .line 48
    invoke-static {p0, p1}, Lcom/beust/jcommander/JCommander;->instantiateConverter(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private addDescription(Ljava/lang/Object;)V
    .locals 18

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    .line 606
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 608
    iget-object v0, v6, Lcom/beust/jcommander/JCommander;->parameterizedParser:Lcom/beust/jcommander/IParameterizedParser;

    invoke-interface {v0, v7}, Lcom/beust/jcommander/IParameterizedParser;->parseArg(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 609
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/beust/jcommander/Parameterized;

    .line 610
    invoke-virtual {v9}, Lcom/beust/jcommander/Parameterized;->getWrappedParameter()Lcom/beust/jcommander/WrappedParameter;

    move-result-object v0

    .line 611
    const-string v10, " multiple times"

    const-string v11, "Found the option "

    const-string v12, "Adding description for "

    const/4 v13, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/beust/jcommander/WrappedParameter;->getParameter()Lcom/beust/jcommander/Parameter;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 612
    invoke-virtual {v0}, Lcom/beust/jcommander/WrappedParameter;->getParameter()Lcom/beust/jcommander/Parameter;

    move-result-object v14

    .line 617
    invoke-interface {v14}, Lcom/beust/jcommander/Parameter;->names()[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    if-nez v0, :cond_1

    .line 618
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Found main parameter:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v0}, Lcom/beust/jcommander/JCommander;->p(Ljava/lang/String;)V

    .line 619
    iget-object v0, v6, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    if-nez v0, :cond_0

    .line 623
    new-instance v0, Lcom/beust/jcommander/JCommander$MainParameter;

    invoke-direct {v0}, Lcom/beust/jcommander/JCommander$MainParameter;-><init>()V

    iput-object v0, v6, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    .line 624
    iput-object v9, v0, Lcom/beust/jcommander/JCommander$MainParameter;->parameterized:Lcom/beust/jcommander/Parameterized;

    .line 625
    iget-object v0, v6, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    iput-object v7, v0, Lcom/beust/jcommander/JCommander$MainParameter;->object:Ljava/lang/Object;

    .line 626
    iget-object v0, v6, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    invoke-static {v0, v14}, Lcom/beust/jcommander/JCommander$MainParameter;->access$1002(Lcom/beust/jcommander/JCommander$MainParameter;Lcom/beust/jcommander/Parameter;)Lcom/beust/jcommander/Parameter;

    .line 627
    iget-object v10, v6, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    new-instance v11, Lcom/beust/jcommander/ParameterDescription;

    iget-object v0, v6, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    .line 628
    invoke-static {v0}, Lcom/beust/jcommander/JCommander$Options;->access$300(Lcom/beust/jcommander/JCommander$Options;)Ljava/util/ResourceBundle;

    move-result-object v4

    move-object v0, v11

    move-object/from16 v1, p1

    move-object v2, v14

    move-object v3, v9

    move-object/from16 v5, p0

    invoke-direct/range {v0 .. v5}, Lcom/beust/jcommander/ParameterDescription;-><init>(Ljava/lang/Object;Lcom/beust/jcommander/Parameter;Lcom/beust/jcommander/Parameterized;Ljava/util/ResourceBundle;Lcom/beust/jcommander/JCommander;)V

    .line 627
    invoke-static {v10, v11}, Lcom/beust/jcommander/JCommander$MainParameter;->access$502(Lcom/beust/jcommander/JCommander$MainParameter;Lcom/beust/jcommander/ParameterDescription;)Lcom/beust/jcommander/ParameterDescription;

    goto/16 :goto_3

    .line 620
    :cond_0
    new-instance v0, Lcom/beust/jcommander/ParameterException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Only one @Parameter with no names attribute is allowed, found:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v6, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " and "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 630
    :cond_1
    new-instance v15, Lcom/beust/jcommander/ParameterDescription;

    iget-object v0, v6, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    .line 631
    invoke-static {v0}, Lcom/beust/jcommander/JCommander$Options;->access$300(Lcom/beust/jcommander/JCommander$Options;)Ljava/util/ResourceBundle;

    move-result-object v4

    move-object v0, v15

    move-object/from16 v1, p1

    move-object v2, v14

    move-object v3, v9

    move-object/from16 v5, p0

    invoke-direct/range {v0 .. v5}, Lcom/beust/jcommander/ParameterDescription;-><init>(Ljava/lang/Object;Lcom/beust/jcommander/Parameter;Lcom/beust/jcommander/Parameterized;Ljava/util/ResourceBundle;Lcom/beust/jcommander/JCommander;)V

    .line 632
    invoke-interface {v14}, Lcom/beust/jcommander/Parameter;->names()[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    :goto_1
    if-ge v13, v1, :cond_9

    aget-object v2, v0, v13

    .line 633
    iget-object v3, v6, Lcom/beust/jcommander/JCommander;->descriptions:Ljava/util/Map;

    new-instance v4, Lcom/beust/jcommander/StringKey;

    invoke-direct {v4, v2}, Lcom/beust/jcommander/StringKey;-><init>(Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 636
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v6, v3}, Lcom/beust/jcommander/JCommander;->p(Ljava/lang/String;)V

    .line 637
    iget-object v3, v6, Lcom/beust/jcommander/JCommander;->fields:Ljava/util/Map;

    invoke-interface {v3, v9, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 638
    iget-object v3, v6, Lcom/beust/jcommander/JCommander;->descriptions:Ljava/util/Map;

    new-instance v4, Lcom/beust/jcommander/StringKey;

    invoke-direct {v4, v2}, Lcom/beust/jcommander/StringKey;-><init>(Ljava/lang/String;)V

    invoke-interface {v3, v4, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 640
    invoke-interface {v14}, Lcom/beust/jcommander/Parameter;->required()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, v6, Lcom/beust/jcommander/JCommander;->requiredFields:Ljava/util/Map;

    invoke-interface {v2, v9, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    .line 634
    :cond_3
    new-instance v0, Lcom/beust/jcommander/ParameterException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 643
    :cond_4
    invoke-virtual {v9}, Lcom/beust/jcommander/Parameterized;->getDelegateAnnotation()Lcom/beust/jcommander/ParametersDelegate;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 647
    invoke-virtual {v9, v7}, Lcom/beust/jcommander/Parameterized;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 652
    invoke-direct {v6, v0}, Lcom/beust/jcommander/JCommander;->addDescription(Ljava/lang/Object;)V

    goto/16 :goto_3

    .line 649
    :cond_5
    new-instance v0, Lcom/beust/jcommander/ParameterException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Delegate field \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Lcom/beust/jcommander/Parameterized;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\' cannot be null."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    if-eqz v0, :cond_9

    .line 653
    invoke-virtual {v0}, Lcom/beust/jcommander/WrappedParameter;->getDynamicParameter()Lcom/beust/jcommander/DynamicParameter;

    move-result-object v1

    if-eqz v1, :cond_9

    .line 657
    invoke-virtual {v0}, Lcom/beust/jcommander/WrappedParameter;->getDynamicParameter()Lcom/beust/jcommander/DynamicParameter;

    move-result-object v14

    .line 658
    invoke-interface {v14}, Lcom/beust/jcommander/DynamicParameter;->names()[Ljava/lang/String;

    move-result-object v15

    array-length v5, v15

    :goto_2
    if-ge v13, v5, :cond_9

    aget-object v4, v15, v13

    .line 659
    iget-object v0, v6, Lcom/beust/jcommander/JCommander;->descriptions:Ljava/util/Map;

    invoke-interface {v0, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 662
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v0}, Lcom/beust/jcommander/JCommander;->p(Ljava/lang/String;)V

    .line 663
    new-instance v3, Lcom/beust/jcommander/ParameterDescription;

    iget-object v0, v6, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    .line 664
    invoke-static {v0}, Lcom/beust/jcommander/JCommander$Options;->access$300(Lcom/beust/jcommander/JCommander$Options;)Ljava/util/ResourceBundle;

    move-result-object v16

    move-object v0, v3

    move-object/from16 v1, p1

    move-object v2, v14

    move-object v7, v3

    move-object v3, v9

    move-object/from16 v17, v8

    move-object v8, v4

    move-object/from16 v4, v16

    move/from16 v16, v5

    move-object/from16 v5, p0

    invoke-direct/range {v0 .. v5}, Lcom/beust/jcommander/ParameterDescription;-><init>(Ljava/lang/Object;Lcom/beust/jcommander/DynamicParameter;Lcom/beust/jcommander/Parameterized;Ljava/util/ResourceBundle;Lcom/beust/jcommander/JCommander;)V

    .line 665
    iget-object v0, v6, Lcom/beust/jcommander/JCommander;->fields:Ljava/util/Map;

    invoke-interface {v0, v9, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 666
    iget-object v0, v6, Lcom/beust/jcommander/JCommander;->descriptions:Ljava/util/Map;

    new-instance v1, Lcom/beust/jcommander/StringKey;

    invoke-direct {v1, v8}, Lcom/beust/jcommander/StringKey;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 668
    invoke-interface {v14}, Lcom/beust/jcommander/DynamicParameter;->required()Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, v6, Lcom/beust/jcommander/JCommander;->requiredFields:Ljava/util/Map;

    invoke-interface {v0, v9, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v7, p1

    move/from16 v5, v16

    move-object/from16 v8, v17

    goto :goto_2

    :cond_8
    move-object v8, v4

    .line 660
    new-instance v0, Lcom/beust/jcommander/ParameterException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_9
    :goto_3
    move-object/from16 v17, v8

    move-object/from16 v7, p1

    move-object/from16 v8, v17

    goto/16 :goto_0

    :cond_a
    return-void
.end method

.method private final determineArity([Ljava/lang/String;ILcom/beust/jcommander/ParameterDescription;Lcom/beust/jcommander/IVariableArity;)I
    .locals 1

    .line 850
    invoke-static {}, Lcom/beust/jcommander/internal/Lists;->newArrayList()Ljava/util/List;

    move-result-object p0

    :goto_0
    add-int/lit8 p2, p2, 0x1

    .line 851
    array-length v0, p1

    if-ge p2, v0, :cond_0

    .line 852
    aget-object v0, p1, p2

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 854
    :cond_0
    invoke-virtual {p3}, Lcom/beust/jcommander/ParameterDescription;->getParameter()Lcom/beust/jcommander/WrappedParameter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/beust/jcommander/WrappedParameter;->names()[Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    aget-object p1, p1, p2

    new-array p2, p2, [Ljava/lang/String;

    .line 855
    invoke-interface {p0, p2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    .line 854
    invoke-interface {p4, p1, p0}, Lcom/beust/jcommander/IVariableArity;->processVariableArity(Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private expandArgs([Ljava/lang/String;)[Ljava/lang/String;
    .locals 6

    .line 437
    invoke-static {}, Lcom/beust/jcommander/internal/Lists;->newArrayList()Ljava/util/List;

    move-result-object v0

    .line 442
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p1, v3

    .line 444
    const-string v5, "@"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    iget-object v5, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {v5}, Lcom/beust/jcommander/JCommander$Options;->access$200(Lcom/beust/jcommander/JCommander$Options;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v5, 0x1

    .line 445
    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 446
    invoke-direct {p0, v4}, Lcom/beust/jcommander/JCommander;->readFile(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    .line 448
    :cond_0
    invoke-direct {p0, v4}, Lcom/beust/jcommander/JCommander;->expandDynamicArg(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    .line 449
    invoke-interface {v0, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 455
    :cond_1
    invoke-static {}, Lcom/beust/jcommander/internal/Lists;->newArrayList()Ljava/util/List;

    move-result-object p1

    .line 456
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 457
    invoke-direct {p0, v1}, Lcom/beust/jcommander/JCommander;->isOption(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 458
    invoke-direct {p0, v1}, Lcom/beust/jcommander/JCommander;->getSeparatorFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 459
    const-string v4, " "

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 460
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "["

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "]"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    .line 461
    array-length v3, v1

    move v4, v2

    :goto_3
    if-ge v4, v3, :cond_2

    aget-object v5, v1, v4

    .line 462
    invoke-interface {p1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 465
    :cond_3
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 468
    :cond_4
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 472
    :cond_5
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    new-array p0, p0, [Ljava/lang/String;

    invoke-interface {p1, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method private expandDynamicArg(Ljava/lang/String;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 476
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->descriptions:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/beust/jcommander/ParameterDescription;

    .line 477
    invoke-virtual {v0}, Lcom/beust/jcommander/ParameterDescription;->isDynamicParameter()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 478
    invoke-virtual {v0}, Lcom/beust/jcommander/ParameterDescription;->getParameter()Lcom/beust/jcommander/WrappedParameter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/beust/jcommander/WrappedParameter;->names()[Ljava/lang/String;

    move-result-object v0

    array-length v3, v0

    move v4, v1

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v0, v4

    .line 479
    invoke-virtual {p1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    const/4 p0, 0x2

    .line 480
    new-array p0, p0, [Ljava/lang/String;

    aput-object v5, p0, v1

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, p0, v2

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 486
    :cond_2
    new-array p0, v2, [Ljava/lang/String;

    aput-object p1, p0, v1

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private findCommand(Lcom/beust/jcommander/JCommander$ProgramName;)Lcom/beust/jcommander/JCommander;
    .locals 2

    .line 1489
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->commands:Ljava/util/Map;

    iget-object v1, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    .line 1490
    invoke-static {v1}, Lcom/beust/jcommander/JCommander$Options;->access$600(Lcom/beust/jcommander/JCommander$Options;)Z

    move-result v1

    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {p0}, Lcom/beust/jcommander/JCommander$Options;->access$700(Lcom/beust/jcommander/JCommander$Options;)Z

    move-result p0

    .line 1489
    invoke-static {v0, p1, v1, p0}, Lcom/beust/jcommander/FuzzyMap;->findInMap(Ljava/util/Map;Lcom/beust/jcommander/FuzzyMap$IKey;ZZ)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/beust/jcommander/JCommander;

    return-object p0
.end method

.method private findConverterInstance(Lcom/beust/jcommander/Parameter;Ljava/lang/Class;Ljava/lang/String;)Lcom/beust/jcommander/IStringConverter;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/beust/jcommander/Parameter;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Lcom/beust/jcommander/IStringConverter<",
            "*>;"
        }
    .end annotation

    .line 1288
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {p0}, Lcom/beust/jcommander/JCommander$Options;->access$000(Lcom/beust/jcommander/JCommander$Options;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/beust/jcommander/IStringConverterInstanceFactory;

    .line 1289
    invoke-interface {v0, p1, p2, p3}, Lcom/beust/jcommander/IStringConverterInstanceFactory;->getConverterInstance(Lcom/beust/jcommander/Parameter;Ljava/lang/Class;Ljava/lang/String;)Lcom/beust/jcommander/IStringConverter;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private findParameterDescription(Ljava/lang/String;)Lcom/beust/jcommander/ParameterDescription;
    .locals 2

    .line 1484
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->descriptions:Ljava/util/Map;

    new-instance v1, Lcom/beust/jcommander/StringKey;

    invoke-direct {v1, p1}, Lcom/beust/jcommander/StringKey;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    .line 1485
    invoke-static {p1}, Lcom/beust/jcommander/JCommander$Options;->access$600(Lcom/beust/jcommander/JCommander$Options;)Z

    move-result p1

    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {p0}, Lcom/beust/jcommander/JCommander$Options;->access$700(Lcom/beust/jcommander/JCommander$Options;)Z

    move-result p0

    .line 1484
    invoke-static {v0, v1, p1, p0}, Lcom/beust/jcommander/FuzzyMap;->findInMap(Ljava/util/Map;Lcom/beust/jcommander/FuzzyMap$IKey;ZZ)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/beust/jcommander/ParameterDescription;

    return-object p0
.end method

.method private findProgramName(Ljava/lang/String;)Lcom/beust/jcommander/JCommander$ProgramName;
    .locals 2

    .line 1494
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->aliasMap:Ljava/util/Map;

    new-instance v1, Lcom/beust/jcommander/StringKey;

    invoke-direct {v1, p1}, Lcom/beust/jcommander/StringKey;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    .line 1495
    invoke-static {p1}, Lcom/beust/jcommander/JCommander$Options;->access$600(Lcom/beust/jcommander/JCommander$Options;)Z

    move-result p1

    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {p0}, Lcom/beust/jcommander/JCommander$Options;->access$700(Lcom/beust/jcommander/JCommander$Options;)Z

    move-result p0

    .line 1494
    invoke-static {v0, v1, p1, p0}, Lcom/beust/jcommander/FuzzyMap;->findInMap(Ljava/util/Map;Lcom/beust/jcommander/FuzzyMap$IKey;ZZ)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/beust/jcommander/JCommander$ProgramName;

    return-object p0
.end method

.method private getDescriptionFor(Ljava/lang/String;)Lcom/beust/jcommander/ParameterDescription;
    .locals 0

    .line 542
    invoke-direct {p0, p1}, Lcom/beust/jcommander/JCommander;->getPrefixDescriptionFor(Ljava/lang/String;)Lcom/beust/jcommander/ParameterDescription;

    move-result-object p0

    return-object p0
.end method

.method private getPrefixDescriptionFor(Ljava/lang/String;)Lcom/beust/jcommander/ParameterDescription;
    .locals 4

    .line 530
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->descriptions:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 531
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/beust/jcommander/FuzzyMap$IKey;

    invoke-interface {v2}, Lcom/beust/jcommander/FuzzyMap$IKey;->getName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {v3}, Lcom/beust/jcommander/JCommander$Options;->access$600(Lcom/beust/jcommander/JCommander$Options;)Z

    move-result v3

    invoke-static {p1, v2, v3}, Lcom/beust/jcommander/Strings;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/beust/jcommander/ParameterDescription;

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private getSeparatorFor(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 546
    invoke-direct {p0, p1}, Lcom/beust/jcommander/JCommander;->getDescriptionFor(Ljava/lang/String;)Lcom/beust/jcommander/ParameterDescription;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 550
    invoke-virtual {p0}, Lcom/beust/jcommander/ParameterDescription;->getObject()Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-class p1, Lcom/beust/jcommander/Parameters;

    invoke-virtual {p0, p1}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object p0

    check-cast p0, Lcom/beust/jcommander/Parameters;

    if-eqz p0, :cond_0

    .line 551
    invoke-interface {p0}, Lcom/beust/jcommander/Parameters;->separators()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 554
    :cond_0
    const-string p0, " "

    return-object p0
.end method

.method private handleBooleanOption(Lcom/beust/jcommander/ParameterDescription;Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/beust/jcommander/ParameterDescription;",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 826
    invoke-virtual {p1}, Lcom/beust/jcommander/ParameterDescription;->getParameterized()Lcom/beust/jcommander/Parameterized;

    move-result-object v0

    invoke-virtual {p1}, Lcom/beust/jcommander/ParameterDescription;->getObject()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/beust/jcommander/Parameterized;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    .line 827
    const-string v1, "true"

    if-eqz v0, :cond_1

    .line 828
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_0

    const-string v1, "false"

    :cond_0
    invoke-virtual {p1, v1}, Lcom/beust/jcommander/ParameterDescription;->addValue(Ljava/lang/String;)V

    goto :goto_0

    .line 829
    :cond_1
    invoke-virtual {p2}, Ljava/lang/Class;->isPrimitive()Z

    move-result p2

    if-nez p2, :cond_2

    .line 830
    invoke-virtual {p1, v1}, Lcom/beust/jcommander/ParameterDescription;->addValue(Ljava/lang/String;)V

    .line 832
    :cond_2
    :goto_0
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->requiredFields:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/beust/jcommander/ParameterDescription;->getParameterized()Lcom/beust/jcommander/Parameterized;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private initMainParameterValue(Ljava/lang/String;)V
    .locals 2

    .line 960
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    if-eqz v0, :cond_3

    .line 965
    iget-object p1, v0, Lcom/beust/jcommander/JCommander$MainParameter;->parameterized:Lcom/beust/jcommander/Parameterized;

    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    iget-object v0, v0, Lcom/beust/jcommander/JCommander$MainParameter;->object:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Lcom/beust/jcommander/Parameterized;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 966
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    iget-object v0, v0, Lcom/beust/jcommander/JCommander$MainParameter;->parameterized:Lcom/beust/jcommander/Parameterized;

    invoke-virtual {v0}, Lcom/beust/jcommander/Parameterized;->getType()Ljava/lang/Class;

    move-result-object v0

    .line 969
    const-class v1, Ljava/util/List;

    invoke-virtual {v1, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_2

    if-nez p1, :cond_0

    .line 972
    invoke-static {}, Lcom/beust/jcommander/internal/Lists;->newArrayList()Ljava/util/List;

    move-result-object p1

    goto :goto_0

    .line 974
    :cond_0
    check-cast p1, Ljava/util/List;

    .line 977
    :goto_0
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    invoke-static {v0}, Lcom/beust/jcommander/JCommander$MainParameter;->access$1400(Lcom/beust/jcommander/JCommander$MainParameter;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 978
    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 979
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/beust/jcommander/JCommander$MainParameter;->access$1402(Lcom/beust/jcommander/JCommander$MainParameter;Z)Z

    .line 982
    :cond_1
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    invoke-static {v0, p1}, Lcom/beust/jcommander/JCommander$MainParameter;->access$1502(Lcom/beust/jcommander/JCommander$MainParameter;Ljava/util/List;)Ljava/util/List;

    .line 983
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    iget-object v0, v0, Lcom/beust/jcommander/JCommander$MainParameter;->parameterized:Lcom/beust/jcommander/Parameterized;

    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    iget-object p0, p0, Lcom/beust/jcommander/JCommander$MainParameter;->object:Ljava/lang/Object;

    invoke-virtual {v0, p0, p1}, Lcom/beust/jcommander/Parameterized;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_2
    return-void

    .line 961
    :cond_3
    new-instance p0, Lcom/beust/jcommander/ParameterException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Was passed main parameter \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\' but no main parameter was defined in your arg class"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private initializeDefaultValue(Lcom/beust/jcommander/ParameterDescription;)V
    .locals 5

    .line 675
    invoke-virtual {p1}, Lcom/beust/jcommander/ParameterDescription;->getParameter()Lcom/beust/jcommander/WrappedParameter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/beust/jcommander/WrappedParameter;->names()[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 676
    iget-object v4, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {v4}, Lcom/beust/jcommander/JCommander$Options;->access$400(Lcom/beust/jcommander/JCommander$Options;)Lcom/beust/jcommander/IDefaultProvider;

    move-result-object v4

    invoke-interface {v4, v3}, Lcom/beust/jcommander/IDefaultProvider;->getDefaultValueFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 678
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Initializing "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " with default value:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/beust/jcommander/JCommander;->p(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 679
    invoke-virtual {p1, v4, v0}, Lcom/beust/jcommander/ParameterDescription;->addValue(Ljava/lang/String;Z)V

    .line 681
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->requiredFields:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/beust/jcommander/ParameterDescription;->getParameterized()Lcom/beust/jcommander/Parameterized;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private initializeDefaultValues()V
    .locals 2

    .line 368
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {v0}, Lcom/beust/jcommander/JCommander$Options;->access$400(Lcom/beust/jcommander/JCommander$Options;)Lcom/beust/jcommander/IDefaultProvider;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 369
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->descriptions:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/beust/jcommander/ParameterDescription;

    .line 370
    invoke-direct {p0, v1}, Lcom/beust/jcommander/JCommander;->initializeDefaultValue(Lcom/beust/jcommander/ParameterDescription;)V

    goto :goto_0

    .line 373
    :cond_0
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->commands:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 374
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/beust/jcommander/JCommander;

    invoke-direct {v0}, Lcom/beust/jcommander/JCommander;->initializeDefaultValues()V

    goto :goto_1

    :cond_1
    return-void
.end method

.method private static instantiateConverter(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InstantiationException;,
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/reflect/InvocationTargetException;
        }
    .end annotation

    .line 1359
    invoke-virtual {p1}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v4, v1

    move-object v5, v4

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_2

    aget-object v6, p1, v3

    const/4 v7, 0x1

    .line 1360
    invoke-virtual {v6, v7}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 1361
    invoke-virtual {v6}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    .line 1362
    array-length v9, v8

    if-ne v9, v7, :cond_0

    aget-object v7, v8, v2

    const-class v9, Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    move-object v4, v6

    goto :goto_1

    .line 1364
    :cond_0
    array-length v7, v8

    if-nez v7, :cond_1

    move-object v5, v6

    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    if-eqz v4, :cond_3

    .line 1370
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v4, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_2

    :cond_3
    if-eqz v5, :cond_4

    .line 1372
    new-array p0, v2, [Ljava/lang/Object;

    invoke-virtual {v5, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    :cond_4
    :goto_2
    return-object v1
.end method

.method private isBooleanType(Ljava/lang/Class;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)Z"
        }
    .end annotation

    .line 821
    const-class p0, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p0

    if-nez p0, :cond_1

    sget-object p0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-virtual {p0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private isOption(Ljava/lang/String;)Z
    .locals 3

    .line 515
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {v0}, Lcom/beust/jcommander/JCommander$Options;->access$800(Lcom/beust/jcommander/JCommander$Options;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 517
    :cond_0
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {v0}, Lcom/beust/jcommander/JCommander$Options;->access$600(Lcom/beust/jcommander/JCommander$Options;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 519
    :goto_0
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->descriptions:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/beust/jcommander/FuzzyMap$IKey;

    .line 520
    invoke-direct {p0, p1, v2}, Lcom/beust/jcommander/JCommander;->matchArg(Ljava/lang/String;Lcom/beust/jcommander/FuzzyMap$IKey;)Z

    move-result v2

    if-eqz v2, :cond_2

    return v1

    .line 522
    :cond_3
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->commands:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/beust/jcommander/FuzzyMap$IKey;

    .line 523
    invoke-direct {p0, p1, v2}, Lcom/beust/jcommander/JCommander;->matchArg(Ljava/lang/String;Lcom/beust/jcommander/FuzzyMap$IKey;)Z

    move-result v2

    if-eqz v2, :cond_4

    return v1

    :cond_5
    const/4 p0, 0x0

    return p0
.end method

.method private matchArg(Ljava/lang/String;Lcom/beust/jcommander/FuzzyMap$IKey;)Z
    .locals 3

    .line 490
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {v0}, Lcom/beust/jcommander/JCommander$Options;->access$600(Lcom/beust/jcommander/JCommander$Options;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 491
    invoke-interface {p2}, Lcom/beust/jcommander/FuzzyMap$IKey;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 492
    :cond_0
    invoke-interface {p2}, Lcom/beust/jcommander/FuzzyMap$IKey;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 493
    :goto_0
    iget-object v1, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {v1}, Lcom/beust/jcommander/JCommander$Options;->access$700(Lcom/beust/jcommander/JCommander$Options;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 494
    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4

    return v2

    .line 496
    :cond_1
    iget-object v1, p0, Lcom/beust/jcommander/JCommander;->descriptions:Ljava/util/Map;

    invoke-interface {v1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/beust/jcommander/ParameterDescription;

    if-eqz p2, :cond_3

    .line 500
    invoke-direct {p0, p1}, Lcom/beust/jcommander/JCommander;->getSeparatorFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 501
    const-string p2, " "

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    .line 502
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4

    return v2

    .line 504
    :cond_2
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    return v2

    .line 508
    :cond_3
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    return v2

    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method public static newBuilder()Lcom/beust/jcommander/JCommander$Builder;
    .locals 1

    .line 1068
    new-instance v0, Lcom/beust/jcommander/JCommander$Builder;

    invoke-direct {v0}, Lcom/beust/jcommander/JCommander$Builder;-><init>()V

    return-object v0
.end method

.method private p(Ljava/lang/String;)V
    .locals 2

    .line 1245
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {v0}, Lcom/beust/jcommander/JCommander$Options;->access$1800(Lcom/beust/jcommander/JCommander$Options;)I

    move-result v0

    if-gtz v0, :cond_0

    const-string v0, "jcommander.debug"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1246
    :cond_0
    invoke-virtual {p0}, Lcom/beust/jcommander/JCommander;->getConsole()Lcom/beust/jcommander/internal/Console;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[JCommander] "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/beust/jcommander/internal/Console;->println(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private varargs parse(Z[Ljava/lang/String;)V
    .locals 4

    .line 357
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Parsing \""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 358
    const-string v1, " "

    invoke-static {v1, p2}, Lcom/beust/jcommander/Strings;->join(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\"\n  with:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/beust/jcommander/JCommander;->objects:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/beust/jcommander/Strings;->join(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 359
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/beust/jcommander/JCommander;->p(Ljava/lang/String;)V

    .line 361
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->descriptions:Ljava/util/Map;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/beust/jcommander/JCommander;->createDescriptions()V

    .line 362
    :cond_0
    invoke-direct {p0}, Lcom/beust/jcommander/JCommander;->initializeDefaultValues()V

    .line 363
    invoke-direct {p0, p2}, Lcom/beust/jcommander/JCommander;->expandArgs([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2, p1}, Lcom/beust/jcommander/JCommander;->parseValues([Ljava/lang/String;Z)V

    if-eqz p1, :cond_1

    .line 364
    invoke-direct {p0}, Lcom/beust/jcommander/JCommander;->validateOptions()V

    :cond_1
    return-void
.end method

.method private parseValues([Ljava/lang/String;Z)V
    .locals 13

    const/4 v0, 0x0

    move v7, v0

    move v8, v7

    move v9, v8

    .line 697
    :goto_0
    array-length v1, p1

    const/4 v10, 0x1

    if-ge v7, v1, :cond_10

    if-nez v8, :cond_10

    .line 698
    aget-object v1, p1, v7

    .line 699
    invoke-static {v1}, Lcom/beust/jcommander/JCommander;->trim(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 700
    aput-object v2, p1, v7

    .line 701
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Parsing arg: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/beust/jcommander/JCommander;->p(Ljava/lang/String;)V

    .line 703
    invoke-virtual {p0, v1}, Lcom/beust/jcommander/JCommander;->findCommandByAlias(Ljava/lang/String;)Lcom/beust/jcommander/JCommander;

    move-result-object v3

    .line 705
    const-string v4, "--"

    if-nez v9, :cond_7

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7

    invoke-direct {p0, v2}, Lcom/beust/jcommander/JCommander;->isOption(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_7

    if-nez v3, :cond_7

    .line 709
    invoke-direct {p0, v2}, Lcom/beust/jcommander/JCommander;->findParameterDescription(Ljava/lang/String;)Lcom/beust/jcommander/ParameterDescription;

    move-result-object v11

    if-eqz v11, :cond_4

    .line 712
    invoke-virtual {v11}, Lcom/beust/jcommander/ParameterDescription;->getParameter()Lcom/beust/jcommander/WrappedParameter;

    move-result-object v1

    invoke-virtual {v1}, Lcom/beust/jcommander/WrappedParameter;->password()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 713
    invoke-direct {p0, p1, v7, v11, p2}, Lcom/beust/jcommander/JCommander;->processPassword([Ljava/lang/String;ILcom/beust/jcommander/ParameterDescription;Z)I

    move-result v1

    :cond_0
    :goto_1
    move v10, v1

    goto/16 :goto_7

    .line 715
    :cond_1
    invoke-virtual {v11}, Lcom/beust/jcommander/ParameterDescription;->getParameter()Lcom/beust/jcommander/WrappedParameter;

    move-result-object v1

    invoke-virtual {v1}, Lcom/beust/jcommander/WrappedParameter;->variableArity()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 719
    invoke-direct {p0, p1, v7, v11, p2}, Lcom/beust/jcommander/JCommander;->processVariableArity([Ljava/lang/String;ILcom/beust/jcommander/ParameterDescription;Z)I

    move-result v1

    goto :goto_1

    .line 724
    :cond_2
    invoke-virtual {v11}, Lcom/beust/jcommander/ParameterDescription;->getParameterized()Lcom/beust/jcommander/Parameterized;

    move-result-object v1

    invoke-virtual {v1}, Lcom/beust/jcommander/Parameterized;->getType()Ljava/lang/Class;

    move-result-object v6

    .line 728
    invoke-virtual {v11}, Lcom/beust/jcommander/ParameterDescription;->getParameter()Lcom/beust/jcommander/WrappedParameter;

    move-result-object v1

    invoke-virtual {v1}, Lcom/beust/jcommander/WrappedParameter;->arity()I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_3

    invoke-direct {p0, v6}, Lcom/beust/jcommander/JCommander;->isBooleanType(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 729
    invoke-direct {p0, v11, v6}, Lcom/beust/jcommander/JCommander;->handleBooleanOption(Lcom/beust/jcommander/ParameterDescription;Ljava/lang/Class;)V

    move v1, v10

    goto :goto_2

    :cond_3
    move-object v1, p0

    move-object v2, p1

    move v3, v7

    move-object v4, v11

    move v5, p2

    .line 731
    invoke-direct/range {v1 .. v6}, Lcom/beust/jcommander/JCommander;->processFixedArity([Ljava/lang/String;ILcom/beust/jcommander/ParameterDescription;ZLjava/lang/Class;)I

    move-result v1

    .line 734
    :goto_2
    invoke-virtual {v11}, Lcom/beust/jcommander/ParameterDescription;->isHelp()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 735
    iput-boolean v10, p0, Lcom/beust/jcommander/JCommander;->helpWasSpecified:Z

    goto :goto_1

    .line 740
    :cond_4
    iget-object v2, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {v2}, Lcom/beust/jcommander/JCommander$Options;->access$800(Lcom/beust/jcommander/JCommander$Options;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 741
    iget-object v2, p0, Lcom/beust/jcommander/JCommander;->unknownArgs:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    .line 743
    :goto_3
    array-length v1, p1

    if-ge v7, v1, :cond_5

    aget-object v1, p1, v7

    invoke-direct {p0, v1}, Lcom/beust/jcommander/JCommander;->isOption(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 744
    iget-object v1, p0, Lcom/beust/jcommander/JCommander;->unknownArgs:Ljava/util/List;

    add-int/lit8 v2, v7, 0x1

    aget-object v3, p1, v7

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v7, v2

    goto :goto_3

    :cond_5
    move v10, v0

    goto/16 :goto_7

    .line 748
    :cond_6
    new-instance p0, Lcom/beust/jcommander/ParameterException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Unknown option: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 755
    :cond_7
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    if-nez v9, :cond_8

    move v9, v10

    goto/16 :goto_7

    .line 758
    :cond_8
    iget-object v4, p0, Lcom/beust/jcommander/JCommander;->commands:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_c

    .line 762
    invoke-direct {p0, v1}, Lcom/beust/jcommander/JCommander;->initMainParameterValue(Ljava/lang/String;)V

    .line 769
    iget-object v1, p0, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    invoke-static {v1}, Lcom/beust/jcommander/JCommander$MainParameter;->access$1000(Lcom/beust/jcommander/JCommander$MainParameter;)Lcom/beust/jcommander/Parameter;

    move-result-object v1

    invoke-interface {v1}, Lcom/beust/jcommander/Parameter;->converter()Ljava/lang/Class;

    move-result-object v1

    const/4 v3, 0x0

    if-eqz v1, :cond_9

    iget-object v1, p0, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    invoke-static {v1}, Lcom/beust/jcommander/JCommander$MainParameter;->access$1000(Lcom/beust/jcommander/JCommander$MainParameter;)Lcom/beust/jcommander/Parameter;

    move-result-object v1

    invoke-interface {v1}, Lcom/beust/jcommander/Parameter;->converter()Ljava/lang/Class;

    move-result-object v1

    const-class v4, Lcom/beust/jcommander/converters/NoConverter;

    if-eq v1, v4, :cond_9

    .line 770
    iget-object v1, p0, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    iget-object v1, v1, Lcom/beust/jcommander/JCommander$MainParameter;->parameterized:Lcom/beust/jcommander/Parameterized;

    iget-object v4, p0, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    iget-object v4, v4, Lcom/beust/jcommander/JCommander$MainParameter;->parameterized:Lcom/beust/jcommander/Parameterized;

    invoke-virtual {v4}, Lcom/beust/jcommander/Parameterized;->getType()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {p0, v1, v4, v3, v2}, Lcom/beust/jcommander/JCommander;->convertValue(Lcom/beust/jcommander/Parameterized;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_4

    :cond_9
    move-object v1, v2

    .line 773
    :goto_4
    iget-object v4, p0, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    iget-object v4, v4, Lcom/beust/jcommander/JCommander$MainParameter;->parameterized:Lcom/beust/jcommander/Parameterized;

    invoke-virtual {v4}, Lcom/beust/jcommander/Parameterized;->getGenericType()Ljava/lang/reflect/Type;

    move-result-object v4

    .line 774
    instance-of v5, v4, Ljava/lang/reflect/ParameterizedType;

    if-eqz v5, :cond_a

    .line 775
    check-cast v4, Ljava/lang/reflect/ParameterizedType;

    .line 776
    invoke-interface {v4}, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;

    move-result-object v4

    aget-object v4, v4, v0

    .line 777
    instance-of v5, v4, Ljava/lang/Class;

    if-eqz v5, :cond_a

    .line 778
    iget-object v1, p0, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    iget-object v1, v1, Lcom/beust/jcommander/JCommander$MainParameter;->parameterized:Lcom/beust/jcommander/Parameterized;

    check-cast v4, Ljava/lang/Class;

    invoke-virtual {p0, v1, v4, v3, v2}, Lcom/beust/jcommander/JCommander;->convertValue(Lcom/beust/jcommander/Parameterized;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 782
    :cond_a
    iget-object v3, p0, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    invoke-static {v3}, Lcom/beust/jcommander/JCommander$MainParameter;->access$1000(Lcom/beust/jcommander/JCommander$MainParameter;)Lcom/beust/jcommander/Parameter;

    move-result-object v3

    invoke-interface {v3}, Lcom/beust/jcommander/Parameter;->validateWith()[Ljava/lang/Class;

    move-result-object v3

    array-length v4, v3

    move v5, v0

    :goto_5
    if-ge v5, v4, :cond_b

    aget-object v6, v3, v5

    .line 784
    iget-object v11, p0, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    invoke-static {v11}, Lcom/beust/jcommander/JCommander$MainParameter;->access$500(Lcom/beust/jcommander/JCommander$MainParameter;)Lcom/beust/jcommander/ParameterDescription;

    move-result-object v11

    const-string v12, "Default"

    invoke-virtual {v11, v6, v12, v2}, Lcom/beust/jcommander/ParameterDescription;->validateParameter(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    .line 788
    :cond_b
    iget-object v2, p0, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    invoke-static {v2}, Lcom/beust/jcommander/JCommander$MainParameter;->access$500(Lcom/beust/jcommander/JCommander$MainParameter;)Lcom/beust/jcommander/ParameterDescription;

    move-result-object v2

    invoke-virtual {v2, v10}, Lcom/beust/jcommander/ParameterDescription;->setAssigned(Z)V

    .line 789
    iget-object v2, p0, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    invoke-virtual {v2, v1}, Lcom/beust/jcommander/JCommander$MainParameter;->addValue(Ljava/lang/Object;)V

    goto :goto_7

    :cond_c
    if-nez v3, :cond_e

    if-nez p2, :cond_d

    goto :goto_6

    .line 795
    :cond_d
    new-instance p0, Lcom/beust/jcommander/MissingCommandException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Expected a command, got "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v1}, Lcom/beust/jcommander/MissingCommandException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p0

    :cond_e
    :goto_6
    if-eqz v3, :cond_f

    .line 797
    iget-object v2, v3, Lcom/beust/jcommander/JCommander;->programName:Lcom/beust/jcommander/JCommander$ProgramName;

    invoke-static {v2}, Lcom/beust/jcommander/JCommander$ProgramName;->access$1100(Lcom/beust/jcommander/JCommander$ProgramName;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/beust/jcommander/JCommander;->parsedCommand:Ljava/lang/String;

    .line 798
    iput-object v1, p0, Lcom/beust/jcommander/JCommander;->parsedAlias:Ljava/lang/String;

    add-int/lit8 v1, v7, 0x1

    .line 803
    invoke-direct {p0, p1, v1}, Lcom/beust/jcommander/JCommander;->subArray([Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, p2, v1}, Lcom/beust/jcommander/JCommander;->parse(Z[Ljava/lang/String;)V

    move v8, v10

    :cond_f
    :goto_7
    add-int/2addr v7, v10

    goto/16 :goto_0

    .line 812
    :cond_10
    iget-object p1, p0, Lcom/beust/jcommander/JCommander;->descriptions:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_11
    :goto_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_12

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/beust/jcommander/ParameterDescription;

    .line 813
    invoke-virtual {p2}, Lcom/beust/jcommander/ParameterDescription;->isAssigned()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 814
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->fields:Ljava/util/Map;

    invoke-virtual {p2}, Lcom/beust/jcommander/ParameterDescription;->getParameterized()Lcom/beust/jcommander/Parameterized;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/beust/jcommander/ParameterDescription;

    invoke-virtual {p2, v10}, Lcom/beust/jcommander/ParameterDescription;->setAssigned(Z)V

    goto :goto_8

    :cond_12
    return-void
.end method

.method private static pluralize(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, p2

    :goto_0
    return-object p1
.end method

.method private processFixedArity([Ljava/lang/String;ILcom/beust/jcommander/ParameterDescription;ZLjava/lang/Class;)I
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            "I",
            "Lcom/beust/jcommander/ParameterDescription;",
            "Z",
            "Ljava/lang/Class<",
            "*>;)I"
        }
    .end annotation

    .line 898
    invoke-virtual {p3}, Lcom/beust/jcommander/ParameterDescription;->getParameter()Lcom/beust/jcommander/WrappedParameter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/beust/jcommander/WrappedParameter;->arity()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    move v7, v0

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-object v4, p3

    move v5, p4

    move-object v6, p5

    .line 901
    invoke-direct/range {v1 .. v7}, Lcom/beust/jcommander/JCommander;->processFixedArity([Ljava/lang/String;ILcom/beust/jcommander/ParameterDescription;ZLjava/lang/Class;I)I

    move-result p0

    return p0
.end method

.method private processFixedArity([Ljava/lang/String;ILcom/beust/jcommander/ParameterDescription;ZLjava/lang/Class;I)I
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            "I",
            "Lcom/beust/jcommander/ParameterDescription;",
            "Z",
            "Ljava/lang/Class<",
            "*>;I)I"
        }
    .end annotation

    .line 907
    aget-object v6, p1, p2

    const/4 v7, 0x1

    if-nez p6, :cond_0

    .line 909
    invoke-direct {p0, p5}, Lcom/beust/jcommander/JCommander;->isBooleanType(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 910
    invoke-direct {p0, p3, p5}, Lcom/beust/jcommander/JCommander;->handleBooleanOption(Lcom/beust/jcommander/ParameterDescription;Ljava/lang/Class;)V

    goto :goto_1

    .line 911
    :cond_0
    const-string p5, "Expected a value after parameter "

    if-eqz p6, :cond_5

    .line 913
    array-length v0, p1

    sub-int/2addr v0, v7

    if-ge p2, v0, :cond_4

    add-int/lit8 p5, p2, 0x1

    .line 914
    aget-object p5, p1, p5

    const-string v0, "--"

    invoke-virtual {v0, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    add-int v0, p2, p6

    .line 917
    array-length v1, p1

    if-ge v0, v1, :cond_3

    const/4 v0, 0x0

    move v8, v7

    :goto_0
    if-gt v8, p6, :cond_1

    add-int v0, p2, v8

    add-int/2addr v0, p5

    .line 919
    aget-object v2, p1, v0

    add-int/lit8 v5, v8, -0x1

    const/4 v3, 0x0

    move-object v0, p3

    move-object v1, v6

    move v4, p4

    .line 920
    invoke-virtual/range {v0 .. v5}, Lcom/beust/jcommander/ParameterDescription;->addValue(Ljava/lang/String;Ljava/lang/String;ZZI)Ljava/lang/Object;

    move-result-object v0

    .line 921
    iget-object v1, p0, Lcom/beust/jcommander/JCommander;->requiredFields:Ljava/util/Map;

    invoke-virtual {p3}, Lcom/beust/jcommander/ParameterDescription;->getParameterized()Lcom/beust/jcommander/Parameterized;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    if-eqz p4, :cond_2

    .line 925
    invoke-virtual {p3, v6, v0}, Lcom/beust/jcommander/ParameterDescription;->validateValueParameter(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_2
    :goto_1
    add-int/2addr p6, v7

    return p6

    .line 929
    :cond_3
    new-instance p0, Lcom/beust/jcommander/ParameterException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Expected "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " values after "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 932
    :cond_4
    new-instance p0, Lcom/beust/jcommander/ParameterException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 912
    :cond_5
    new-instance p0, Lcom/beust/jcommander/ParameterException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private processPassword([Ljava/lang/String;ILcom/beust/jcommander/ParameterDescription;Z)I
    .locals 9

    .line 862
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->DEFAULT_VARIABLE_ARITY:Lcom/beust/jcommander/IVariableArity;

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/beust/jcommander/JCommander;->determineArity([Ljava/lang/String;ILcom/beust/jcommander/ParameterDescription;Lcom/beust/jcommander/IVariableArity;)I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 865
    invoke-virtual {p3}, Lcom/beust/jcommander/ParameterDescription;->getDescription()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3}, Lcom/beust/jcommander/ParameterDescription;->getParameter()Lcom/beust/jcommander/WrappedParameter;

    move-result-object p2

    invoke-virtual {p2}, Lcom/beust/jcommander/WrappedParameter;->echoInput()Z

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/beust/jcommander/JCommander;->readPassword(Ljava/lang/String;Z)[C

    move-result-object p1

    .line 866
    new-instance p2, Ljava/lang/String;

    invoke-direct {p2, p1}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {p3, p2}, Lcom/beust/jcommander/ParameterDescription;->addValue(Ljava/lang/String;)V

    .line 867
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->requiredFields:Ljava/util/Map;

    invoke-virtual {p3}, Lcom/beust/jcommander/ParameterDescription;->getParameterized()Lcom/beust/jcommander/Parameterized;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return v1

    :cond_0
    if-ne v0, v1, :cond_1

    .line 871
    const-class v7, Ljava/util/List;

    const/4 v8, 0x1

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    move v6, p4

    invoke-direct/range {v2 .. v8}, Lcom/beust/jcommander/JCommander;->processFixedArity([Ljava/lang/String;ILcom/beust/jcommander/ParameterDescription;ZLjava/lang/Class;I)I

    move-result p0

    return p0

    .line 873
    :cond_1
    new-instance p0, Lcom/beust/jcommander/ParameterException;

    const-string p1, "Password parameter must have at most 1 argument."

    invoke-direct {p0, p1}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private processVariableArity([Ljava/lang/String;ILcom/beust/jcommander/ParameterDescription;Z)I
    .locals 8

    .line 881
    invoke-virtual {p3}, Lcom/beust/jcommander/ParameterDescription;->getObject()Ljava/lang/Object;

    move-result-object v0

    .line 883
    instance-of v1, v0, Lcom/beust/jcommander/IVariableArity;

    if-nez v1, :cond_0

    .line 884
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->DEFAULT_VARIABLE_ARITY:Lcom/beust/jcommander/IVariableArity;

    goto :goto_0

    .line 886
    :cond_0
    check-cast v0, Lcom/beust/jcommander/IVariableArity;

    .line 889
    :goto_0
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/beust/jcommander/JCommander;->determineArity([Ljava/lang/String;ILcom/beust/jcommander/ParameterDescription;Lcom/beust/jcommander/IVariableArity;)I

    move-result v7

    .line 890
    const-class v6, Ljava/util/List;

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-object v4, p3

    move v5, p4

    invoke-direct/range {v1 .. v7}, Lcom/beust/jcommander/JCommander;->processFixedArity([Ljava/lang/String;ILcom/beust/jcommander/ParameterDescription;ZLjava/lang/Class;I)I

    move-result p0

    return p0
.end method

.method private readFile(Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 565
    invoke-static {}, Lcom/beust/jcommander/internal/Lists;->newArrayList()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 567
    :try_start_0
    new-array v1, v1, [Ljava/lang/String;

    invoke-static {p1, v1}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v1

    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {p0}, Lcom/beust/jcommander/JCommander$Options;->access$900(Lcom/beust/jcommander/JCommander$Options;)Ljava/nio/charset/Charset;

    move-result-object p0

    invoke-static {v1, p0}, Ljava/nio/file/Files;->newBufferedReader(Ljava/nio/file/Path;Ljava/nio/charset/Charset;)Ljava/io/BufferedReader;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 570
    :cond_0
    :goto_0
    :try_start_1
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 572
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    const-string v3, "#"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 573
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_1
    if-eqz p0, :cond_2

    .line 576
    :try_start_2
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    :cond_2
    return-object v0

    :catchall_0
    move-exception v0

    if-eqz p0, :cond_3

    .line 567
    :try_start_3
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    throw v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p0

    .line 577
    new-instance v0, Lcom/beust/jcommander/ParameterException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Could not read file "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ": "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private readPassword(Ljava/lang/String;Z)[C
    .locals 2

    .line 943
    invoke-virtual {p0}, Lcom/beust/jcommander/JCommander;->getConsole()Lcom/beust/jcommander/internal/Console;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ": "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/beust/jcommander/internal/Console;->print(Ljava/lang/String;)V

    .line 944
    invoke-virtual {p0}, Lcom/beust/jcommander/JCommander;->getConsole()Lcom/beust/jcommander/internal/Console;

    move-result-object p0

    invoke-interface {p0, p2}, Lcom/beust/jcommander/internal/Console;->readPassword(Z)[C

    move-result-object p0

    return-object p0
.end method

.method private s(I)Ljava/lang/String;
    .locals 2

    .line 1467
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    .line 1469
    const-string v1, " "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1472
    :cond_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private subArray([Ljava/lang/String;I)[Ljava/lang/String;
    .locals 2

    .line 948
    array-length p0, p1

    sub-int/2addr p0, p2

    .line 949
    new-array v0, p0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 950
    invoke-static {p1, p2, v0, v1, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method private static trim(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 587
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 588
    const-string v0, "\""

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 589
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private static tryInstantiateConverter(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 1344
    const-class v0, Lcom/beust/jcommander/converters/NoConverter;

    const/4 v1, 0x0

    if-eq p1, v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 1348
    :cond_0
    :try_start_0
    invoke-static {p0, p1}, Lcom/beust/jcommander/JCommander;->instantiateConverter(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_1
    :goto_0
    return-object v1
.end method

.method private validateOptions()V
    .locals 5

    .line 384
    iget-boolean v0, p0, Lcom/beust/jcommander/JCommander;->helpWasSpecified:Z

    if-eqz v0, :cond_0

    return-void

    .line 388
    :cond_0
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->requiredFields:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 389
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 390
    iget-object v1, p0, Lcom/beust/jcommander/JCommander;->requiredFields:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/beust/jcommander/ParameterDescription;

    .line 391
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "["

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/beust/jcommander/ParameterDescription;->getParameter()Lcom/beust/jcommander/WrappedParameter;

    move-result-object v2

    invoke-virtual {v2}, Lcom/beust/jcommander/WrappedParameter;->names()[Ljava/lang/String;

    move-result-object v2

    const-string v4, " | "

    invoke-static {v4, v2}, Lcom/beust/jcommander/Strings;->join(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 393
    :cond_1
    const-string v1, ", "

    invoke-static {v1, v0}, Lcom/beust/jcommander/Strings;->join(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    .line 394
    new-instance v1, Lcom/beust/jcommander/ParameterException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "The following "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->requiredFields:Ljava/util/Map;

    .line 395
    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    const-string v3, "option is required: "

    const-string v4, "options are required: "

    invoke-static {p0, v3, v4}, Lcom/beust/jcommander/JCommander;->pluralize(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 399
    :cond_2
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    if-eqz v0, :cond_6

    invoke-static {v0}, Lcom/beust/jcommander/JCommander$MainParameter;->access$500(Lcom/beust/jcommander/JCommander$MainParameter;)Lcom/beust/jcommander/ParameterDescription;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 400
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    invoke-static {v0}, Lcom/beust/jcommander/JCommander$MainParameter;->access$500(Lcom/beust/jcommander/JCommander$MainParameter;)Lcom/beust/jcommander/ParameterDescription;

    move-result-object v0

    .line 402
    invoke-virtual {v0}, Lcom/beust/jcommander/ParameterDescription;->getParameter()Lcom/beust/jcommander/WrappedParameter;

    move-result-object v1

    invoke-virtual {v1}, Lcom/beust/jcommander/WrappedParameter;->required()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 403
    invoke-virtual {v0}, Lcom/beust/jcommander/ParameterDescription;->isAssigned()Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_1

    .line 404
    :cond_3
    new-instance p0, Lcom/beust/jcommander/ParameterException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Main parameters are required (\""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 405
    invoke-virtual {v0}, Lcom/beust/jcommander/ParameterDescription;->getDescription()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 409
    :cond_4
    :goto_1
    invoke-virtual {v0}, Lcom/beust/jcommander/ParameterDescription;->getParameter()Lcom/beust/jcommander/WrappedParameter;

    move-result-object v1

    invoke-virtual {v1}, Lcom/beust/jcommander/WrappedParameter;->arity()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_6

    .line 411
    invoke-virtual {v0}, Lcom/beust/jcommander/ParameterDescription;->getParameterized()Lcom/beust/jcommander/Parameterized;

    move-result-object v0

    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    iget-object p0, p0, Lcom/beust/jcommander/JCommander$MainParameter;->object:Ljava/lang/Object;

    invoke-virtual {v0, p0}, Lcom/beust/jcommander/Parameterized;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 412
    const-class v0, Ljava/util/List;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 413
    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-ne p0, v1, :cond_5

    goto :goto_2

    .line 415
    :cond_5
    new-instance v0, Lcom/beust/jcommander/ParameterException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "There should be exactly "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " main parameters but "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " were found"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    :goto_2
    return-void
.end method


# virtual methods
.method public addCommand(Ljava/lang/Object;)V
    .locals 4

    .line 1384
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/beust/jcommander/Parameters;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lcom/beust/jcommander/Parameters;

    if-eqz v0, :cond_1

    .line 1385
    invoke-interface {v0}, Lcom/beust/jcommander/Parameters;->commandNames()[Ljava/lang/String;

    move-result-object v1

    array-length v1, v1

    if-lez v1, :cond_1

    .line 1386
    invoke-interface {v0}, Lcom/beust/jcommander/Parameters;->commandNames()[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 1387
    invoke-virtual {p0, v3, p1}, Lcom/beust/jcommander/JCommander;->addCommand(Ljava/lang/String;Ljava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void

    .line 1390
    :cond_1
    new-instance p0, Lcom/beust/jcommander/ParameterException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Trying to add command "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " without specifying its names in @Parameters"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public addCommand(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x0

    .line 1380
    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {p0, p1, p2, v0}, Lcom/beust/jcommander/JCommander;->addCommand(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/String;)V

    return-void
.end method

.method public varargs addCommand(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/String;)V
    .locals 5

    .line 1399
    new-instance v0, Lcom/beust/jcommander/JCommander;

    iget-object v1, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-direct {v0, v1}, Lcom/beust/jcommander/JCommander;-><init>(Lcom/beust/jcommander/JCommander$Options;)V

    .line 1400
    invoke-virtual {v0, p2}, Lcom/beust/jcommander/JCommander;->addObject(Ljava/lang/Object;)V

    .line 1401
    invoke-virtual {v0}, Lcom/beust/jcommander/JCommander;->createDescriptions()V

    .line 1402
    invoke-virtual {v0, p1, p3}, Lcom/beust/jcommander/JCommander;->setProgramName(Ljava/lang/String;[Ljava/lang/String;)V

    .line 1403
    iget-object p2, v0, Lcom/beust/jcommander/JCommander;->programName:Lcom/beust/jcommander/JCommander$ProgramName;

    .line 1404
    iget-object v1, p0, Lcom/beust/jcommander/JCommander;->commands:Ljava/util/Map;

    invoke-interface {v1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1413
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->aliasMap:Ljava/util/Map;

    new-instance v1, Lcom/beust/jcommander/StringKey;

    invoke-direct {v1, p1}, Lcom/beust/jcommander/StringKey;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1414
    array-length v0, p3

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    aget-object v2, p3, v1

    .line 1415
    new-instance v3, Lcom/beust/jcommander/StringKey;

    invoke-direct {v3, v2}, Lcom/beust/jcommander/StringKey;-><init>(Ljava/lang/String;)V

    .line 1417
    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 1418
    iget-object v2, p0, Lcom/beust/jcommander/JCommander;->aliasMap:Ljava/util/Map;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/beust/jcommander/JCommander$ProgramName;

    if-eqz v2, :cond_1

    .line 1419
    invoke-virtual {v2, p2}, Lcom/beust/jcommander/JCommander$ProgramName;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    .line 1420
    :cond_0
    new-instance p0, Lcom/beust/jcommander/ParameterException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Cannot set alias "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " for "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " command because it has already been defined for "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 1423
    invoke-static {v2}, Lcom/beust/jcommander/JCommander$ProgramName;->access$1100(Lcom/beust/jcommander/JCommander$ProgramName;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " command"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1425
    :cond_1
    :goto_1
    iget-object v2, p0, Lcom/beust/jcommander/JCommander;->aliasMap:Ljava/util/Map;

    invoke-interface {v2, v3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public addConverterFactory(Lcom/beust/jcommander/IStringConverterFactory;)V
    .locals 1

    .line 1262
    new-instance v0, Lcom/beust/jcommander/JCommander$1;

    invoke-direct {v0, p0, p1}, Lcom/beust/jcommander/JCommander$1;-><init>(Lcom/beust/jcommander/JCommander;Lcom/beust/jcommander/IStringConverterFactory;)V

    invoke-virtual {p0, v0}, Lcom/beust/jcommander/JCommander;->addConverterInstanceFactory(Lcom/beust/jcommander/IStringConverterInstanceFactory;)V

    return-void
.end method

.method public addConverterInstanceFactory(Lcom/beust/jcommander/IStringConverterInstanceFactory;)V
    .locals 1

    .line 1284
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {p0}, Lcom/beust/jcommander/JCommander$Options;->access$000(Lcom/beust/jcommander/JCommander$Options;)Ljava/util/List;

    move-result-object p0

    const/4 v0, 0x0

    invoke-interface {p0, v0, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    return-void
.end method

.method public final addObject(Ljava/lang/Object;)V
    .locals 4

    .line 312
    instance-of v0, p1, Ljava/lang/Iterable;

    if-eqz v0, :cond_0

    .line 314
    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 315
    iget-object v1, p0, Lcom/beust/jcommander/JCommander;->objects:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 317
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 319
    check-cast p1, [Ljava/lang/Object;

    array-length v0, p1

    const/4 v1, 0x0

    :goto_1
    if-ge v1, v0, :cond_2

    aget-object v2, p1, v1

    .line 320
    iget-object v3, p0, Lcom/beust/jcommander/JCommander;->objects:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 324
    :cond_1
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->objects:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    return-void
.end method

.method public convertValue(Lcom/beust/jcommander/Parameterized;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .locals 4

    .line 1302
    invoke-virtual {p1}, Lcom/beust/jcommander/Parameterized;->getParameter()Lcom/beust/jcommander/Parameter;

    move-result-object v0

    if-nez v0, :cond_0

    return-object p4

    :cond_0
    if-nez p3, :cond_2

    .line 1308
    invoke-interface {v0}, Lcom/beust/jcommander/Parameter;->names()[Ljava/lang/String;

    move-result-object p3

    array-length p3, p3

    if-lez p3, :cond_1

    invoke-interface {v0}, Lcom/beust/jcommander/Parameter;->names()[Ljava/lang/String;

    move-result-object p3

    const/4 v1, 0x0

    aget-object p3, p3, v1

    goto :goto_0

    :cond_1
    const-string p3, "[Main class]"

    .line 1312
    :cond_2
    :goto_0
    const-class v1, Ljava/util/List;

    invoke-virtual {p2, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    .line 1314
    invoke-interface {v0}, Lcom/beust/jcommander/Parameter;->listConverter()Ljava/lang/Class;

    move-result-object v1

    invoke-static {p3, v1}, Lcom/beust/jcommander/JCommander;->tryInstantiateConverter(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/beust/jcommander/IStringConverter;

    goto :goto_1

    :cond_3
    move-object v1, v2

    .line 1316
    :goto_1
    const-class v3, Ljava/util/List;

    invoke-virtual {p2, v3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v3

    if-eqz v3, :cond_4

    if-nez v1, :cond_4

    .line 1318
    invoke-interface {v0}, Lcom/beust/jcommander/Parameter;->splitter()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/beust/jcommander/JCommander;->tryInstantiateConverter(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/beust/jcommander/converters/IParameterSplitter;

    .line 1319
    new-instance v2, Lcom/beust/jcommander/converters/DefaultListConverter;

    new-instance v3, Lcom/beust/jcommander/JCommander$2;

    invoke-direct {v3, p0, p1}, Lcom/beust/jcommander/JCommander$2;-><init>(Lcom/beust/jcommander/JCommander;Lcom/beust/jcommander/Parameterized;)V

    invoke-direct {v2, v1, v3}, Lcom/beust/jcommander/converters/DefaultListConverter;-><init>(Lcom/beust/jcommander/converters/IParameterSplitter;Lcom/beust/jcommander/IStringConverter;)V

    move-object v1, v2

    :cond_4
    if-nez v1, :cond_5

    .line 1329
    invoke-interface {v0}, Lcom/beust/jcommander/Parameter;->converter()Ljava/lang/Class;

    move-result-object p1

    invoke-static {p3, p1}, Lcom/beust/jcommander/JCommander;->tryInstantiateConverter(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Lcom/beust/jcommander/IStringConverter;

    :cond_5
    if-nez v1, :cond_6

    .line 1332
    invoke-direct {p0, v0, p2, p3}, Lcom/beust/jcommander/JCommander;->findConverterInstance(Lcom/beust/jcommander/Parameter;Ljava/lang/Class;Ljava/lang/String;)Lcom/beust/jcommander/IStringConverter;

    move-result-object v1

    :cond_6
    if-nez v1, :cond_7

    .line 1334
    invoke-virtual {p2}, Ljava/lang/Class;->isEnum()Z

    move-result p0

    if-eqz p0, :cond_7

    .line 1335
    new-instance v1, Lcom/beust/jcommander/converters/EnumConverter;

    invoke-direct {v1, p3, p2}, Lcom/beust/jcommander/converters/EnumConverter;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    :cond_7
    if-nez v1, :cond_8

    .line 1338
    new-instance v1, Lcom/beust/jcommander/converters/StringConverter;

    invoke-direct {v1}, Lcom/beust/jcommander/converters/StringConverter;-><init>()V

    .line 1340
    :cond_8
    invoke-interface {v1, p4}, Lcom/beust/jcommander/IStringConverter;->convert(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public createDescriptions()V
    .locals 2

    .line 598
    invoke-static {}, Lcom/beust/jcommander/internal/Maps;->newHashMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/beust/jcommander/JCommander;->descriptions:Ljava/util/Map;

    .line 600
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->objects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 601
    invoke-direct {p0, v1}, Lcom/beust/jcommander/JCommander;->addDescription(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public findCommandByAlias(Ljava/lang/String;)Lcom/beust/jcommander/JCommander;
    .locals 0

    .line 1502
    invoke-direct {p0, p1}, Lcom/beust/jcommander/JCommander;->findProgramName(Ljava/lang/String;)Lcom/beust/jcommander/JCommander$ProgramName;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1506
    :cond_0
    invoke-direct {p0, p1}, Lcom/beust/jcommander/JCommander;->findCommand(Lcom/beust/jcommander/JCommander$ProgramName;)Lcom/beust/jcommander/JCommander;

    move-result-object p0

    if-eqz p0, :cond_1

    return-object p0

    .line 1508
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "There appears to be inconsistency in the internal command database.  This is likely a bug. Please report."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getBundle()Ljava/util/ResourceBundle;
    .locals 0

    .line 1225
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {p0}, Lcom/beust/jcommander/JCommander$Options;->access$300(Lcom/beust/jcommander/JCommander$Options;)Ljava/util/ResourceBundle;

    move-result-object p0

    return-object p0
.end method

.method public getColumnSize()I
    .locals 0

    .line 1221
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {p0}, Lcom/beust/jcommander/JCommander$Options;->access$1700(Lcom/beust/jcommander/JCommander$Options;)I

    move-result p0

    return p0
.end method

.method public getCommands()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/beust/jcommander/JCommander;",
            ">;"
        }
    .end annotation

    .line 1431
    invoke-static {}, Lcom/beust/jcommander/internal/Maps;->newLinkedHashMap()Ljava/util/Map;

    move-result-object v0

    .line 1433
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->commands:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1434
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/beust/jcommander/JCommander$ProgramName;

    invoke-static {v2}, Lcom/beust/jcommander/JCommander$ProgramName;->access$1100(Lcom/beust/jcommander/JCommander$ProgramName;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/beust/jcommander/JCommander;

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public declared-synchronized getConsole()Lcom/beust/jcommander/internal/Console;
    .locals 4

    monitor-enter p0

    .line 290
    :try_start_0
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->console:Lcom/beust/jcommander/internal/Console;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v0, :cond_0

    .line 292
    :try_start_1
    const-class v0, Ljava/lang/System;

    const-string v1, "console"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 293
    new-array v1, v2, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 294
    new-instance v1, Lcom/beust/jcommander/internal/JDK6Console;

    invoke-direct {v1, v0}, Lcom/beust/jcommander/internal/JDK6Console;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/beust/jcommander/JCommander;->console:Lcom/beust/jcommander/internal/Console;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 296
    :catchall_0
    :try_start_2
    new-instance v0, Lcom/beust/jcommander/internal/DefaultConsole;

    invoke-direct {v0}, Lcom/beust/jcommander/internal/DefaultConsole;-><init>()V

    iput-object v0, p0, Lcom/beust/jcommander/JCommander;->console:Lcom/beust/jcommander/internal/Console;

    .line 299
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->console:Lcom/beust/jcommander/internal/Console;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit p0

    return-object v0

    :catchall_1
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method

.method public getDescriptions()Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Lcom/beust/jcommander/FuzzyMap$IKey;",
            "Lcom/beust/jcommander/ParameterDescription;",
            ">;"
        }
    .end annotation

    .line 1060
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->descriptions:Ljava/util/Map;

    return-object p0
.end method

.method public getFields()Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Lcom/beust/jcommander/Parameterized;",
            "Lcom/beust/jcommander/ParameterDescription;",
            ">;"
        }
    .end annotation

    .line 1205
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->fields:Ljava/util/Map;

    return-object p0
.end method

.method public getMainParameter()Lcom/beust/jcommander/JCommander$MainParameter;
    .locals 0

    .line 1064
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    return-object p0
.end method

.method public getMainParameterDescription()Ljava/lang/String;
    .locals 1

    .line 989
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->descriptions:Ljava/util/Map;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/beust/jcommander/JCommander;->createDescriptions()V

    .line 990
    :cond_0
    iget-object v0, p0, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    invoke-static {v0}, Lcom/beust/jcommander/JCommander$MainParameter;->access$1000(Lcom/beust/jcommander/JCommander$MainParameter;)Lcom/beust/jcommander/Parameter;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    invoke-static {p0}, Lcom/beust/jcommander/JCommander$MainParameter;->access$1000(Lcom/beust/jcommander/JCommander$MainParameter;)Lcom/beust/jcommander/Parameter;

    move-result-object p0

    invoke-interface {p0}, Lcom/beust/jcommander/Parameter;->description()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public getMainParameterValue()Lcom/beust/jcommander/ParameterDescription;
    .locals 0

    .line 1241
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->mainParameter:Lcom/beust/jcommander/JCommander$MainParameter;

    invoke-static {p0}, Lcom/beust/jcommander/JCommander$MainParameter;->access$500(Lcom/beust/jcommander/JCommander$MainParameter;)Lcom/beust/jcommander/ParameterDescription;

    move-result-object p0

    return-object p0
.end method

.method public getObjects()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1480
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->objects:Ljava/util/List;

    return-object p0
.end method

.method public getOptions()Lcom/beust/jcommander/JCommander$Options;
    .locals 0

    .line 1056
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    return-object p0
.end method

.method public getParameterDescriptionComparator()Ljava/util/Comparator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Comparator<",
            "-",
            "Lcom/beust/jcommander/ParameterDescription;",
            ">;"
        }
    .end annotation

    .line 1209
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {p0}, Lcom/beust/jcommander/JCommander$Options;->access$1600(Lcom/beust/jcommander/JCommander$Options;)Ljava/util/Comparator;

    move-result-object p0

    return-object p0
.end method

.method public getParameters()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/beust/jcommander/ParameterDescription;",
            ">;"
        }
    .end annotation

    .line 1234
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->fields:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getParsedAlias()Ljava/lang/String;
    .locals 0

    .line 1460
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->parsedAlias:Ljava/lang/String;

    return-object p0
.end method

.method public getParsedCommand()Ljava/lang/String;
    .locals 0

    .line 1449
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->parsedCommand:Ljava/lang/String;

    return-object p0
.end method

.method public getProgramDisplayName()Ljava/lang/String;
    .locals 0

    .line 1012
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->programName:Lcom/beust/jcommander/JCommander$ProgramName;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/beust/jcommander/JCommander$ProgramName;->getDisplayName()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public getProgramName()Ljava/lang/String;
    .locals 0

    .line 1005
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->programName:Lcom/beust/jcommander/JCommander$ProgramName;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/beust/jcommander/JCommander$ProgramName;->getName()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public getRawCommands()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Lcom/beust/jcommander/JCommander$ProgramName;",
            "Lcom/beust/jcommander/JCommander;",
            ">;"
        }
    .end annotation

    .line 1440
    invoke-static {}, Lcom/beust/jcommander/internal/Maps;->newLinkedHashMap()Ljava/util/Map;

    move-result-object v0

    .line 1442
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->commands:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1443
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/beust/jcommander/JCommander$ProgramName;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/beust/jcommander/JCommander;

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public getUnknownOptions()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1602
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->unknownArgs:Ljava/util/List;

    return-object p0
.end method

.method public getUsageFormatter()Lcom/beust/jcommander/IUsageFormatter;
    .locals 0

    .line 1052
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->usageFormatter:Lcom/beust/jcommander/IUsageFormatter;

    return-object p0
.end method

.method public isParameterOverwritingAllowed()Z
    .locals 0

    .line 1610
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {p0}, Lcom/beust/jcommander/JCommander$Options;->access$2000(Lcom/beust/jcommander/JCommander$Options;)Z

    move-result p0

    return p0
.end method

.method public varargs parse([Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    .line 342
    :try_start_0
    invoke-direct {p0, v0, p1}, Lcom/beust/jcommander/JCommander;->parse(Z[Ljava/lang/String;)V
    :try_end_0
    .catch Lcom/beust/jcommander/ParameterException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 344
    invoke-virtual {p1, p0}, Lcom/beust/jcommander/ParameterException;->setJCommander(Lcom/beust/jcommander/JCommander;)V

    .line 345
    throw p1
.end method

.method public varargs parseWithoutValidation([Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 353
    invoke-direct {p0, v0, p1}, Lcom/beust/jcommander/JCommander;->parse(Z[Ljava/lang/String;)V

    return-void
.end method

.method public setAcceptUnknownOptions(Z)V
    .locals 0

    .line 1598
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {p0, p1}, Lcom/beust/jcommander/JCommander$Options;->access$802(Lcom/beust/jcommander/JCommander$Options;Z)Z

    return-void
.end method

.method public setAllowAbbreviatedOptions(Z)V
    .locals 0

    .line 1594
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {p0, p1}, Lcom/beust/jcommander/JCommander$Options;->access$702(Lcom/beust/jcommander/JCommander$Options;Z)Z

    return-void
.end method

.method public setAllowParameterOverwriting(Z)V
    .locals 0

    .line 1606
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {p0, p1}, Lcom/beust/jcommander/JCommander$Options;->access$2002(Lcom/beust/jcommander/JCommander$Options;Z)Z

    return-void
.end method

.method public setAtFileCharset(Ljava/nio/charset/Charset;)V
    .locals 0

    .line 1618
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {p0, p1}, Lcom/beust/jcommander/JCommander$Options;->access$902(Lcom/beust/jcommander/JCommander$Options;Ljava/nio/charset/Charset;)Ljava/nio/charset/Charset;

    return-void
.end method

.method public setCaseSensitiveOptions(Z)V
    .locals 0

    .line 1590
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {p0, p1}, Lcom/beust/jcommander/JCommander$Options;->access$602(Lcom/beust/jcommander/JCommander$Options;Z)Z

    return-void
.end method

.method public setColumnSize(I)V
    .locals 0

    .line 1217
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {p0, p1}, Lcom/beust/jcommander/JCommander$Options;->access$1702(Lcom/beust/jcommander/JCommander$Options;I)I

    return-void
.end method

.method public setConsole(Lcom/beust/jcommander/internal/Console;)V
    .locals 0

    .line 284
    iput-object p1, p0, Lcom/beust/jcommander/JCommander;->console:Lcom/beust/jcommander/internal/Console;

    return-void
.end method

.method public setDefaultProvider(Lcom/beust/jcommander/IDefaultProvider;)V
    .locals 0

    .line 1254
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {p0, p1}, Lcom/beust/jcommander/JCommander$Options;->access$402(Lcom/beust/jcommander/JCommander$Options;Lcom/beust/jcommander/IDefaultProvider;)Lcom/beust/jcommander/IDefaultProvider;

    return-void
.end method

.method public final setDescriptionsBundle(Ljava/util/ResourceBundle;)V
    .locals 0

    .line 334
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {p0, p1}, Lcom/beust/jcommander/JCommander$Options;->access$302(Lcom/beust/jcommander/JCommander$Options;Ljava/util/ResourceBundle;)Ljava/util/ResourceBundle;

    return-void
.end method

.method public setExpandAtSign(Z)V
    .locals 0

    .line 281
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {p0, p1}, Lcom/beust/jcommander/JCommander$Options;->access$202(Lcom/beust/jcommander/JCommander$Options;Z)Z

    return-void
.end method

.method public setParameterDescriptionComparator(Ljava/util/Comparator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-",
            "Lcom/beust/jcommander/ParameterDescription;",
            ">;)V"
        }
    .end annotation

    .line 1213
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {p0, p1}, Lcom/beust/jcommander/JCommander$Options;->access$1602(Lcom/beust/jcommander/JCommander$Options;Ljava/util/Comparator;)Ljava/util/Comparator;

    return-void
.end method

.method public setParameterizedParser(Lcom/beust/jcommander/IParameterizedParser;)V
    .locals 0

    .line 271
    iput-object p1, p0, Lcom/beust/jcommander/JCommander;->parameterizedParser:Lcom/beust/jcommander/IParameterizedParser;

    return-void
.end method

.method public setProgramName(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 998
    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {p0, p1, v0}, Lcom/beust/jcommander/JCommander;->setProgramName(Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public varargs setProgramName(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 1

    .line 1022
    new-instance v0, Lcom/beust/jcommander/JCommander$ProgramName;

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-direct {v0, p1, p2}, Lcom/beust/jcommander/JCommander$ProgramName;-><init>(Ljava/lang/String;Ljava/util/List;)V

    iput-object v0, p0, Lcom/beust/jcommander/JCommander;->programName:Lcom/beust/jcommander/JCommander$ProgramName;

    return-void
.end method

.method public setUsageFormatter(Lcom/beust/jcommander/IUsageFormatter;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 1043
    iput-object p1, p0, Lcom/beust/jcommander/JCommander;->usageFormatter:Lcom/beust/jcommander/IUsageFormatter;

    return-void

    .line 1042
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Argument UsageFormatter must not be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setVerbose(I)V
    .locals 0

    .line 1586
    iget-object p0, p0, Lcom/beust/jcommander/JCommander;->options:Lcom/beust/jcommander/JCommander$Options;

    invoke-static {p0, p1}, Lcom/beust/jcommander/JCommander$Options;->access$1802(Lcom/beust/jcommander/JCommander$Options;I)I

    return-void
.end method

.method public usage()V
    .locals 2

    .line 1029
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1030
    iget-object v1, p0, Lcom/beust/jcommander/JCommander;->usageFormatter:Lcom/beust/jcommander/IUsageFormatter;

    invoke-interface {v1, v0}, Lcom/beust/jcommander/IUsageFormatter;->usage(Ljava/lang/StringBuilder;)V

    .line 1031
    invoke-virtual {p0}, Lcom/beust/jcommander/JCommander;->getConsole()Lcom/beust/jcommander/internal/Console;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/beust/jcommander/internal/Console;->println(Ljava/lang/String;)V

    return-void
.end method
