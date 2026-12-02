.class public Lcom/beust/jcommander/ParameterDescription;
.super Ljava/lang/Object;
.source "ParameterDescription.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/beust/jcommander/ParameterDescription$SubParameterIndex;
    }
.end annotation


# instance fields
.field private assigned:Z

.field private bundle:Ljava/util/ResourceBundle;

.field private defaultObject:Ljava/lang/Object;

.field private description:Ljava/lang/String;

.field private dynamicParameterAnnotation:Lcom/beust/jcommander/DynamicParameter;

.field private jCommander:Lcom/beust/jcommander/JCommander;

.field private longestName:Ljava/lang/String;

.field private object:Ljava/lang/Object;

.field private parameterAnnotation:Lcom/beust/jcommander/Parameter;

.field private parameterized:Lcom/beust/jcommander/Parameterized;

.field private wrappedParameter:Lcom/beust/jcommander/WrappedParameter;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Lcom/beust/jcommander/DynamicParameter;Lcom/beust/jcommander/Parameterized;Ljava/util/ResourceBundle;Lcom/beust/jcommander/JCommander;)V
    .locals 2

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 39
    iput-boolean v0, p0, Lcom/beust/jcommander/ParameterDescription;->assigned:Z

    .line 45
    const-string v0, ""

    iput-object v0, p0, Lcom/beust/jcommander/ParameterDescription;->longestName:Ljava/lang/String;

    .line 50
    const-class v0, Ljava/util/Map;

    invoke-virtual {p3}, Lcom/beust/jcommander/Parameterized;->getType()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 56
    iput-object p2, p0, Lcom/beust/jcommander/ParameterDescription;->dynamicParameterAnnotation:Lcom/beust/jcommander/DynamicParameter;

    .line 57
    new-instance p2, Lcom/beust/jcommander/WrappedParameter;

    iget-object v0, p0, Lcom/beust/jcommander/ParameterDescription;->dynamicParameterAnnotation:Lcom/beust/jcommander/DynamicParameter;

    invoke-direct {p2, v0}, Lcom/beust/jcommander/WrappedParameter;-><init>(Lcom/beust/jcommander/DynamicParameter;)V

    iput-object p2, p0, Lcom/beust/jcommander/ParameterDescription;->wrappedParameter:Lcom/beust/jcommander/WrappedParameter;

    .line 58
    invoke-direct {p0, p1, p3, p4, p5}, Lcom/beust/jcommander/ParameterDescription;->init(Ljava/lang/Object;Lcom/beust/jcommander/Parameterized;Ljava/util/ResourceBundle;Lcom/beust/jcommander/JCommander;)V

    return-void

    .line 51
    :cond_0
    new-instance p0, Lcom/beust/jcommander/ParameterException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "@DynamicParameter "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/beust/jcommander/Parameterized;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " should be of type Map but is "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 53
    invoke-virtual {p3}, Lcom/beust/jcommander/Parameterized;->getType()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public constructor <init>(Ljava/lang/Object;Lcom/beust/jcommander/Parameter;Lcom/beust/jcommander/Parameterized;Ljava/util/ResourceBundle;Lcom/beust/jcommander/JCommander;)V
    .locals 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 39
    iput-boolean v0, p0, Lcom/beust/jcommander/ParameterDescription;->assigned:Z

    .line 45
    const-string v0, ""

    iput-object v0, p0, Lcom/beust/jcommander/ParameterDescription;->longestName:Ljava/lang/String;

    .line 63
    iput-object p2, p0, Lcom/beust/jcommander/ParameterDescription;->parameterAnnotation:Lcom/beust/jcommander/Parameter;

    .line 64
    new-instance p2, Lcom/beust/jcommander/WrappedParameter;

    iget-object v0, p0, Lcom/beust/jcommander/ParameterDescription;->parameterAnnotation:Lcom/beust/jcommander/Parameter;

    invoke-direct {p2, v0}, Lcom/beust/jcommander/WrappedParameter;-><init>(Lcom/beust/jcommander/Parameter;)V

    iput-object p2, p0, Lcom/beust/jcommander/ParameterDescription;->wrappedParameter:Lcom/beust/jcommander/WrappedParameter;

    .line 65
    invoke-direct {p0, p1, p3, p4, p5}, Lcom/beust/jcommander/ParameterDescription;->init(Ljava/lang/Object;Lcom/beust/jcommander/Parameterized;Ljava/util/ResourceBundle;Lcom/beust/jcommander/JCommander;)V

    return-void
