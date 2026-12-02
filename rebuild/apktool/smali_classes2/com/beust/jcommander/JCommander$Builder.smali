.class public Lcom/beust/jcommander/JCommander$Builder;
.super Ljava/lang/Object;
.source "JCommander.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/beust/jcommander/JCommander;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private args:[Ljava/lang/String;

.field private jCommander:Lcom/beust/jcommander/JCommander;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1075
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1072
    new-instance v0, Lcom/beust/jcommander/JCommander;

    invoke-direct {v0}, Lcom/beust/jcommander/JCommander;-><init>()V

    iput-object v0, p0, Lcom/beust/jcommander/JCommander$Builder;->jCommander:Lcom/beust/jcommander/JCommander;

    const/4 v0, 0x0

    .line 1073
    iput-object v0, p0, Lcom/beust/jcommander/JCommander$Builder;->args:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public acceptUnknownOptions(Z)Lcom/beust/jcommander/JCommander$Builder;
    .locals 1

    .line 1162
    iget-object v0, p0, Lcom/beust/jcommander/JCommander$Builder;->jCommander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v0, p1}, Lcom/beust/jcommander/JCommander;->setAcceptUnknownOptions(Z)V

    return-object p0
.end method

.method public addCommand(Ljava/lang/Object;)Lcom/beust/jcommander/JCommander$Builder;
    .locals 1

    .line 1182
    iget-object v0, p0, Lcom/beust/jcommander/JCommander$Builder;->jCommander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v0, p1}, Lcom/beust/jcommander/JCommander;->addCommand(Ljava/lang/Object;)V

    return-object p0
.end method

.method public varargs addCommand(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/String;)Lcom/beust/jcommander/JCommander$Builder;
    .locals 1

    .line 1187
    iget-object v0, p0, Lcom/beust/jcommander/JCommander$Builder;->jCommander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v0, p1, p2, p3}, Lcom/beust/jcommander/JCommander;->addCommand(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/String;)V

    return-object p0
.end method

.method public addConverterFactory(Lcom/beust/jcommander/IStringConverterFactory;)Lcom/beust/jcommander/JCommander$Builder;
    .locals 1

    .line 1147
    iget-object v0, p0, Lcom/beust/jcommander/JCommander$Builder;->jCommander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v0, p1}, Lcom/beust/jcommander/JCommander;->addConverterFactory(Lcom/beust/jcommander/IStringConverterFactory;)V

    return-object p0
.end method

.method public addConverterInstanceFactory(Lcom/beust/jcommander/IStringConverterInstanceFactory;)Lcom/beust/jcommander/JCommander$Builder;
    .locals 1

    .line 1177
    iget-object v0, p0, Lcom/beust/jcommander/JCommander$Builder;->jCommander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v0, p1}, Lcom/beust/jcommander/JCommander;->addConverterInstanceFactory(Lcom/beust/jcommander/IStringConverterInstanceFactory;)V

    return-object p0
.end method

.method public addObject(Ljava/lang/Object;)Lcom/beust/jcommander/JCommander$Builder;
    .locals 1

    .line 1087
    iget-object v0, p0, Lcom/beust/jcommander/JCommander$Builder;->jCommander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v0, p1}, Lcom/beust/jcommander/JCommander;->addObject(Ljava/lang/Object;)V

    return-object p0
.end method

.method public allowAbbreviatedOptions(Z)Lcom/beust/jcommander/JCommander$Builder;
    .locals 1

    .line 1157
    iget-object v0, p0, Lcom/beust/jcommander/JCommander$Builder;->jCommander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v0, p1}, Lcom/beust/jcommander/JCommander;->setAllowAbbreviatedOptions(Z)V

    return-object p0
.end method

.method public allowParameterOverwriting(Z)Lcom/beust/jcommander/JCommander$Builder;
    .locals 1

    .line 1167
    iget-object v0, p0, Lcom/beust/jcommander/JCommander$Builder;->jCommander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v0, p1}, Lcom/beust/jcommander/JCommander;->setAllowParameterOverwriting(Z)V

    return-object p0
.end method

