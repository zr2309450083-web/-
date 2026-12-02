.class public Lcom/beust/jcommander/internal/DefaultConsole;
.super Ljava/lang/Object;
.source "DefaultConsole.java"

# interfaces
.implements Lcom/beust/jcommander/internal/Console;


# instance fields
.field private final target:Ljava/io/PrintStream;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    iput-object v0, p0, Lcom/beust/jcommander/internal/DefaultConsole;->target:Ljava/io/PrintStream;

    return-void
.end method

.method public constructor <init>(Ljava/io/PrintStream;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lcom/beust/jcommander/internal/DefaultConsole;->target:Ljava/io/PrintStream;

    return-void
.end method


# virtual methods
.method public print(Ljava/lang/String;)V
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/beust/jcommander/internal/DefaultConsole;->target:Ljava/io/PrintStream;

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    return-void
.end method

.method public println(Ljava/lang/String;)V
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/beust/jcommander/internal/DefaultConsole;->target:Ljava/io/PrintStream;

    invoke-virtual {p0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public readPassword(Z)[C
    .locals 0

    .line 32
    :try_start_0
    new-instance p0, Ljava/io/InputStreamReader;

    sget-object p1, Ljava/lang/System;->in:Ljava/io/InputStream;

    invoke-direct {p0, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 33
    new-instance p1, Ljava/io/BufferedReader;

    invoke-direct {p1, p0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 34
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    .line 35
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 38
    new-instance p1, Lcom/beust/jcommander/ParameterException;

    invoke-direct {p1, p0}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method
