.class public Lcom/beust/jcommander/MissingCommandException;
.super Lcom/beust/jcommander/ParameterException;
.source "MissingCommandException.java"


# instance fields
.field private final unknownCommand:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 35
    invoke-direct {p0, p1, v0}, Lcom/beust/jcommander/MissingCommandException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 39
    invoke-direct {p0, p1}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/String;)V

    .line 40
    iput-object p2, p0, Lcom/beust/jcommander/MissingCommandException;->unknownCommand:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getUnknownCommand()Ljava/lang/String;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/beust/jcommander/MissingCommandException;->unknownCommand:Ljava/lang/String;

    return-object p0
.end method
