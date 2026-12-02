.class Lcom/beust/jcommander/JCommander$2;
.super Ljava/lang/Object;
.source "JCommander.java"

# interfaces
.implements Lcom/beust/jcommander/IStringConverter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/beust/jcommander/JCommander;->convertValue(Lcom/beust/jcommander/Parameterized;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/beust/jcommander/JCommander;

.field final synthetic val$parameterized:Lcom/beust/jcommander/Parameterized;


# direct methods
.method constructor <init>(Lcom/beust/jcommander/JCommander;Lcom/beust/jcommander/Parameterized;)V
    .locals 0

    .line 1319
    iput-object p1, p0, Lcom/beust/jcommander/JCommander$2;->this$0:Lcom/beust/jcommander/JCommander;

    iput-object p2, p0, Lcom/beust/jcommander/JCommander$2;->val$parameterized:Lcom/beust/jcommander/Parameterized;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public convert(Ljava/lang/String;)Ljava/lang/Object;
    .locals 3

    .line 1322
    iget-object v0, p0, Lcom/beust/jcommander/JCommander$2;->val$parameterized:Lcom/beust/jcommander/Parameterized;

    invoke-virtual {v0}, Lcom/beust/jcommander/Parameterized;->findFieldGenericType()Ljava/lang/reflect/Type;

    move-result-object v0

    .line 1323
    iget-object v1, p0, Lcom/beust/jcommander/JCommander$2;->this$0:Lcom/beust/jcommander/JCommander;

    iget-object p0, p0, Lcom/beust/jcommander/JCommander$2;->val$parameterized:Lcom/beust/jcommander/Parameterized;

    instance-of v2, v0, Ljava/lang/Class;

    if-eqz v2, :cond_0

    check-cast v0, Ljava/lang/Class;

    goto :goto_0

    :cond_0
    const-class v0, Ljava/lang/String;

    :goto_0
    const/4 v2, 0x0

    invoke-virtual {v1, p0, v0, v2, p1}, Lcom/beust/jcommander/JCommander;->convertValue(Lcom/beust/jcommander/Parameterized;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
