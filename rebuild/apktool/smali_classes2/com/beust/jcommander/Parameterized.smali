.class public Lcom/beust/jcommander/Parameterized;
.super Ljava/lang/Object;
.source "Parameterized.java"


# instance fields
.field private field:Ljava/lang/reflect/Field;

.field private getter:Ljava/lang/reflect/Method;

.field private method:Ljava/lang/reflect/Method;

.field private parametersDelegate:Lcom/beust/jcommander/ParametersDelegate;

.field private wrappedParameter:Lcom/beust/jcommander/WrappedParameter;


# direct methods
.method public constructor <init>(Lcom/beust/jcommander/WrappedParameter;Lcom/beust/jcommander/ParametersDelegate;Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/beust/jcommander/Parameterized;->wrappedParameter:Lcom/beust/jcommander/WrappedParameter;

    .line 29
    iput-object p4, p0, Lcom/beust/jcommander/Parameterized;->method:Ljava/lang/reflect/Method;

    .line 30
    iput-object p3, p0, Lcom/beust/jcommander/Parameterized;->field:Ljava/lang/reflect/Field;

    if-eqz p3, :cond_1

    if-nez p2, :cond_0

    .line 33
    invoke-static {p3}, Lcom/beust/jcommander/Parameterized;->setFieldAccessible(Ljava/lang/reflect/Field;)V

    goto :goto_0

    .line 35
    :cond_0
    invoke-static {p3}, Lcom/beust/jcommander/Parameterized;->setFieldAccessibleWithoutFinalCheck(Ljava/lang/reflect/Field;)V

    .line 38
    :cond_1
    :goto_0
    iput-object p2, p0, Lcom/beust/jcommander/Parameterized;->parametersDelegate:Lcom/beust/jcommander/ParametersDelegate;

    return-void
.end method

.method private static describeClassTree(Ljava/lang/Class;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/util/Set<",
            "Ljava/lang/Class<",
            "*>;>;"
        }
    .end annotation

    if-nez p0, :cond_0

    .line 80
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p0

    return-object p0

    .line 84
    :cond_0
    invoke-static {}, Lcom/beust/jcommander/internal/Sets;->newLinkedHashSet()Ljava/util/Set;

    move-result-object v0

    .line 87
    invoke-static {p0, v0}, Lcom/beust/jcommander/Parameterized;->describeClassTree(Ljava/lang/Class;Ljava/util/Set;)V

    return-object v0
.end method

.method private static describeClassTree(Ljava/lang/Class;Ljava/util/Set;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/util/Set<",
            "Ljava/lang/Class<",
            "*>;>;)V"
        }
    .end annotation

    if-nez p0, :cond_0

    return-void

    .line 55
    :cond_0
    const-class v0, Ljava/lang/Object;

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-interface {p1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 60
    :cond_1
    invoke-interface {p1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 63
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/beust/jcommander/Parameterized;->describeClassTree(Ljava/lang/Class;Ljava/util/Set;)V

    .line 66
    invoke-virtual {p0}, Ljava/lang/Class;->getInterfaces()[Ljava/lang/Class;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p0, v1

    .line 67
    invoke-static {v2, p1}, Lcom/beust/jcommander/Parameterized;->describeClassTree(Ljava/lang/Class;Ljava/util/Set;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method private static errorMessage(Ljava/lang/reflect/Method;Ljava/lang/Exception;)Ljava/lang/String;
    .locals 2

    .line 262
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Could not invoke "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\n    Reason: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static parseArg(Ljava/lang/Object;)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Lcom/beust/jcommander/Parameterized;",
            ">;"
        }
    .end annotation

    .line 93
    invoke-static {}, Lcom/beust/jcommander/internal/Lists;->newArrayList()Ljava/util/List;

    move-result-object v0

    .line 95
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    .line 99
    invoke-static {p0}, Lcom/beust/jcommander/Parameterized;->describeClassTree(Ljava/lang/Class;)Ljava/util/Set;

    move-result-object p0

    .line 102
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Class;

    .line 105
    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    const/4 v6, 0x0

    if-ge v5, v3, :cond_4

    aget-object v7, v2, v5

    .line 106
    const-class v8, Lcom/beust/jcommander/Parameter;

    invoke-virtual {v7, v8}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v8

    .line 107
    const-class v9, Lcom/beust/jcommander/ParametersDelegate;

    invoke-virtual {v7, v9}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v9

    .line 108
    const-class v10, Lcom/beust/jcommander/DynamicParameter;

    invoke-virtual {v7, v10}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v10

    if-eqz v8, :cond_1

    .line 110
    new-instance v9, Lcom/beust/jcommander/Parameterized;

    new-instance v10, Lcom/beust/jcommander/WrappedParameter;

    check-cast v8, Lcom/beust/jcommander/Parameter;

    invoke-direct {v10, v8}, Lcom/beust/jcommander/WrappedParameter;-><init>(Lcom/beust/jcommander/Parameter;)V

    invoke-direct {v9, v10, v6, v7, v6}, Lcom/beust/jcommander/Parameterized;-><init>(Lcom/beust/jcommander/WrappedParameter;Lcom/beust/jcommander/ParametersDelegate;Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;)V

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    if-eqz v10, :cond_2

    .line 113
    new-instance v8, Lcom/beust/jcommander/Parameterized;

    new-instance v9, Lcom/beust/jcommander/WrappedParameter;

    check-cast v10, Lcom/beust/jcommander/DynamicParameter;

    invoke-direct {v9, v10}, Lcom/beust/jcommander/WrappedParameter;-><init>(Lcom/beust/jcommander/DynamicParameter;)V

    invoke-direct {v8, v9, v6, v7, v6}, Lcom/beust/jcommander/Parameterized;-><init>(Lcom/beust/jcommander/WrappedParameter;Lcom/beust/jcommander/ParametersDelegate;Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;)V

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    if-eqz v9, :cond_3

    .line 116
    new-instance v8, Lcom/beust/jcommander/Parameterized;

    check-cast v9, Lcom/beust/jcommander/ParametersDelegate;

    invoke-direct {v8, v6, v9, v7, v6}, Lcom/beust/jcommander/Parameterized;-><init>(Lcom/beust/jcommander/WrappedParameter;Lcom/beust/jcommander/ParametersDelegate;Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;)V

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 122
    :cond_4
    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    array-length v2, v1

    :goto_2
    if-ge v4, v2, :cond_0

    aget-object v3, v1, v4

    const/4 v5, 0x1

    .line 123
    invoke-virtual {v3, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 124
    const-class v5, Lcom/beust/jcommander/Parameter;

    invoke-virtual {v3, v5}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v5

    .line 125
    const-class v7, Lcom/beust/jcommander/ParametersDelegate;

    invoke-virtual {v3, v7}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v7

    .line 126
    const-class v8, Lcom/beust/jcommander/DynamicParameter;

    invoke-virtual {v3, v8}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v8

    if-eqz v5, :cond_5

    .line 128
    new-instance v7, Lcom/beust/jcommander/Parameterized;

    new-instance v8, Lcom/beust/jcommander/WrappedParameter;

    check-cast v5, Lcom/beust/jcommander/Parameter;

    invoke-direct {v8, v5}, Lcom/beust/jcommander/WrappedParameter;-><init>(Lcom/beust/jcommander/Parameter;)V

    invoke-direct {v7, v8, v6, v6, v3}, Lcom/beust/jcommander/Parameterized;-><init>(Lcom/beust/jcommander/WrappedParameter;Lcom/beust/jcommander/ParametersDelegate;Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;)V

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_5
    if-eqz v8, :cond_6

    .line 131
    new-instance v5, Lcom/beust/jcommander/Parameterized;

    new-instance v7, Lcom/beust/jcommander/WrappedParameter;

    check-cast v8, Lcom/beust/jcommander/DynamicParameter;

    invoke-direct {v7, v8}, Lcom/beust/jcommander/WrappedParameter;-><init>(Lcom/beust/jcommander/DynamicParameter;)V

    invoke-direct {v5, v7, v6, v6, v3}, Lcom/beust/jcommander/Parameterized;-><init>(Lcom/beust/jcommander/WrappedParameter;Lcom/beust/jcommander/ParametersDelegate;Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_6
    if-eqz v7, :cond_7

    .line 134
    new-instance v5, Lcom/beust/jcommander/Parameterized;

    check-cast v7, Lcom/beust/jcommander/ParametersDelegate;

    invoke-direct {v5, v6, v7, v6, v3}, Lcom/beust/jcommander/Parameterized;-><init>(Lcom/beust/jcommander/WrappedParameter;Lcom/beust/jcommander/ParametersDelegate;Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_8
    return-object v0
.end method

.method private static setFieldAccessible(Ljava/lang/reflect/Field;)V
    .locals 3

    .line 249
    invoke-virtual {p0}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v0

    invoke-static {v0}, Ljava/lang/reflect/Modifier;->isFinal(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 254
    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    return-void

    .line 250
    :cond_0
    new-instance v0, Lcom/beust/jcommander/ParameterException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Cannot use final field "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 251
    invoke-virtual {p0}, Ljava/lang/reflect/Field;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " as a parameter; compile-time constant inlining may hide new values written to it."

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static setFieldAccessibleWithoutFinalCheck(Ljava/lang/reflect/Field;)V
    .locals 1

    const/4 v0, 0x1

    .line 258
    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    return-void
.end method

.method private setGetter(Ljava/lang/Object;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/reflect/InvocationTargetException;,
            Ljava/lang/NoSuchMethodException;
        }
    .end annotation

    const-string v0, "is"

    .line 194
    const-class v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/beust/jcommander/Parameterized;->getType()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 197
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/beust/jcommander/Parameterized;->method:Ljava/lang/reflect/Method;

    .line 198
    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x3

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/beust/jcommander/Parameterized;->getter:Ljava/lang/reflect/Method;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 205
    :catch_0
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "g"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/beust/jcommander/Parameterized;->method:Ljava/lang/reflect/Method;

    .line 206
    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Class;

    invoke-virtual {p1, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/beust/jcommander/Parameterized;->getter:Ljava/lang/reflect/Method;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 224
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    .line 226
    :cond_2
    check-cast p1, Lcom/beust/jcommander/Parameterized;

    .line 227
    iget-object v2, p0, Lcom/beust/jcommander/Parameterized;->field:Ljava/lang/reflect/Field;

    if-nez v2, :cond_3

    .line 228
    iget-object v2, p1, Lcom/beust/jcommander/Parameterized;->field:Ljava/lang/reflect/Field;

    if-eqz v2, :cond_4

    return v1

    .line 230
    :cond_3
    iget-object v3, p1, Lcom/beust/jcommander/Parameterized;->field:Ljava/lang/reflect/Field;

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    return v1

    .line 232
    :cond_4
    iget-object p0, p0, Lcom/beust/jcommander/Parameterized;->method:Ljava/lang/reflect/Method;

    if-nez p0, :cond_5

    .line 233
    iget-object p0, p1, Lcom/beust/jcommander/Parameterized;->method:Ljava/lang/reflect/Method;

    if-eqz p0, :cond_6

    return v1

    .line 235
    :cond_5
    iget-object p1, p1, Lcom/beust/jcommander/Parameterized;->method:Ljava/lang/reflect/Method;

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Method;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    return v1

    :cond_6
    return v0
.end method

.method public findFieldGenericType()Ljava/lang/reflect/Type;
    .locals 3

    .line 304
    iget-object v0, p0, Lcom/beust/jcommander/Parameterized;->method:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 307
    :cond_0
    iget-object v0, p0, Lcom/beust/jcommander/Parameterized;->field:Ljava/lang/reflect/Field;

    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getGenericType()Ljava/lang/reflect/Type;

    move-result-object v0

    instance-of v0, v0, Ljava/lang/reflect/ParameterizedType;

    if-eqz v0, :cond_3

    .line 308
    iget-object p0, p0, Lcom/beust/jcommander/Parameterized;->field:Ljava/lang/reflect/Field;

    invoke-virtual {p0}, Ljava/lang/reflect/Field;->getGenericType()Ljava/lang/reflect/Type;

    move-result-object p0

    check-cast p0, Ljava/lang/reflect/ParameterizedType;

    .line 309
    invoke-interface {p0}, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;

    move-result-object p0

    const/4 v0, 0x0

    aget-object p0, p0, v0

    .line 310
    instance-of v2, p0, Ljava/lang/Class;

    if-eqz v2, :cond_1

    return-object p0

    .line 312
    :cond_1
    instance-of v2, p0, Ljava/lang/reflect/WildcardType;

    if-eqz v2, :cond_3

    .line 313
    check-cast p0, Ljava/lang/reflect/WildcardType;

    .line 314
    invoke-interface {p0}, Ljava/lang/reflect/WildcardType;->getLowerBounds()[Ljava/lang/reflect/Type;

    move-result-object v2

    array-length v2, v2

    if-lez v2, :cond_2

    .line 315
    invoke-interface {p0}, Ljava/lang/reflect/WildcardType;->getLowerBounds()[Ljava/lang/reflect/Type;

    move-result-object p0

    aget-object p0, p0, v0

    return-object p0

    .line 317
    :cond_2
    invoke-interface {p0}, Ljava/lang/reflect/WildcardType;->getUpperBounds()[Ljava/lang/reflect/Type;

    move-result-object v2

    array-length v2, v2

    if-lez v2, :cond_3

    .line 318
    invoke-interface {p0}, Ljava/lang/reflect/WildcardType;->getUpperBounds()[Ljava/lang/reflect/Type;

    move-result-object p0

    aget-object p0, p0, v0

    return-object p0

    :cond_3
    return-object v1
.end method

.method public get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 165
    :try_start_0
    iget-object v0, p0, Lcom/beust/jcommander/Parameterized;->method:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_1

    .line 166
    iget-object v0, p0, Lcom/beust/jcommander/Parameterized;->getter:Ljava/lang/reflect/Method;

    if-nez v0, :cond_0

    .line 167
    invoke-direct {p0, p1}, Lcom/beust/jcommander/Parameterized;->setGetter(Ljava/lang/Object;)V

    .line 169
    :cond_0
    iget-object v0, p0, Lcom/beust/jcommander/Parameterized;->getter:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 171
    :cond_1
    iget-object v0, p0, Lcom/beust/jcommander/Parameterized;->field:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 177
    :catch_0
    iget-object v0, p0, Lcom/beust/jcommander/Parameterized;->method:Ljava/lang/reflect/Method;

    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    .line 178
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 181
    :try_start_1
    iget-object p0, p0, Lcom/beust/jcommander/Parameterized;->method:Ljava/lang/reflect/Method;

    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 183
    invoke-static {p0}, Lcom/beust/jcommander/Parameterized;->setFieldAccessible(Ljava/lang/reflect/Field;)V

    .line 184
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v1, p0

    :catch_1
    :cond_2
    return-object v1

    :catch_2
    move-exception p0

    .line 174
    new-instance p1, Lcom/beust/jcommander/ParameterException;

    invoke-direct {p1, p0}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public getDelegateAnnotation()Lcom/beust/jcommander/ParametersDelegate;
    .locals 0

    .line 285
    iget-object p0, p0, Lcom/beust/jcommander/Parameterized;->parametersDelegate:Lcom/beust/jcommander/ParametersDelegate;

    return-object p0
.end method

.method public getGenericType()Ljava/lang/reflect/Type;
    .locals 1

    .line 289
    iget-object v0, p0, Lcom/beust/jcommander/Parameterized;->method:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    .line 290
    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getGenericParameterTypes()[Ljava/lang/reflect/Type;

    move-result-object p0

    const/4 v0, 0x0

    aget-object p0, p0, v0

    return-object p0

    .line 292
    :cond_0
    iget-object p0, p0, Lcom/beust/jcommander/Parameterized;->field:Ljava/lang/reflect/Field;

    invoke-virtual {p0}, Ljava/lang/reflect/Field;->getGenericType()Ljava/lang/reflect/Type;

    move-result-object p0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 156
    iget-object v0, p0, Lcom/beust/jcommander/Parameterized;->method:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    .line 157
    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 159
    :cond_0
    iget-object p0, p0, Lcom/beust/jcommander/Parameterized;->field:Ljava/lang/reflect/Field;

    invoke-virtual {p0}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getParameter()Lcom/beust/jcommander/Parameter;
    .locals 0

    .line 297
    iget-object p0, p0, Lcom/beust/jcommander/Parameterized;->wrappedParameter:Lcom/beust/jcommander/WrappedParameter;

    invoke-virtual {p0}, Lcom/beust/jcommander/WrappedParameter;->getParameter()Lcom/beust/jcommander/Parameter;

    move-result-object p0

    return-object p0
.end method

.method public getType()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 148
    iget-object v0, p0, Lcom/beust/jcommander/Parameterized;->method:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    .line 149
    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object p0

    const/4 v0, 0x0

    aget-object p0, p0, v0

    return-object p0

    .line 151
    :cond_0
    iget-object p0, p0, Lcom/beust/jcommander/Parameterized;->field:Ljava/lang/reflect/Field;

    invoke-virtual {p0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object p0

    return-object p0
.end method

.method public getWrappedParameter()Lcom/beust/jcommander/WrappedParameter;
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/beust/jcommander/Parameterized;->wrappedParameter:Lcom/beust/jcommander/WrappedParameter;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    .line 213
    iget-object v0, p0, Lcom/beust/jcommander/Parameterized;->field:Ljava/lang/reflect/Field;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/reflect/Field;->hashCode()I

    move-result v0

    :goto_0
    const/16 v2, 0x1f

    add-int/2addr v0, v2

    mul-int/2addr v0, v2

    .line 214
    iget-object p0, p0, Lcom/beust/jcommander/Parameterized;->method:Ljava/lang/reflect/Method;

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->hashCode()I

    move-result v1

    :goto_1
    add-int/2addr v0, v1

    return v0
.end method

.method public isDynamicParameter()Z
    .locals 0

    .line 328
    iget-object p0, p0, Lcom/beust/jcommander/Parameterized;->wrappedParameter:Lcom/beust/jcommander/WrappedParameter;

    invoke-virtual {p0}, Lcom/beust/jcommander/WrappedParameter;->getDynamicParameter()Lcom/beust/jcommander/DynamicParameter;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isDynamicParameter(Ljava/lang/reflect/Field;)Z
    .locals 2

    .line 241
    iget-object p1, p0, Lcom/beust/jcommander/Parameterized;->method:Ljava/lang/reflect/Method;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 242
    const-class p0, Lcom/beust/jcommander/DynamicParameter;

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    return v0

    .line 244
    :cond_1
    iget-object p0, p0, Lcom/beust/jcommander/Parameterized;->field:Ljava/lang/reflect/Field;

    const-class p1, Lcom/beust/jcommander/DynamicParameter;

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object p0

    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    move v0, v1

    :goto_1
    return v0
.end method

.method public set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    .line 267
    :try_start_0
    iget-object v0, p0, Lcom/beust/jcommander/Parameterized;->method:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    .line 268
    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 270
    :cond_0
    iget-object v0, p0, Lcom/beust/jcommander/Parameterized;->field:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p1, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception p1

    .line 276
    invoke-virtual {p1}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    move-result-object p2

    instance-of p2, p2, Lcom/beust/jcommander/ParameterException;

    if-eqz p2, :cond_1

    .line 277
    invoke-virtual {p1}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    move-result-object p0

    check-cast p0, Lcom/beust/jcommander/ParameterException;

    throw p0

    .line 279
    :cond_1
    new-instance p2, Lcom/beust/jcommander/ParameterException;

    iget-object p0, p0, Lcom/beust/jcommander/Parameterized;->method:Ljava/lang/reflect/Method;

    invoke-static {p0, p1}, Lcom/beust/jcommander/Parameterized;->errorMessage(Ljava/lang/reflect/Method;Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw p2

    :catch_1
    move-exception p1

    .line 273
    new-instance p2, Lcom/beust/jcommander/ParameterException;

    iget-object p0, p0, Lcom/beust/jcommander/Parameterized;->method:Ljava/lang/reflect/Method;

    invoke-static {p0, p1}, Lcom/beust/jcommander/Parameterized;->errorMessage(Ljava/lang/reflect/Method;Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw p2
.end method