.end method

.method private fieldIsSetForTheFirstTime(Z)Z
    .locals 0

    if-nez p1, :cond_0

    .line 414
    iget-boolean p0, p0, Lcom/beust/jcommander/ParameterDescription;->assigned:Z

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private findResourceBundle(Ljava/lang/Object;)Ljava/util/ResourceBundle;
    .locals 2

    .line 76
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/beust/jcommander/Parameters;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lcom/beust/jcommander/Parameters;

    if-eqz v0, :cond_0

    .line 77
    invoke-interface {v0}, Lcom/beust/jcommander/Parameters;->resourceBundle()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/beust/jcommander/ParameterDescription;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 78
    invoke-interface {v0}, Lcom/beust/jcommander/Parameters;->resourceBundle()Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/util/ResourceBundle;->getBundle(Ljava/lang/String;Ljava/util/Locale;)Ljava/util/ResourceBundle;

    move-result-object p0

    goto :goto_0

    .line 80
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Lcom/beust/jcommander/ResourceBundle;

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object p1

    check-cast p1, Lcom/beust/jcommander/ResourceBundle;

    if-eqz p1, :cond_1

    .line 82
    invoke-interface {p1}, Lcom/beust/jcommander/ResourceBundle;->value()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/beust/jcommander/ParameterDescription;->isEmpty(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 83
    invoke-interface {p1}, Lcom/beust/jcommander/ResourceBundle;->value()Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/util/ResourceBundle;->getBundle(Ljava/lang/String;Ljava/util/Locale;)Ljava/util/ResourceBundle;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private findSubParameters(Ljava/lang/Class;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/util/List<",
            "Lcom/beust/jcommander/ParameterDescription$SubParameterIndex;",
            ">;"
        }
    .end annotation

    .line 329
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 330
    invoke-virtual {p1}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p1, v2

    .line 331
    const-class v4, Lcom/beust/jcommander/SubParameter;

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 333
    check-cast v4, Lcom/beust/jcommander/SubParameter;

    .line 334
    new-instance v5, Lcom/beust/jcommander/ParameterDescription$SubParameterIndex;

    invoke-interface {v4}, Lcom/beust/jcommander/SubParameter;->order()I

    move-result v4

    invoke-direct {v5, p0, v4, v3}, Lcom/beust/jcommander/ParameterDescription$SubParameterIndex;-><init>(Lcom/beust/jcommander/ParameterDescription;ILjava/lang/reflect/Field;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private handleSubParameters(Ljava/lang/String;ILjava/lang/Class;Ljava/util/List;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/util/List<",
            "Lcom/beust/jcommander/ParameterDescription$SubParameterIndex;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 290
    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :cond_0
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/beust/jcommander/ParameterDescription$SubParameterIndex;

    .line 291
    iget v1, v0, Lcom/beust/jcommander/ParameterDescription$SubParameterIndex;->order:I

    if-ne v1, p2, :cond_0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_3

    .line 297
    iget-object p2, p0, Lcom/beust/jcommander/ParameterDescription;->parameterized:Lcom/beust/jcommander/Parameterized;

    iget-object p4, p0, Lcom/beust/jcommander/ParameterDescription;->object:Ljava/lang/Object;

    invoke-virtual {p2, p4}, Lcom/beust/jcommander/Parameterized;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-nez p2, :cond_2

    .line 300
    :try_start_0
    invoke-virtual {p3}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p2

    .line 301
    iget-object p4, p0, Lcom/beust/jcommander/ParameterDescription;->parameterized:Lcom/beust/jcommander/Parameterized;

    iget-object v1, p0, Lcom/beust/jcommander/ParameterDescription;->object:Ljava/lang/Object;

    invoke-virtual {p4, v1, p2}, Lcom/beust/jcommander/Parameterized;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 303
    :cond_2
    iget-object p4, p0, Lcom/beust/jcommander/ParameterDescription;->wrappedParameter:Lcom/beust/jcommander/WrappedParameter;

    iget-object p0, p0, Lcom/beust/jcommander/ParameterDescription;->parameterized:Lcom/beust/jcommander/Parameterized;

    iget-object v0, v0, Lcom/beust/jcommander/ParameterDescription$SubParameterIndex;->field:Ljava/lang/reflect/Field;

    invoke-virtual {p4, p0, p2, p1, v0}, Lcom/beust/jcommander/WrappedParameter;->addValue(Lcom/beust/jcommander/Parameterized;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Field;)V
    :try_end_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p2

    :catch_0
    move-exception p0

    .line 306
    new-instance p1, Lcom/beust/jcommander/ParameterException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p4, "Couldn\'t instantiate "

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, p0}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 309
    :cond_3
    new-instance p0, Lcom/beust/jcommander/ParameterException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p4, "Couldn\'t find where to assign parameter "

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " in "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private init(Ljava/lang/Object;Lcom/beust/jcommander/Parameterized;Ljava/util/ResourceBundle;Lcom/beust/jcommander/JCommander;)V
    .locals 1

    .line 121
    iput-object p1, p0, Lcom/beust/jcommander/ParameterDescription;->object:Ljava/lang/Object;

    .line 122
    iput-object p2, p0, Lcom/beust/jcommander/ParameterDescription;->parameterized:Lcom/beust/jcommander/Parameterized;

    .line 123
    iput-object p3, p0, Lcom/beust/jcommander/ParameterDescription;->bundle:Ljava/util/ResourceBundle;

    if-nez p3, :cond_0

    .line 125
    invoke-direct {p0, p1}, Lcom/beust/jcommander/ParameterDescription;->findResourceBundle(Ljava/lang/Object;)Ljava/util/ResourceBundle;

    move-result-object p3

    iput-object p3, p0, Lcom/beust/jcommander/ParameterDescription;->bundle:Ljava/util/ResourceBundle;

    .line 127
    :cond_0
    iput-object p4, p0, Lcom/beust/jcommander/ParameterDescription;->jCommander:Lcom/beust/jcommander/JCommander;

    .line 129
    iget-object p3, p0, Lcom/beust/jcommander/ParameterDescription;->parameterAnnotation:Lcom/beust/jcommander/Parameter;

    if-eqz p3, :cond_2

    .line 131
    const-class p3, Ljava/lang/Enum;

    invoke-virtual {p2}, Lcom/beust/jcommander/Parameterized;->getType()Ljava/lang/Class;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p3

    if-eqz p3, :cond_1

    iget-object p3, p0, Lcom/beust/jcommander/ParameterDescription;->parameterAnnotation:Lcom/beust/jcommander/Parameter;

    .line 132
    invoke-interface {p3}, Lcom/beust/jcommander/Parameter;->description()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_1

    .line 133
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Options: "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/beust/jcommander/Parameterized;->getType()Ljava/lang/Class;

    move-result-object p4

    invoke-static {p4}, Ljava/util/EnumSet;->allOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    goto :goto_0

    .line 135
    :cond_1
    iget-object p3, p0, Lcom/beust/jcommander/ParameterDescription;->parameterAnnotation:Lcom/beust/jcommander/Parameter;

    invoke-interface {p3}, Lcom/beust/jcommander/Parameter;->description()Ljava/lang/String;

    move-result-object p3

    .line 137
    :goto_0
    iget-object p4, p0, Lcom/beust/jcommander/ParameterDescription;->parameterAnnotation:Lcom/beust/jcommander/Parameter;

    invoke-interface {p4}, Lcom/beust/jcommander/Parameter;->descriptionKey()Ljava/lang/String;

    move-result-object p4

    iget-object v0, p0, Lcom/beust/jcommander/ParameterDescription;->parameterAnnotation:Lcom/beust/jcommander/Parameter;

    .line 138
    invoke-interface {v0}, Lcom/beust/jcommander/Parameter;->names()[Ljava/lang/String;

    move-result-object v0

    .line 137
    invoke-direct {p0, p3, p4, v0}, Lcom/beust/jcommander/ParameterDescription;->initDescription(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    goto :goto_1

    .line 139
    :cond_2
    iget-object p3, p0, Lcom/beust/jcommander/ParameterDescription;->dynamicParameterAnnotation:Lcom/beust/jcommander/DynamicParameter;

    if-eqz p3, :cond_4

    .line 140
    invoke-interface {p3}, Lcom/beust/jcommander/DynamicParameter;->description()Ljava/lang/String;

    move-result-object p3

    iget-object p4, p0, Lcom/beust/jcommander/ParameterDescription;->dynamicParameterAnnotation:Lcom/beust/jcommander/DynamicParameter;

    .line 141
    invoke-interface {p4}, Lcom/beust/jcommander/DynamicParameter;->descriptionKey()Ljava/lang/String;

    move-result-object p4

    iget-object v0, p0, Lcom/beust/jcommander/ParameterDescription;->dynamicParameterAnnotation:Lcom/beust/jcommander/DynamicParameter;

    .line 142
    invoke-interface {v0}, Lcom/beust/jcommander/DynamicParameter;->names()[Ljava/lang/String;

    move-result-object v0

    .line 140
    invoke-direct {p0, p3, p4, v0}, Lcom/beust/jcommander/ParameterDescription;->initDescription(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 148
    :goto_1
    :try_start_0
    invoke-virtual {p2, p1}, Lcom/beust/jcommander/Parameterized;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/beust/jcommander/ParameterDescription;->defaultObject:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 155
    :catch_0
    iget-object p1, p0, Lcom/beust/jcommander/ParameterDescription;->defaultObject:Ljava/lang/Object;

    if-eqz p1, :cond_3

    .line 156
    iget-object p1, p0, Lcom/beust/jcommander/ParameterDescription;->parameterAnnotation:Lcom/beust/jcommander/Parameter;

    if-eqz p1, :cond_3

    .line 157
    invoke-interface {p1}, Lcom/beust/jcommander/Parameter;->names()[Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/beust/jcommander/ParameterDescription;->validateDefaultValues([Ljava/lang/String;)V

    :cond_3
    return-void

    .line 144
    :cond_4
    new-instance p0, Ljava/lang/AssertionError;

    const-string p1, "Shound never happen"

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method private initDescription(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 3

    .line 95
    iput-object p1, p0, Lcom/beust/jcommander/ParameterDescription;->description:Ljava/lang/String;

    .line 96
    const-string p1, ""

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 97
    iget-object p1, p0, Lcom/beust/jcommander/ParameterDescription;->bundle:Ljava/util/ResourceBundle;

    if-eqz p1, :cond_0

    .line 98
    invoke-virtual {p1, p2}, Ljava/util/ResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/beust/jcommander/ParameterDescription;->description:Ljava/lang/String;

    .line 102
    :cond_0
    array-length p1, p3

    const/4 p2, 0x0

    :goto_0
    if-ge p2, p1, :cond_2

    aget-object v0, p3, p2

    .line 103
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    iget-object v2, p0, Lcom/beust/jcommander/ParameterDescription;->longestName:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-le v1, v2, :cond_1

    iput-object v0, p0, Lcom/beust/jcommander/ParameterDescription;->longestName:Ljava/lang/String;

    :cond_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private isEmpty(Ljava/lang/String;)Z
    .locals 0

    if-eqz p1, :cond_1

    .line 91
    const-string p0, ""

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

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

.method private isMultiOption()Z
    .locals 2

    .line 202
    iget-object v0, p0, Lcom/beust/jcommander/ParameterDescription;->parameterized:Lcom/beust/jcommander/Parameterized;

    invoke-virtual {v0}, Lcom/beust/jcommander/Parameterized;->getType()Ljava/lang/Class;

    move-result-object v0

    .line 203
    const-class v1, Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-class v1, Ljava/util/Set;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/beust/jcommander/ParameterDescription;->parameterized:Lcom/beust/jcommander/Parameterized;

    .line 204
    invoke-virtual {p0}, Lcom/beust/jcommander/Parameterized;->isDynamicParameter()Z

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

.method private newCollection(Ljava/lang/Class;)Ljava/util/Collection;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/util/Collection<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 399
    const-class p0, Ljava/util/SortedSet;

    invoke-virtual {p0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p0

    if-eqz p0, :cond_0

    new-instance p0, Ljava/util/TreeSet;

    invoke-direct {p0}, Ljava/util/TreeSet;-><init>()V

    return-object p0

    .line 400
    :cond_0
    const-class p0, Ljava/util/LinkedHashSet;

    invoke-virtual {p0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p0

    if-eqz p0, :cond_1

    new-instance p0, Ljava/util/LinkedHashSet;

    invoke-direct {p0}, Ljava/util/LinkedHashSet;-><init>()V

    return-object p0

    .line 401
    :cond_1
    const-class p0, Ljava/util/Set;

    invoke-virtual {p0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p0

    if-eqz p0, :cond_2

    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    return-object p0

    .line 402
    :cond_2
    const-class p0, Ljava/util/List;

    invoke-virtual {p0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p0

    if-eqz p0, :cond_3

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 404
    :cond_3
    new-instance p0, Lcom/beust/jcommander/ParameterException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Parameters of Collection type \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\' are not supported. Please use List or Set instead."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private p(Ljava/lang/String;)V
    .locals 2

    .line 418
    const-string v0, "jcommander.debug"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 419
    iget-object p0, p0, Lcom/beust/jcommander/ParameterDescription;->jCommander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {p0}, Lcom/beust/jcommander/JCommander;->getConsole()Lcom/beust/jcommander/internal/Console;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[ParameterDescription] "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/beust/jcommander/internal/Console;->println(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private validateDefaultValues([Ljava/lang/String;)V
    .locals 1

    .line 163
    array-length v0, p1

    if-lez v0, :cond_0

    const/4 v0, 0x0

    aget-object p1, p1, v0

    goto :goto_0

    :cond_0
    const-string p1, ""

    .line 164
    :goto_0
    iget-object v0, p0, Lcom/beust/jcommander/ParameterDescription;->defaultObject:Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Lcom/beust/jcommander/ParameterDescription;->validateValueParameter(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private validateParameter(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 341
    iget-object v0, p0, Lcom/beust/jcommander/ParameterDescription;->wrappedParameter:Lcom/beust/jcommander/WrappedParameter;

    invoke-virtual {v0}, Lcom/beust/jcommander/WrappedParameter;->validateWith()[Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 342
    array-length v1, v0

    if-lez v1, :cond_0

    .line 343
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 344
    invoke-virtual {p0, v3, p1, p2}, Lcom/beust/jcommander/ParameterDescription;->validateParameter(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method addValue(Ljava/lang/String;Ljava/lang/String;ZZI)Ljava/lang/Object;
    .locals 4

    .line 233
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Adding "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p3, :cond_0

    const-string v1, "default "

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "value:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " to parameter:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/beust/jcommander/ParameterDescription;->parameterized:Lcom/beust/jcommander/Parameterized;

    .line 234
    invoke-virtual {v1}, Lcom/beust/jcommander/Parameterized;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 233
    invoke-direct {p0, v0}, Lcom/beust/jcommander/ParameterDescription;->p(Ljava/lang/String;)V

    if-nez p1, :cond_1

    .line 236
    iget-object p1, p0, Lcom/beust/jcommander/ParameterDescription;->wrappedParameter:Lcom/beust/jcommander/WrappedParameter;

    invoke-virtual {p1}, Lcom/beust/jcommander/WrappedParameter;->names()[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    aget-object p1, p1, v0

    :cond_1
    if-nez p5, :cond_2

    .line 238
    iget-boolean v0, p0, Lcom/beust/jcommander/ParameterDescription;->assigned:Z

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/beust/jcommander/ParameterDescription;->isMultiOption()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/beust/jcommander/ParameterDescription;->jCommander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v0}, Lcom/beust/jcommander/JCommander;->isParameterOverwritingAllowed()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 239
    :cond_2
    invoke-virtual {p0}, Lcom/beust/jcommander/ParameterDescription;->isNonOverwritableForced()Z

    move-result v0

    if-nez v0, :cond_b

    if-eqz p4, :cond_3

    .line 244
    invoke-direct {p0, p1, p2}, Lcom/beust/jcommander/ParameterDescription;->validateParameter(Ljava/lang/String;Ljava/lang/String;)V

    .line 247
    :cond_3
    iget-object v0, p0, Lcom/beust/jcommander/ParameterDescription;->parameterized:Lcom/beust/jcommander/Parameterized;

    invoke-virtual {v0}, Lcom/beust/jcommander/Parameterized;->getType()Ljava/lang/Class;

    move-result-object v0

    .line 249
    iget-object v1, p0, Lcom/beust/jcommander/ParameterDescription;->jCommander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {p0}, Lcom/beust/jcommander/ParameterDescription;->getParameterized()Lcom/beust/jcommander/Parameterized;

    move-result-object v2

    invoke-virtual {p0}, Lcom/beust/jcommander/ParameterDescription;->getParameterized()Lcom/beust/jcommander/Parameterized;

    move-result-object v3

    invoke-virtual {v3}, Lcom/beust/jcommander/Parameterized;->getType()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3, p1, p2}, Lcom/beust/jcommander/JCommander;->convertValue(Lcom/beust/jcommander/Parameterized;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-eqz p4, :cond_4

    .line 251
    invoke-virtual {p0, p1, v1}, Lcom/beust/jcommander/ParameterDescription;->validateValueParameter(Ljava/lang/String;Ljava/lang/Object;)V

    .line 253
    :cond_4
    const-class p1, Ljava/util/Collection;

    invoke-virtual {p1, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 258
    iget-object p1, p0, Lcom/beust/jcommander/ParameterDescription;->parameterized:Lcom/beust/jcommander/Parameterized;

    iget-object p2, p0, Lcom/beust/jcommander/ParameterDescription;->object:Ljava/lang/Object;

    invoke-virtual {p1, p2}, Lcom/beust/jcommander/Parameterized;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    if-eqz p1, :cond_5

    .line 259
    invoke-direct {p0, p3}, Lcom/beust/jcommander/ParameterDescription;->fieldIsSetForTheFirstTime(Z)Z

    move-result p2

    if-eqz p2, :cond_6

    .line 260
    :cond_5
    invoke-direct {p0, v0}, Lcom/beust/jcommander/ParameterDescription;->newCollection(Ljava/lang/Class;)Ljava/util/Collection;

    move-result-object p1

    .line 261
    iget-object p2, p0, Lcom/beust/jcommander/ParameterDescription;->parameterized:Lcom/beust/jcommander/Parameterized;

    iget-object p4, p0, Lcom/beust/jcommander/ParameterDescription;->object:Ljava/lang/Object;

    invoke-virtual {p2, p4, p1}, Lcom/beust/jcommander/Parameterized;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 263
    :cond_6
    instance-of p2, v1, Ljava/util/Collection;

    if-eqz p2, :cond_7

    .line 264
    check-cast v1, Ljava/util/Collection;

    invoke-interface {p1, v1}, Ljava/util/Collection;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    .line 266
    :cond_7
    invoke-interface {p1, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :goto_1
    move-object v1, p1

    goto :goto_2

    .line 271
    :cond_8
    invoke-direct {p0, v0}, Lcom/beust/jcommander/ParameterDescription;->findSubParameters(Ljava/lang/Class;)Ljava/util/List;

    move-result-object p1

    .line 272
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p4

    if-nez p4, :cond_9

    .line 274
    invoke-direct {p0, p2, p5, v0, p1}, Lcom/beust/jcommander/ParameterDescription;->handleSubParameters(Ljava/lang/String;ILjava/lang/Class;Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_2

    .line 277
    :cond_9
    iget-object p1, p0, Lcom/beust/jcommander/ParameterDescription;->wrappedParameter:Lcom/beust/jcommander/WrappedParameter;

    iget-object p2, p0, Lcom/beust/jcommander/ParameterDescription;->parameterized:Lcom/beust/jcommander/Parameterized;

    iget-object p4, p0, Lcom/beust/jcommander/ParameterDescription;->object:Ljava/lang/Object;

    invoke-virtual {p1, p2, p4, v1}, Lcom/beust/jcommander/WrappedParameter;->addValue(Lcom/beust/jcommander/Parameterized;Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_2
    if-nez p3, :cond_a

    const/4 p1, 0x1

    .line 281
    iput-boolean p1, p0, Lcom/beust/jcommander/ParameterDescription;->assigned:Z

    :cond_a
    return-object v1

    .line 240
    :cond_b
    new-instance p0, Lcom/beust/jcommander/ParameterException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Can only specify option "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " once."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public addValue(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 208
    invoke-virtual {p0, p1, v0}, Lcom/beust/jcommander/ParameterDescription;->addValue(Ljava/lang/String;Z)V

    return-void
.end method

.method public addValue(Ljava/lang/String;Z)V
    .locals 6

    const/4 v4, 0x1

    const/4 v5, -0x1

    const/4 v1, 0x0

    move-object v0, p0

    move-object v2, p1

    move v3, p2

    .line 229
    invoke-virtual/range {v0 .. v5}, Lcom/beust/jcommander/ParameterDescription;->addValue(Ljava/lang/String;Ljava/lang/String;ZZI)Ljava/lang/Object;

    return-void
.end method

.method public getDefault()Ljava/lang/Object;
    .locals 0

    .line 172
    iget-object p0, p0, Lcom/beust/jcommander/ParameterDescription;->defaultObject:Ljava/lang/Object;

    return-object p0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 0

    .line 176
    iget-object p0, p0, Lcom/beust/jcommander/ParameterDescription;->description:Ljava/lang/String;

    return-object p0
.end method

.method public getLongestName()Ljava/lang/String;
    .locals 0

    .line 168
    iget-object p0, p0, Lcom/beust/jcommander/ParameterDescription;->longestName:Ljava/lang/String;

    return-object p0
.end method

.method public getNames()Ljava/lang/String;
    .locals 3

    .line 184
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 185
    iget-object p0, p0, Lcom/beust/jcommander/ParameterDescription;->wrappedParameter:Lcom/beust/jcommander/WrappedParameter;

    invoke-virtual {p0}, Lcom/beust/jcommander/WrappedParameter;->names()[Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    .line 186
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    if-lez v1, :cond_0

    .line 187
    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 188
    :cond_0
    aget-object v2, p0, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 190
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getObject()Ljava/lang/Object;
    .locals 0

    .line 180
    iget-object p0, p0, Lcom/beust/jcommander/ParameterDescription;->object:Ljava/lang/Object;

    return-object p0
.end method

.method public getParameter()Lcom/beust/jcommander/WrappedParameter;
    .locals 0

    .line 194
    iget-object p0, p0, Lcom/beust/jcommander/ParameterDescription;->wrappedParameter:Lcom/beust/jcommander/WrappedParameter;

    return-object p0
.end method

.method public getParameterAnnotation()Lcom/beust/jcommander/Parameter;
    .locals 0

    .line 315
    iget-object p0, p0, Lcom/beust/jcommander/ParameterDescription;->parameterAnnotation:Lcom/beust/jcommander/Parameter;

    return-object p0
.end method

.method public getParameterized()Lcom/beust/jcommander/Parameterized;
    .locals 0

    .line 198
    iget-object p0, p0, Lcom/beust/jcommander/ParameterDescription;->parameterized:Lcom/beust/jcommander/Parameterized;

    return-object p0
.end method

.method public isAssigned()Z
    .locals 0

    .line 215
    iget-boolean p0, p0, Lcom/beust/jcommander/ParameterDescription;->assigned:Z

    return p0
.end method

.method public isDynamicParameter()Z
    .locals 0

    .line 429
    iget-object p0, p0, Lcom/beust/jcommander/ParameterDescription;->dynamicParameterAnnotation:Lcom/beust/jcommander/DynamicParameter;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isHelp()Z
    .locals 0

    .line 433
    iget-object p0, p0, Lcom/beust/jcommander/ParameterDescription;->wrappedParameter:Lcom/beust/jcommander/WrappedParameter;

    invoke-virtual {p0}, Lcom/beust/jcommander/WrappedParameter;->isHelp()Z

    move-result p0

    return p0
.end method

.method public isNonOverwritableForced()Z
    .locals 0

    .line 437
    iget-object p0, p0, Lcom/beust/jcommander/ParameterDescription;->wrappedParameter:Lcom/beust/jcommander/WrappedParameter;

    invoke-virtual {p0}, Lcom/beust/jcommander/WrappedParameter;->isNonOverwritableForced()Z

    move-result p0

    return p0
.end method

.method public setAssigned(Z)V
    .locals 0

    .line 220
    iput-boolean p1, p0, Lcom/beust/jcommander/ParameterDescription;->assigned:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 425
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[ParameterDescription "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/beust/jcommander/ParameterDescription;->parameterized:Lcom/beust/jcommander/Parameterized;

    invoke-virtual {p0}, Lcom/beust/jcommander/Parameterized;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "]"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public validateParameter(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lcom/beust/jcommander/IParameterValidator;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const-string v0, "Validating parameter:"

    .line 374
    :try_start_0
    const-class v1, Lcom/beust/jcommander/validators/NoValidator;

    if-eq p1, v1, :cond_0

    .line 375
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " value:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " validator:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/beust/jcommander/ParameterDescription;->p(Ljava/lang/String;)V

    .line 377
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/beust/jcommander/IParameterValidator;

    invoke-interface {v0, p2, p3}, Lcom/beust/jcommander/IParameterValidator;->validate(Ljava/lang/String;Ljava/lang/String;)V

    .line 378
    const-class v0, Lcom/beust/jcommander/IParameterValidator2;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 379
    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/beust/jcommander/IParameterValidator2;

    .line 380
    invoke-interface {p1, p2, p3, p0}, Lcom/beust/jcommander/IParameterValidator2;->validate(Ljava/lang/String;Ljava/lang/String;Lcom/beust/jcommander/ParameterDescription;)V
    :try_end_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lcom/beust/jcommander/ParameterException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    move-exception p0

    .line 387
    new-instance p1, Lcom/beust/jcommander/ParameterException;

    invoke-direct {p1, p0}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :catch_1
    move-exception p0

    .line 385
    throw p0

    :catch_2
    move-exception p0

    .line 383
    new-instance p1, Lcom/beust/jcommander/ParameterException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Can\'t instantiate validator:"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public validateValueParameter(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lcom/beust/jcommander/IValueValidator;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    const-string v0, "Validating value parameter:"

    .line 361
    :try_start_0
    const-class v1, Lcom/beust/jcommander/validators/NoValueValidator;

    if-eq p1, v1, :cond_0

    .line 362
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " value:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " validator:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/beust/jcommander/ParameterDescription;->p(Ljava/lang/String;)V

    .line 364
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/beust/jcommander/IValueValidator;

    invoke-interface {p0, p2, p3}, Lcom/beust/jcommander/IValueValidator;->validate(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 366
    new-instance p1, Lcom/beust/jcommander/ParameterException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Can\'t instantiate validator:"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method validateValueParameter(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 4

    .line 350
    iget-object v0, p0, Lcom/beust/jcommander/ParameterDescription;->wrappedParameter:Lcom/beust/jcommander/WrappedParameter;

    invoke-virtual {v0}, Lcom/beust/jcommander/WrappedParameter;->validateValueWith()[Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 351
    array-length v1, v0

    if-lez v1, :cond_0

    .line 352
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 353
    invoke-virtual {p0, v3, p1, p2}, Lcom/beust/jcommander/ParameterDescription;->validateValueParameter(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
