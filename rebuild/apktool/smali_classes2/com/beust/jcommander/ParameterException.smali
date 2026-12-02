.class public Lcom/beust/jcommander/ParameterException;
.super Ljava/lang/RuntimeException;
.source "ParameterException.java"


# instance fields
.field private jc:Lcom/beust/jcommander/JCommander;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    return-void
.end method


# virtual methods
.method public getJCommander()Lcom/beust/jcommander/JCommander;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/beust/jcommander/ParameterException;->jc:Lcom/beust/jcommander/JCommander;

    return-object p0
.end method

.method public setJCommander(Lcom/beust/jcommander/JCommander;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/beust/jcommander/ParameterException;->jc:Lcom/beust/jcommander/JCommander;

    return-void
.end method

.method public usage()V
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/beust/jcommander/ParameterException;->jc:Lcom/beust/jcommander/JCommander;

    if-eqz p0, :cond_0

    .line 53
    invoke-virtual {p0}, Lcom/beust/jcommander/JCommander;->usage()V

    :cond_0
    return-void
.end method