.method public args([Ljava/lang/String;)Lcom/beust/jcommander/JCommander$Builder;
    .locals 0

    .line 1101
    iput-object p1, p0, Lcom/beust/jcommander/JCommander$Builder;->args:[Ljava/lang/String;

    return-object p0
.end method

.method public atFileCharset(Ljava/nio/charset/Charset;)Lcom/beust/jcommander/JCommander$Builder;
    .locals 1

    .line 1172
    iget-object v0, p0, Lcom/beust/jcommander/JCommander$Builder;->jCommander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v0, p1}, Lcom/beust/jcommander/JCommander;->setAtFileCharset(Ljava/nio/charset/Charset;)V

    return-object p0
.end method

.method public build()Lcom/beust/jcommander/JCommander;
    .locals 2

    .line 1197
    iget-object v0, p0, Lcom/beust/jcommander/JCommander$Builder;->args:[Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1198
    iget-object v1, p0, Lcom/beust/jcommander/JCommander$Builder;->jCommander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v1, v0}, Lcom/beust/jcommander/JCommander;->parse([Ljava/lang/String;)V

    .line 1200
    :cond_0
    iget-object p0, p0, Lcom/beust/jcommander/JCommander$Builder;->jCommander:Lcom/beust/jcommander/JCommander;

    return-object p0
.end method

.method public columnSize(I)Lcom/beust/jcommander/JCommander$Builder;
    .locals 1

    .line 1130
    iget-object v0, p0, Lcom/beust/jcommander/JCommander$Builder;->jCommander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v0, p1}, Lcom/beust/jcommander/JCommander;->setColumnSize(I)V

    return-object p0
.end method

.method public console(Lcom/beust/jcommander/internal/Console;)Lcom/beust/jcommander/JCommander$Builder;
    .locals 1

    .line 1106
    iget-object v0, p0, Lcom/beust/jcommander/JCommander$Builder;->jCommander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v0, p1}, Lcom/beust/jcommander/JCommander;->setConsole(Lcom/beust/jcommander/internal/Console;)V

    return-object p0
.end method

.method public defaultProvider(Lcom/beust/jcommander/IDefaultProvider;)Lcom/beust/jcommander/JCommander$Builder;
    .locals 1

    .line 1138
    iget-object v0, p0, Lcom/beust/jcommander/JCommander$Builder;->jCommander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v0, p1}, Lcom/beust/jcommander/JCommander;->setDefaultProvider(Lcom/beust/jcommander/IDefaultProvider;)V

    return-object p0
.end method

.method public expandAtSign(Ljava/lang/Boolean;)Lcom/beust/jcommander/JCommander$Builder;
    .locals 1

    .line 1117
    iget-object v0, p0, Lcom/beust/jcommander/JCommander$Builder;->jCommander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/beust/jcommander/JCommander;->setExpandAtSign(Z)V

    return-object p0
.end method

.method public programName(Ljava/lang/String;)Lcom/beust/jcommander/JCommander$Builder;
    .locals 1

    .line 1125
    iget-object v0, p0, Lcom/beust/jcommander/JCommander$Builder;->jCommander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v0, p1}, Lcom/beust/jcommander/JCommander;->setProgramName(Ljava/lang/String;)V

    return-object p0
.end method

.method public resourceBundle(Ljava/util/ResourceBundle;)Lcom/beust/jcommander/JCommander$Builder;
    .locals 1

    .line 1096
    iget-object v0, p0, Lcom/beust/jcommander/JCommander$Builder;->jCommander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v0, p1}, Lcom/beust/jcommander/JCommander;->setDescriptionsBundle(Ljava/util/ResourceBundle;)V

    return-object p0
.end method

.method public usageFormatter(Lcom/beust/jcommander/IUsageFormatter;)Lcom/beust/jcommander/JCommander$Builder;
    .locals 1

    .line 1192
    iget-object v0, p0, Lcom/beust/jcommander/JCommander$Builder;->jCommander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v0, p1}, Lcom/beust/jcommander/JCommander;->setUsageFormatter(Lcom/beust/jcommander/IUsageFormatter;)V

    return-object p0
.end method

.method public verbose(I)Lcom/beust/jcommander/JCommander$Builder;
    .locals 1

    .line 1152
    iget-object v0, p0, Lcom/beust/jcommander/JCommander$Builder;->jCommander:Lcom/beust/jcommander/JCommander;

    invoke-virtual {v0, p1}, Lcom/beust/jcommander/JCommander;->setVerbose(I)V

    return-object p0
.end method
