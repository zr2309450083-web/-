.class public Lcom/beust/jcommander/DefaultUsageFormatter;
.super Ljava/lang/Object;
.source "DefaultUsageFormatter.java"

# interfaces
.implements Lcom/beust/jcommander/IUsageFormatter;


# instance fields
.field private final commander:Lcom/beust/jcommander/JCommander;


# direct methods
.method public constructor <init>(Lcom/beust/jcommander/JCommander;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/beust/jcommander/DefaultUsageFormatter;->commander:Lcom/beust/jcommander/JCommander;

    return-void
.end method

.method public static getI18nString(Ljava/util/ResourceBundle;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-eqz p0, :cond_0

    .line 375
    invoke-virtual {p0, p1}, Ljava/util/ResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    move-object p2, p0

    :cond_1
    return-object p2
.end method

.method private static newLineAndIndent(I)Ljava/lang/String;
    .locals 2

    .line 399
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/beust/jcommander/DefaultUsageFormatter;->s(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static s(I)Ljava/lang/String;
    .locals 3

    .line 385
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p0, :cond_0

    .line 388
    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 390
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public appendAllParametersDetails(Ljava/lang/StringBuilder;ILjava/lang/String;Ljava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/StringBuilder;",
            "I",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/beust/jcommander/ParameterDescription;",
            ">;)V"
        }
    .end annotation

    .line 171
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 172
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  Options:\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 175
    :cond_0
    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :goto_0
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/beust/jcommander/ParameterDescription;

    .line 176
    invoke-virtual {v0}, Lcom/beust/jcommander/ParameterDescription;->getParameter()Lcom/beust/jcommander/WrappedParameter;

    move-result-object v1

    .line 177
    invoke-virtual {v0}, Lcom/beust/jcommander/ParameterDescription;->getDescription()Ljava/lang/String;

    move-result-object v2

    .line 178
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    .line 181
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 182
    const-string v5, "  "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 183
    invoke-virtual {v1}, Lcom/beust/jcommander/WrappedParameter;->required()Z

    move-result v6

    if-eqz v6, :cond_1

    const-string v5, "* "

    :cond_1
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 184
    invoke-virtual {v0}, Lcom/beust/jcommander/ParameterDescription;->getNames()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 185
    const-string v5, "\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v3, :cond_2

    .line 188
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p2}, Lcom/beust/jcommander/DefaultUsageFormatter;->s(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, p1, p2, v4}, Lcom/beust/jcommander/DefaultUsageFormatter;->wrapDescription(Ljava/lang/StringBuilder;ILjava/lang/String;)V

    .line 190
    :cond_2
    invoke-virtual {v0}, Lcom/beust/jcommander/ParameterDescription;->getDefault()Ljava/lang/Object;

    move-result-object v4

    .line 192
    invoke-virtual {v0}, Lcom/beust/jcommander/ParameterDescription;->isDynamicParameter()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 193
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Syntax: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/beust/jcommander/WrappedParameter;->names()[Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    aget-object v7, v7, v8

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "key"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v1}, Lcom/beust/jcommander/WrappedParameter;->getAssignment()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "value"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    if-nez v3, :cond_3

    .line 196
    invoke-static {p2}, Lcom/beust/jcommander/DefaultUsageFormatter;->newLineAndIndent(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 198
    :cond_3
    invoke-static {p2}, Lcom/beust/jcommander/DefaultUsageFormatter;->s(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 200
    :goto_1
    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    if-eqz v4, :cond_8

    .line 203
    invoke-virtual {v0}, Lcom/beust/jcommander/ParameterDescription;->isHelp()Z

    move-result v6

    if-nez v6, :cond_8

    .line 204
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/beust/jcommander/Strings;->isStringEmpty(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    const-string v4, "<empty string>"

    goto :goto_2

    :cond_5
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 205
    :goto_2
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Default: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/beust/jcommander/WrappedParameter;->password()Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v4, "********"

    :cond_6
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    if-nez v3, :cond_7

    .line 208
    invoke-static {p2}, Lcom/beust/jcommander/DefaultUsageFormatter;->newLineAndIndent(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 210
    :cond_7
    invoke-static {p2}, Lcom/beust/jcommander/DefaultUsageFormatter;->s(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 212
    :goto_3
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 214
    :cond_8
    invoke-virtual {v0}, Lcom/beust/jcommander/ParameterDescription;->getParameterized()Lcom/beust/jcommander/Parameterized;

    move-result-object v0

    invoke-virtual {v0}, Lcom/beust/jcommander/Parameterized;->getType()Ljava/lang/Class;

    move-result-object v0

    .line 216
    invoke-virtual {v0}, Ljava/lang/Class;->isEnum()Z

    move-result v1

    if-eqz v1, :cond_a

    .line 217
    invoke-static {v0}, Ljava/util/EnumSet;->allOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/EnumSet;->toString()Ljava/lang/String;

    move-result-object v0

    .line 218
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "Possible Values: "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 222
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "Options: "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a

    if-nez v3, :cond_9

    .line 224
    invoke-static {p2}, Lcom/beust/jcommander/DefaultUsageFormatter;->newLineAndIndent(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 226
    :cond_9
    invoke-static {p2}, Lcom/beust/jcommander/DefaultUsageFormatter;->s(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 228
    :goto_4
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 231
    :cond_a
    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    :cond_b
    return-void
.end method

.method public appendCommands(Ljava/lang/StringBuilder;IILjava/lang/String;)V
    .locals 6

    .line 248
    iget-object v0, p0, Lcom/beust/jcommander/DefaultUsageFormatter;->commander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v0}, Lcom/beust/jcommander/JCommander;->getRawCommands()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x1

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 249
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/beust/jcommander/JCommander;

    invoke-virtual {v2}, Lcom/beust/jcommander/JCommander;->getObjects()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 250
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v4, Lcom/beust/jcommander/Parameters;

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v2

    check-cast v2, Lcom/beust/jcommander/Parameters;

    if-eqz v2, :cond_1

    .line 252
    invoke-interface {v2}, Lcom/beust/jcommander/Parameters;->hidden()Z

    move-result v2

    if-nez v2, :cond_0

    :cond_1
    move v1, v3

    goto :goto_0

    :cond_2
    if-eqz v1, :cond_3

    return-void

    .line 259
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  Commands:\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 262
    iget-object v0, p0, Lcom/beust/jcommander/DefaultUsageFormatter;->commander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v0}, Lcom/beust/jcommander/JCommander;->getRawCommands()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 263
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/beust/jcommander/JCommander;

    invoke-virtual {v2}, Lcom/beust/jcommander/JCommander;->getObjects()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 264
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v4, Lcom/beust/jcommander/Parameters;

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v2

    check-cast v2, Lcom/beust/jcommander/Parameters;

    if-eqz v2, :cond_5

    .line 266
    invoke-interface {v2}, Lcom/beust/jcommander/Parameters;->hidden()Z

    move-result v2

    if-nez v2, :cond_4

    .line 267
    :cond_5
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/beust/jcommander/JCommander$ProgramName;

    .line 268
    invoke-virtual {v1}, Lcom/beust/jcommander/JCommander$ProgramName;->getDisplayName()Ljava/lang/String;

    move-result-object v2

    .line 269
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v5, 0x4

    invoke-static {v5}, Lcom/beust/jcommander/DefaultUsageFormatter;->s(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v4, 0x6

    invoke-static {v4}, Lcom/beust/jcommander/DefaultUsageFormatter;->s(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Lcom/beust/jcommander/JCommander$ProgramName;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/beust/jcommander/DefaultUsageFormatter;->getCommandDescription(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-int v5, p2, p3

    .line 270
    invoke-virtual {p0, p1, v5, v2}, Lcom/beust/jcommander/DefaultUsageFormatter;->wrapDescription(Ljava/lang/StringBuilder;ILjava/lang/String;)V

    .line 271
    const-string v2, "\n"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 274
    iget-object v5, p0, Lcom/beust/jcommander/DefaultUsageFormatter;->commander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v1}, Lcom/beust/jcommander/JCommander$ProgramName;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Lcom/beust/jcommander/JCommander;->findCommandByAlias(Ljava/lang/String;)Lcom/beust/jcommander/JCommander;

    move-result-object v1

    .line 275
    invoke-virtual {v1}, Lcom/beust/jcommander/JCommander;->getUsageFormatter()Lcom/beust/jcommander/IUsageFormatter;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v4}, Lcom/beust/jcommander/DefaultUsageFormatter;->s(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, p1, v4}, Lcom/beust/jcommander/IUsageFormatter;->usage(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 276
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_1

    :cond_6
    return-void
.end method

.method public appendMainLine(Ljava/lang/StringBuilder;ZZILjava/lang/String;)V
    .locals 4

    .line 140
    iget-object v0, p0, Lcom/beust/jcommander/DefaultUsageFormatter;->commander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v0}, Lcom/beust/jcommander/JCommander;->getProgramDisplayName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 141
    iget-object v0, p0, Lcom/beust/jcommander/DefaultUsageFormatter;->commander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v0}, Lcom/beust/jcommander/JCommander;->getProgramDisplayName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "<main class>"

    .line 142
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 143
    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "Usage: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_1

    .line 146
    const-string p2, " [options]"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    if-eqz p3, :cond_2

    .line 150
    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " [command] [command options]"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    :cond_2
    iget-object p2, p0, Lcom/beust/jcommander/DefaultUsageFormatter;->commander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {p2}, Lcom/beust/jcommander/JCommander;->getMainParameter()Lcom/beust/jcommander/JCommander$MainParameter;

    move-result-object p2

    if-eqz p2, :cond_3

    iget-object p2, p0, Lcom/beust/jcommander/DefaultUsageFormatter;->commander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {p2}, Lcom/beust/jcommander/JCommander;->getMainParameter()Lcom/beust/jcommander/JCommander$MainParameter;

    move-result-object p2

    invoke-virtual {p2}, Lcom/beust/jcommander/JCommander$MainParameter;->getDescription()Lcom/beust/jcommander/ParameterDescription;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 154
    const-string p2, " "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p3, p0, Lcom/beust/jcommander/DefaultUsageFormatter;->commander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {p3}, Lcom/beust/jcommander/JCommander;->getMainParameter()Lcom/beust/jcommander/JCommander$MainParameter;

    move-result-object p3

    invoke-virtual {p3}, Lcom/beust/jcommander/JCommander$MainParameter;->getDescription()Lcom/beust/jcommander/ParameterDescription;

    move-result-object p3

    invoke-virtual {p3}, Lcom/beust/jcommander/ParameterDescription;->getDescription()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    :cond_3
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p4, p2}, Lcom/beust/jcommander/DefaultUsageFormatter;->wrapDescription(Ljava/lang/StringBuilder;ILjava/lang/String;)V

    .line 157
    const-string p0, "\n"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public getCommandDescription(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 290
    iget-object v0, p0, Lcom/beust/jcommander/DefaultUsageFormatter;->commander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v0, p1}, Lcom/beust/jcommander/JCommander;->findCommandByAlias(Ljava/lang/String;)Lcom/beust/jcommander/JCommander;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 295
    invoke-virtual {v0}, Lcom/beust/jcommander/JCommander;->getObjects()Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    .line 296
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Lcom/beust/jcommander/Parameters;

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object p1

    check-cast p1, Lcom/beust/jcommander/Parameters;

    if-eqz p1, :cond_1

    .line 301
    invoke-interface {p1}, Lcom/beust/jcommander/Parameters;->commandDescription()Ljava/lang/String;

    move-result-object v0

    .line 302
    invoke-interface {p1}, Lcom/beust/jcommander/Parameters;->resourceBundle()Ljava/lang/String;

    move-result-object v1

    .line 304
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 305
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p0

    invoke-static {v1, p0}, Ljava/util/ResourceBundle;->getBundle(Ljava/lang/String;Ljava/util/Locale;)Ljava/util/ResourceBundle;

    move-result-object p0

    goto :goto_0

    .line 307
    :cond_0
    iget-object p0, p0, Lcom/beust/jcommander/DefaultUsageFormatter;->commander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {p0}, Lcom/beust/jcommander/JCommander;->getBundle()Ljava/util/ResourceBundle;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_2

    .line 311
    invoke-interface {p1}, Lcom/beust/jcommander/Parameters;->commandDescriptionKey()Ljava/lang/String;

    move-result-object v1

    .line 313
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 314
    invoke-interface {p1}, Lcom/beust/jcommander/Parameters;->commandDescription()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v1, p1}, Lcom/beust/jcommander/DefaultUsageFormatter;->getI18nString(Ljava/util/ResourceBundle;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :cond_2
    :goto_1
    return-object v0

    .line 293
    :cond_3
    new-instance p0, Lcom/beust/jcommander/ParameterException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Asking description for unknown command: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final usage(Ljava/lang/String;)V
    .locals 1

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 42
    invoke-virtual {p0, p1, v0}, Lcom/beust/jcommander/DefaultUsageFormatter;->usage(Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 43
    iget-object p0, p0, Lcom/beust/jcommander/DefaultUsageFormatter;->commander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {p0}, Lcom/beust/jcommander/JCommander;->getConsole()Lcom/beust/jcommander/internal/Console;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/beust/jcommander/internal/Console;->println(Ljava/lang/String;)V

    return-void
.end method

.method public final usage(Ljava/lang/String;Ljava/lang/StringBuilder;)V
    .locals 1

    .line 50
    const-string v0, ""

    invoke-virtual {p0, p1, p2, v0}, Lcom/beust/jcommander/DefaultUsageFormatter;->usage(Ljava/lang/String;Ljava/lang/StringBuilder;Ljava/lang/String;)V

    return-void
.end method

.method public final usage(Ljava/lang/String;Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .locals 1

    .line 65
    invoke-virtual {p0, p1}, Lcom/beust/jcommander/DefaultUsageFormatter;->getCommandDescription(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 66
    iget-object p0, p0, Lcom/beust/jcommander/DefaultUsageFormatter;->commander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {p0, p1}, Lcom/beust/jcommander/JCommander;->findCommandByAlias(Ljava/lang/String;)Lcom/beust/jcommander/JCommander;

    move-result-object p0

    if-eqz v0, :cond_0

    .line 69
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    const-string p1, "\n"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    :cond_0
    invoke-virtual {p0}, Lcom/beust/jcommander/JCommander;->getUsageFormatter()Lcom/beust/jcommander/IUsageFormatter;

    move-result-object p0

    invoke-interface {p0, p2, p3}, Lcom/beust/jcommander/IUsageFormatter;->usage(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    return-void
.end method

.method public final usage(Ljava/lang/StringBuilder;)V
    .locals 1

    .line 57
    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Lcom/beust/jcommander/DefaultUsageFormatter;->usage(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    return-void
.end method

.method public usage(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .locals 9

    .line 87
    iget-object v0, p0, Lcom/beust/jcommander/DefaultUsageFormatter;->commander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v0}, Lcom/beust/jcommander/JCommander;->getDescriptions()Ljava/util/Map;

    move-result-object v0

    if-nez v0, :cond_0

    .line 88
    iget-object v0, p0, Lcom/beust/jcommander/DefaultUsageFormatter;->commander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v0}, Lcom/beust/jcommander/JCommander;->createDescriptions()V

    .line 90
    :cond_0
    iget-object v0, p0, Lcom/beust/jcommander/DefaultUsageFormatter;->commander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v0}, Lcom/beust/jcommander/JCommander;->getCommands()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    xor-int/lit8 v4, v0, 0x1

    .line 91
    iget-object v1, p0, Lcom/beust/jcommander/DefaultUsageFormatter;->commander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v1}, Lcom/beust/jcommander/JCommander;->getDescriptions()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    xor-int/lit8 v3, v1, 0x1

    .line 95
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v7, 0x6

    add-int/lit8 v8, v1, 0x6

    move-object v1, p0

    move-object v2, p1

    move v5, v8

    move-object v6, p2

    .line 98
    invoke-virtual/range {v1 .. v6}, Lcom/beust/jcommander/DefaultUsageFormatter;->appendMainLine(Ljava/lang/StringBuilder;ZZILjava/lang/String;)V

    .line 102
    invoke-static {}, Lcom/beust/jcommander/internal/Lists;->newArrayList()Ljava/util/List;

    move-result-object v1

    .line 104
    iget-object v2, p0, Lcom/beust/jcommander/DefaultUsageFormatter;->commander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v2}, Lcom/beust/jcommander/JCommander;->getFields()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/beust/jcommander/ParameterDescription;

    .line 105
    invoke-virtual {v4}, Lcom/beust/jcommander/ParameterDescription;->getParameter()Lcom/beust/jcommander/WrappedParameter;

    move-result-object v5

    invoke-virtual {v5}, Lcom/beust/jcommander/WrappedParameter;->hidden()Z

    move-result v5

    if-nez v5, :cond_1

    .line 106
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 108
    invoke-virtual {v4}, Lcom/beust/jcommander/ParameterDescription;->getNames()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, 0x2

    if-le v4, v3, :cond_1

    move v3, v4

    goto :goto_0

    .line 117
    :cond_2
    iget-object v2, p0, Lcom/beust/jcommander/DefaultUsageFormatter;->commander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v2}, Lcom/beust/jcommander/JCommander;->getParameterDescriptionComparator()Ljava/util/Comparator;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 120
    invoke-virtual {p0, p1, v8, p2, v1}, Lcom/beust/jcommander/DefaultUsageFormatter;->appendAllParametersDetails(Ljava/lang/StringBuilder;ILjava/lang/String;Ljava/util/List;)V

    if-nez v0, :cond_3

    .line 124
    invoke-virtual {p0, p1, v8, v7, p2}, Lcom/beust/jcommander/DefaultUsageFormatter;->appendCommands(Ljava/lang/StringBuilder;IILjava/lang/String;)V

    :cond_3
    return-void
.end method

.method public wrapDescription(Ljava/lang/StringBuilder;IILjava/lang/String;)V
    .locals 5

    .line 333
    iget-object p0, p0, Lcom/beust/jcommander/DefaultUsageFormatter;->commander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {p0}, Lcom/beust/jcommander/JCommander;->getColumnSize()I

    move-result p0

    .line 334
    const-string v0, " "

    invoke-virtual {p4, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p4

    const/4 v1, 0x0

    .line 337
    :goto_0
    array-length v2, p4

    if-ge v1, v2, :cond_3

    .line 338
    aget-object v2, p4, v1

    .line 340
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-gt v3, p0, :cond_1

    add-int/lit8 v3, p3, 0x1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v3, v4

    if-gt v3, p0, :cond_0

    goto :goto_1

    .line 349
    :cond_0
    const-string p3, "\n"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-static {p2}, Lcom/beust/jcommander/DefaultUsageFormatter;->s(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 350
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result p3

    add-int/2addr p3, p2

    goto :goto_2

    .line 341
    :cond_1
    :goto_1
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 342
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr p3, v2

    .line 344
    array-length v2, p4

    add-int/lit8 v2, v2, -0x1

    if-eq v1, v2, :cond_2

    .line 345
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_2
    add-int/lit8 p3, p3, 0x1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public wrapDescription(Ljava/lang/StringBuilder;ILjava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 366
    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/beust/jcommander/DefaultUsageFormatter;->wrapDescription(Ljava/lang/StringBuilder;IILjava/lang/String;)V

    return-void
.end method
