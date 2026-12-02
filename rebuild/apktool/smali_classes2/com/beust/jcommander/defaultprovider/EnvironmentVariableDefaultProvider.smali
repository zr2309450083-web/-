.class public final Lcom/beust/jcommander/defaultprovider/EnvironmentVariableDefaultProvider;
.super Ljava/lang/Object;
.source "EnvironmentVariableDefaultProvider.java"

# interfaces
.implements Lcom/beust/jcommander/IDefaultProvider;


# static fields
.field private static final DEFAULT_PREFIXES_PATTERN:Ljava/lang/String; = "-/"

.field private static final DEFAULT_VARIABLE_NAME:Ljava/lang/String; = "JCOMMANDER_OPTS"


# instance fields
.field private final environmentVariableValue:Ljava/lang/String;

.field private final optionPrefixesPattern:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$i4nfVPGsCSTgrSMH27AMUFSleLw(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .locals 2

    .line 55
    const-string v0, "JCOMMANDER_OPTS"

    const-string v1, "-/"

    invoke-direct {p0, v0, v1}, Lcom/beust/jcommander/defaultprovider/EnvironmentVariableDefaultProvider;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 67
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    new-instance v0, Lcom/beust/jcommander/defaultprovider/EnvironmentVariableDefaultProvider$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/beust/jcommander/defaultprovider/EnvironmentVariableDefaultProvider$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {p0, p1, p2, v0}, Lcom/beust/jcommander/defaultprovider/EnvironmentVariableDefaultProvider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/function/Function;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/function/Function;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/function/Function<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    invoke-interface {p3, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lcom/beust/jcommander/defaultprovider/EnvironmentVariableDefaultProvider;->environmentVariableValue:Ljava/lang/String;

    .line 82
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lcom/beust/jcommander/defaultprovider/EnvironmentVariableDefaultProvider;->optionPrefixesPattern:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getDefaultValueFor(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 87
    iget-object v0, p0, Lcom/beust/jcommander/defaultprovider/EnvironmentVariableDefaultProvider;->environmentVariableValue:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 89
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "(?:(?:.*\\s+)|(?:^))("

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 90
    invoke-static {p1}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")\\s*((?:\'[^\']*(?=\'))|(?:\"[^\"]*(?=\"))|(?:[^"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/beust/jcommander/defaultprovider/EnvironmentVariableDefaultProvider;->optionPrefixesPattern:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\\s]+))?.*"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p1

    iget-object p0, p0, Lcom/beust/jcommander/defaultprovider/EnvironmentVariableDefaultProvider;->environmentVariableValue:Ljava/lang/String;

    .line 91
    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 92
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p1

    if-nez p1, :cond_1

    return-object v1

    :cond_1
    const/4 p1, 0x2

    .line 94
    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_2

    .line 96
    const-string p0, "true"

    return-object p0

    :cond_2
    const/4 p1, 0x0

    .line 97
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v0, 0x27

    if-eq p1, v0, :cond_3

    const/16 v0, 0x22

    if-ne p1, v0, :cond_4

    :cond_3
    const/4 p1, 0x1

    .line 99
    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_4
    return-object p0
.end method
