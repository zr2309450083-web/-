.class public Lcom/beust/jcommander/WrappedParameter;
.super Ljava/lang/Object;
.source "WrappedParameter.java"


# instance fields
.field private dynamicParameter:Lcom/beust/jcommander/DynamicParameter;

.field private parameter:Lcom/beust/jcommander/Parameter;


# direct methods
.method public constructor <init>(Lcom/beust/jcommander/DynamicParameter;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/beust/jcommander/WrappedParameter;->dynamicParameter:Lcom/beust/jcommander/DynamicParameter;

    return-void
.end method

.method public constructor <init>(Lcom/beust/jcommander/Parameter;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/beust/jcommander/WrappedParameter;->parameter:Lcom/beust/jcommander/Parameter;

    return-void
.end method

.method private callPut(Ljava/lang/Object;Lcom/beust/jcommander/Parameterized;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 105
    :try_start_0
    invoke-virtual {p2}, Lcom/beust/jcommander/Parameterized;->getType()Ljava/lang/Class;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/beust/jcommander/WrappedParameter;->findPut(Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 106
    invoke-virtual {p2, p1}, Lcom/beust/jcommander/Parameterized;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    filled-new-array {p3, p4}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 108
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private findPut(Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;,
            Ljava/lang/NoSuchMethodException;
        }
    .end annotation

    const/4 p0, 0x2

    .line 113
    new-array p0, p0, [Ljava/lang/Class;

    const/4 v0, 0x0

    const-class v1, Ljava/lang/Object;

    aput-object v1, p0, v0

    const/4 v0, 0x1

    const-class v1, Ljava/lang/Object;

    aput-object v1, p0, v0

    const-string v0, "put"

    invoke-virtual {p1, v0, p0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public addValue(Lcom/beust/jcommander/Parameterized;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    const/4 v0, 0x0

    .line 74
    :try_start_0
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/beust/jcommander/WrappedParameter;->addValue(Lcom/beust/jcommander/Parameterized;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Field;)V
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 76
    new-instance p1, Lcom/beust/jcommander/ParameterException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Couldn\'t set "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " to "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, p0}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method public addValue(Lcom/beust/jcommander/Parameterized;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/reflect/Field;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 82
    iget-object v0, p0, Lcom/beust/jcommander/WrappedParameter;->parameter:Lcom/beust/jcommander/Parameter;

    if-eqz v0, :cond_1

    if-eqz p4, :cond_0

    .line 84
    invoke-virtual {p4, p2, p3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    .line 86
    :cond_0
    invoke-virtual {p1, p2, p3}, Lcom/beust/jcommander/Parameterized;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    .line 89
    :cond_1
    iget-object p4, p0, Lcom/beust/jcommander/WrappedParameter;->dynamicParameter:Lcom/beust/jcommander/DynamicParameter;

    invoke-interface {p4}, Lcom/beust/jcommander/DynamicParameter;->assignment()Ljava/lang/String;

    move-result-object p4

    .line 90
    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    .line 92
    invoke-virtual {p3, p4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    const/4 p4, 0x0

    .line 98
    invoke-virtual {p3, p4, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p4

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p3, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p2, p1, p4, p3}, Lcom/beust/jcommander/WrappedParameter;->callPut(Ljava/lang/Object;Lcom/beust/jcommander/Parameterized;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void

    .line 94
    :cond_2
    new-instance p0, Lcom/beust/jcommander/ParameterException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Dynamic parameter expected a value of the form a"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "b but got:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public arity()I
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/beust/jcommander/WrappedParameter;->parameter:Lcom/beust/jcommander/Parameter;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/beust/jcommander/Parameter;->arity()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    :goto_0
    return p0
.end method

.method public echoInput()Z
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/beust/jcommander/WrappedParameter;->parameter:Lcom/beust/jcommander/Parameter;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/beust/jcommander/Parameter;->echoInput()Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public getAssignment()Ljava/lang/String;
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/beust/jcommander/WrappedParameter;->dynamicParameter:Lcom/beust/jcommander/DynamicParameter;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/beust/jcommander/DynamicParameter;->assignment()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    return-object p0
.end method

.method public getDynamicParameter()Lcom/beust/jcommander/DynamicParameter;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/beust/jcommander/WrappedParameter;->dynamicParameter:Lcom/beust/jcommander/DynamicParameter;

    return-object p0
.end method

.method public getParameter()Lcom/beust/jcommander/Parameter;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/beust/jcommander/WrappedParameter;->parameter:Lcom/beust/jcommander/Parameter;

    return-object p0
.end method

.method public hidden()Z
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/beust/jcommander/WrappedParameter;->parameter:Lcom/beust/jcommander/Parameter;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/beust/jcommander/Parameter;->hidden()Z

    move-result p0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/beust/jcommander/WrappedParameter;->dynamicParameter:Lcom/beust/jcommander/DynamicParameter;

    invoke-interface {p0}, Lcom/beust/jcommander/DynamicParameter;->hidden()Z

    move-result p0

    :goto_0
    return p0
.end method

.method public isHelp()Z
    .locals 0

    .line 121
    iget-object p0, p0, Lcom/beust/jcommander/WrappedParameter;->parameter:Lcom/beust/jcommander/Parameter;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/beust/jcommander/Parameter;->help()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isNonOverwritableForced()Z
    .locals 0

    .line 125
    iget-object p0, p0, Lcom/beust/jcommander/WrappedParameter;->parameter:Lcom/beust/jcommander/Parameter;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/beust/jcommander/Parameter;->forceNonOverwritable()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public names()[Ljava/lang/String;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/beust/jcommander/WrappedParameter;->parameter:Lcom/beust/jcommander/Parameter;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/beust/jcommander/Parameter;->names()[Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/beust/jcommander/WrappedParameter;->dynamicParameter:Lcom/beust/jcommander/DynamicParameter;

    invoke-interface {p0}, Lcom/beust/jcommander/DynamicParameter;->names()[Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public order()I
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/beust/jcommander/WrappedParameter;->parameter:Lcom/beust/jcommander/Parameter;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/beust/jcommander/Parameter;->order()I

    move-result p0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/beust/jcommander/WrappedParameter;->dynamicParameter:Lcom/beust/jcommander/DynamicParameter;

    invoke-interface {p0}, Lcom/beust/jcommander/DynamicParameter;->order()I

    move-result p0

    :goto_0
    return p0
.end method

.method public password()Z
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/beust/jcommander/WrappedParameter;->parameter:Lcom/beust/jcommander/Parameter;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/beust/jcommander/Parameter;->password()Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public required()Z
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/beust/jcommander/WrappedParameter;->parameter:Lcom/beust/jcommander/Parameter;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/beust/jcommander/Parameter;->required()Z

    move-result p0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/beust/jcommander/WrappedParameter;->dynamicParameter:Lcom/beust/jcommander/DynamicParameter;

    invoke-interface {p0}, Lcom/beust/jcommander/DynamicParameter;->required()Z

    move-result p0

    :goto_0
    return p0
.end method

.method public validateValueWith()[Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[",
            "Ljava/lang/Class<",
            "+",
            "Lcom/beust/jcommander/IValueValidator;",
            ">;"
        }
    .end annotation

    .line 63
    iget-object v0, p0, Lcom/beust/jcommander/WrappedParameter;->parameter:Lcom/beust/jcommander/Parameter;

    if-eqz v0, :cond_0

    .line 64
    invoke-interface {v0}, Lcom/beust/jcommander/Parameter;->validateValueWith()[Ljava/lang/Class;

    move-result-object p0

    goto :goto_0

    .line 65
    :cond_0
    iget-object p0, p0, Lcom/beust/jcommander/WrappedParameter;->dynamicParameter:Lcom/beust/jcommander/DynamicParameter;

    invoke-interface {p0}, Lcom/beust/jcommander/DynamicParameter;->validateValueWith()[Ljava/lang/Class;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public validateWith()[Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[",
            "Ljava/lang/Class<",
            "+",
            "Lcom/beust/jcommander/IParameterValidator;",
            ">;"
        }
    .end annotation

    .line 59
    iget-object v0, p0, Lcom/beust/jcommander/WrappedParameter;->parameter:Lcom/beust/jcommander/Parameter;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/beust/jcommander/Parameter;->validateWith()[Ljava/lang/Class;

    move-result-object p0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/beust/jcommander/WrappedParameter;->dynamicParameter:Lcom/beust/jcommander/DynamicParameter;

    invoke-interface {p0}, Lcom/beust/jcommander/DynamicParameter;->validateWith()[Ljava/lang/Class;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public variableArity()Z
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/beust/jcommander/WrappedParameter;->parameter:Lcom/beust/jcommander/Parameter;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/beust/jcommander/Parameter;->variableArity()Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
