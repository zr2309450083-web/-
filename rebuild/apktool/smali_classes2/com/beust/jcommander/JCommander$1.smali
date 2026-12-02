.class Lcom/beust/jcommander/JCommander$1;
.super Ljava/lang/Object;
.source "JCommander.java"

# interfaces
.implements Lcom/beust/jcommander/IStringConverterInstanceFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/beust/jcommander/JCommander;->addConverterFactory(Lcom/beust/jcommander/IStringConverterFactory;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/beust/jcommander/JCommander;

.field final synthetic val$converterFactory:Lcom/beust/jcommander/IStringConverterFactory;


# direct methods
.method constructor <init>(Lcom/beust/jcommander/JCommander;Lcom/beust/jcommander/IStringConverterFactory;)V
    .locals 0

    .line 1262
    iput-object p1, p0, Lcom/beust/jcommander/JCommander$1;->this$0:Lcom/beust/jcommander/JCommander;

    iput-object p2, p0, Lcom/beust/jcommander/JCommander$1;->val$converterFactory:Lcom/beust/jcommander/IStringConverterFactory;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getConverterInstance(Lcom/beust/jcommander/Parameter;Ljava/lang/Class;Ljava/lang/String;)Lcom/beust/jcommander/IStringConverter;
    .locals 0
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

    .line 1266
    iget-object p0, p0, Lcom/beust/jcommander/JCommander$1;->val$converterFactory:Lcom/beust/jcommander/IStringConverterFactory;

    invoke-interface {p0, p2}, Lcom/beust/jcommander/IStringConverterFactory;->getConverter(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object p0

    if-nez p3, :cond_1

    .line 1269
    :try_start_0
    invoke-interface {p1}, Lcom/beust/jcommander/Parameter;->names()[Ljava/lang/String;

    move-result-object p2

    array-length p2, p2

    if-lez p2, :cond_0

    invoke-interface {p1}, Lcom/beust/jcommander/Parameter;->names()[Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    aget-object p1, p1, p2

    goto :goto_0

    :cond_0
    const-string p1, "[Main class]"

    :goto_0
    move-object p3, p1

    goto :goto_1

    :catch_0
    move-exception p0

    goto :goto_2

    :cond_1
    :goto_1
    if-eqz p0, :cond_2

    .line 1271
    invoke-static {p3, p0}, Lcom/beust/jcommander/JCommander;->access$1900(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/beust/jcommander/IStringConverter;
    :try_end_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    .line 1273
    :goto_2
    new-instance p1, Lcom/beust/jcommander/ParameterException;

    invoke-direct {p1, p0}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :cond_2
    const/4 p0, 0x0

    :goto_3
    return-object p0
.end method
