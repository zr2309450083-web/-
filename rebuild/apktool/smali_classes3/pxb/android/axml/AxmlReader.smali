.class public Lpxb/android/axml/AxmlReader;
.super Ljava/lang/Object;
.source "AxmlReader.java"


# static fields
.field public static final EMPTY_VISITOR:Lpxb/android/axml/NodeVisitor;


# instance fields
.field final parser:Lpxb/android/axml/AxmlParser;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 35
    new-instance v0, Lpxb/android/axml/AxmlReader$1;

    invoke-direct {v0}, Lpxb/android/axml/AxmlReader$1;-><init>()V

    sput-object v0, Lpxb/android/axml/AxmlReader;->EMPTY_VISITOR:Lpxb/android/axml/NodeVisitor;

    return-void
.end method

.method public constructor <init>([B)V
    .locals 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Lpxb/android/axml/AxmlParser;

    invoke-direct {v0, p1}, Lpxb/android/axml/AxmlParser;-><init>([B)V

    iput-object v0, p0, Lpxb/android/axml/AxmlReader;->parser:Lpxb/android/axml/AxmlParser;

    return-void
.end method


# virtual methods
.method public accept(Lpxb/android/axml/AxmlVisitor;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    move-object v1, p1

    .line 54
    :cond_0
    :goto_0
    :pswitch_0
    iget-object v2, p0, Lpxb/android/axml/AxmlReader;->parser:Lpxb/android/axml/AxmlParser;

    invoke-virtual {v2}, Lpxb/android/axml/AxmlParser;->next()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    .line 88
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "AxmlReader: Unsupported tag: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0

    :pswitch_1
    return-void

    .line 83
    :pswitch_2
    iget-object v2, p0, Lpxb/android/axml/AxmlReader;->parser:Lpxb/android/axml/AxmlParser;

    invoke-virtual {v2}, Lpxb/android/axml/AxmlParser;->getLineNumber()I

    move-result v2

    iget-object v3, p0, Lpxb/android/axml/AxmlReader;->parser:Lpxb/android/axml/AxmlParser;

    invoke-virtual {v3}, Lpxb/android/axml/AxmlParser;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lpxb/android/axml/NodeVisitor;->text(ILjava/lang/String;)V

    goto :goto_0

    .line 78
    :pswitch_3
    iget-object v2, p0, Lpxb/android/axml/AxmlReader;->parser:Lpxb/android/axml/AxmlParser;

    invoke-virtual {v2}, Lpxb/android/axml/AxmlParser;->getNamespacePrefix()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lpxb/android/axml/AxmlReader;->parser:Lpxb/android/axml/AxmlParser;

    invoke-virtual {v3}, Lpxb/android/axml/AxmlParser;->getNamespaceUri()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lpxb/android/axml/AxmlReader;->parser:Lpxb/android/axml/AxmlParser;

    invoke-virtual {v4}, Lpxb/android/axml/AxmlParser;->getLineNumber()I

    move-result v4

    invoke-virtual {p1, v2, v3, v4}, Lpxb/android/axml/AxmlVisitor;->ns(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_0

    .line 74
    :pswitch_4
    invoke-virtual {v1}, Lpxb/android/axml/NodeVisitor;->end()V

    .line 75
    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lpxb/android/axml/NodeVisitor;

    goto :goto_0

    .line 59
    :pswitch_5
    invoke-virtual {v0, v1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    iget-object v2, p0, Lpxb/android/axml/AxmlReader;->parser:Lpxb/android/axml/AxmlParser;

    invoke-virtual {v2}, Lpxb/android/axml/AxmlParser;->getNamespaceUri()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lpxb/android/axml/AxmlReader;->parser:Lpxb/android/axml/AxmlParser;

    invoke-virtual {v3}, Lpxb/android/axml/AxmlParser;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lpxb/android/axml/NodeVisitor;->child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 62
    sget-object v2, Lpxb/android/axml/AxmlReader;->EMPTY_VISITOR:Lpxb/android/axml/NodeVisitor;

    if-eq v1, v2, :cond_0

    .line 63
    iget-object v2, p0, Lpxb/android/axml/AxmlReader;->parser:Lpxb/android/axml/AxmlParser;

    invoke-virtual {v2}, Lpxb/android/axml/AxmlParser;->getLineNumber()I

    move-result v2

    invoke-virtual {v1, v2}, Lpxb/android/axml/NodeVisitor;->line(I)V

    const/4 v2, 0x0

    .line 64
    :goto_1
    iget-object v3, p0, Lpxb/android/axml/AxmlReader;->parser:Lpxb/android/axml/AxmlParser;

    invoke-virtual {v3}, Lpxb/android/axml/AxmlParser;->getAttrCount()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 65
    iget-object v3, p0, Lpxb/android/axml/AxmlReader;->parser:Lpxb/android/axml/AxmlParser;

    invoke-virtual {v3, v2}, Lpxb/android/axml/AxmlParser;->getAttrNs(I)Ljava/lang/String;

    move-result-object v5

    iget-object v3, p0, Lpxb/android/axml/AxmlReader;->parser:Lpxb/android/axml/AxmlParser;

    invoke-virtual {v3, v2}, Lpxb/android/axml/AxmlParser;->getAttrName(I)Ljava/lang/String;

    move-result-object v6

    iget-object v3, p0, Lpxb/android/axml/AxmlReader;->parser:Lpxb/android/axml/AxmlParser;

    invoke-virtual {v3, v2}, Lpxb/android/axml/AxmlParser;->getAttrResId(I)I

    move-result v7

    iget-object v3, p0, Lpxb/android/axml/AxmlReader;->parser:Lpxb/android/axml/AxmlParser;

    .line 66
    invoke-virtual {v3, v2}, Lpxb/android/axml/AxmlParser;->getAttrType(I)I

    move-result v8

    iget-object v3, p0, Lpxb/android/axml/AxmlReader;->parser:Lpxb/android/axml/AxmlParser;

    invoke-virtual {v3, v2}, Lpxb/android/axml/AxmlParser;->getAttrValue(I)Ljava/lang/Object;

    move-result-object v9

    move-object v4, v1

    .line 65
    invoke-virtual/range {v4 .. v9}, Lpxb/android/axml/NodeVisitor;->attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 70
    :cond_1
    sget-object v1, Lpxb/android/axml/AxmlReader;->EMPTY_VISITOR:Lpxb/android/axml/NodeVisitor;

    goto/16 :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
