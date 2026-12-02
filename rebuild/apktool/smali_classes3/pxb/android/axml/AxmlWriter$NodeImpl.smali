.class Lpxb/android/axml/AxmlWriter$NodeImpl;
.super Lpxb/android/axml/NodeVisitor;
.source "AxmlWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lpxb/android/axml/AxmlWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "NodeImpl"
.end annotation


# instance fields
.field private attrs:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lpxb/android/axml/AxmlWriter$Attr;",
            ">;"
        }
    .end annotation
.end field

.field private children:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lpxb/android/axml/AxmlWriter$NodeImpl;",
            ">;"
        }
    .end annotation
.end field

.field clz:Lpxb/android/axml/AxmlWriter$Attr;

.field id:Lpxb/android/axml/AxmlWriter$Attr;

.field private line:I

.field private name:Lpxb/android/StringItem;

.field private ns:Lpxb/android/StringItem;

.field style:Lpxb/android/axml/AxmlWriter$Attr;

.field private text:Lpxb/android/StringItem;

.field private textLineNumber:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x0

    .line 127
    invoke-direct {p0, v0}, Lpxb/android/axml/NodeVisitor;-><init>(Lpxb/android/axml/NodeVisitor;)V

    .line 115
    new-instance v1, Ljava/util/TreeSet;

    sget-object v2, Lpxb/android/axml/AxmlWriter;->ATTR_CMP:Ljava/util/Comparator;

    invoke-direct {v1, v2}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    iput-object v1, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->attrs:Ljava/util/Set;

    .line 116
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->children:Ljava/util/List;

    if-nez p1, :cond_0

    move-object v1, v0

    goto :goto_0

    .line 128
    :cond_0
    new-instance v1, Lpxb/android/StringItem;

    invoke-direct {v1, p1}, Lpxb/android/StringItem;-><init>(Ljava/lang/String;)V

    :goto_0
    iput-object v1, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->ns:Lpxb/android/StringItem;

    if-nez p2, :cond_1

    goto :goto_1

    .line 129
    :cond_1
    new-instance v0, Lpxb/android/StringItem;

    invoke-direct {v0, p2}, Lpxb/android/StringItem;-><init>(Ljava/lang/String;)V

    :goto_1
    iput-object v0, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->name:Lpxb/android/StringItem;

    return-void
.end method


# virtual methods
.method public attr(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)V
    .locals 3

    if-eqz p2, :cond_7

    .line 137
    new-instance v0, Lpxb/android/axml/AxmlWriter$Attr;

    const/4 v1, 0x0

    if-nez p1, :cond_0

    move-object v2, v1

    goto :goto_0

    :cond_0
    new-instance v2, Lpxb/android/StringItem;

    invoke-direct {v2, p1}, Lpxb/android/StringItem;-><init>(Ljava/lang/String;)V

    :goto_0
    new-instance p1, Lpxb/android/StringItem;

    invoke-direct {p1, p2}, Lpxb/android/StringItem;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v2, p1, p3}, Lpxb/android/axml/AxmlWriter$Attr;-><init>(Lpxb/android/StringItem;Lpxb/android/StringItem;I)V

    .line 138
    iput p4, v0, Lpxb/android/axml/AxmlWriter$Attr;->type:I

    .line 140
    instance-of p1, p5, Lpxb/android/axml/ValueWrapper;

    const/4 p2, 0x3

    if-eqz p1, :cond_5

    .line 141
    check-cast p5, Lpxb/android/axml/ValueWrapper;

    .line 142
    iget-object p1, p5, Lpxb/android/axml/ValueWrapper;->raw:Ljava/lang/String;

    if-eqz p1, :cond_1

    .line 143
    new-instance p1, Lpxb/android/StringItem;

    iget-object p3, p5, Lpxb/android/axml/ValueWrapper;->raw:Ljava/lang/String;

    invoke-direct {p1, p3}, Lpxb/android/StringItem;-><init>(Ljava/lang/String;)V

    iput-object p1, v0, Lpxb/android/axml/AxmlWriter$Attr;->raw:Lpxb/android/StringItem;

    .line 145
    :cond_1
    iget p1, p5, Lpxb/android/axml/ValueWrapper;->ref:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v0, Lpxb/android/axml/AxmlWriter$Attr;->value:Ljava/lang/Object;

    .line 146
    iget p1, p5, Lpxb/android/axml/ValueWrapper;->type:I

    const/4 p3, 0x1

    if-eq p1, p3, :cond_4

    const/4 p3, 0x2

    if-eq p1, p3, :cond_3

    if-eq p1, p2, :cond_2

    goto :goto_1

    .line 148
    :cond_2
    iput-object v0, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->clz:Lpxb/android/axml/AxmlWriter$Attr;

    goto :goto_1

    .line 154
    :cond_3
    iput-object v0, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->style:Lpxb/android/axml/AxmlWriter$Attr;

    goto :goto_1

    .line 151
    :cond_4
    iput-object v0, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->id:Lpxb/android/axml/AxmlWriter$Attr;

    goto :goto_1

    :cond_5
    if-ne p4, p2, :cond_6

    .line 158
    new-instance p1, Lpxb/android/StringItem;

    check-cast p5, Ljava/lang/String;

    invoke-direct {p1, p5}, Lpxb/android/StringItem;-><init>(Ljava/lang/String;)V

    .line 159
    iput-object p1, v0, Lpxb/android/axml/AxmlWriter$Attr;->raw:Lpxb/android/StringItem;

    .line 160
    iput-object p1, v0, Lpxb/android/axml/AxmlWriter$Attr;->value:Ljava/lang/Object;

    goto :goto_1

    .line 163
    :cond_6
    iput-object v1, v0, Lpxb/android/axml/AxmlWriter$Attr;->raw:Lpxb/android/StringItem;

    .line 164
    iput-object p5, v0, Lpxb/android/axml/AxmlWriter$Attr;->value:Ljava/lang/Object;

    .line 167
    :goto_1
    iget-object p0, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->attrs:Ljava/util/Set;

    invoke-interface {p0, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void

    .line 135
    :cond_7
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "name can\'t be null"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;
    .locals 1

    .line 172
    new-instance v0, Lpxb/android/axml/AxmlWriter$NodeImpl;

    invoke-direct {v0, p1, p2}, Lpxb/android/axml/AxmlWriter$NodeImpl;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 173
    iget-object p0, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->children:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public end()V
    .locals 0

    return-void
.end method

.method public line(I)V
    .locals 0

    .line 183
    iput p1, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->line:I

    return-void
.end method

.method public prepare(Lpxb/android/axml/AxmlWriter;)I
    .locals 4

    .line 187
    iget-object v0, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->ns:Lpxb/android/StringItem;

    invoke-virtual {p1, v0}, Lpxb/android/axml/AxmlWriter;->updateNs(Lpxb/android/StringItem;)Lpxb/android/StringItem;

    move-result-object v0

    iput-object v0, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->ns:Lpxb/android/StringItem;

    .line 188
    iget-object v0, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->name:Lpxb/android/StringItem;

    invoke-virtual {p1, v0}, Lpxb/android/axml/AxmlWriter;->update(Lpxb/android/StringItem;)Lpxb/android/StringItem;

    move-result-object v0

    iput-object v0, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->name:Lpxb/android/StringItem;

    .line 191
    iget-object v0, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->attrs:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lpxb/android/axml/AxmlWriter$Attr;

    add-int/lit8 v3, v1, 0x1

    .line 192
    iput v1, v2, Lpxb/android/axml/AxmlWriter$Attr;->index:I

    .line 193
    invoke-virtual {v2, p1}, Lpxb/android/axml/AxmlWriter$Attr;->prepare(Lpxb/android/axml/AxmlWriter;)V

    move v1, v3

    goto :goto_0

    .line 196
    :cond_0
    iget-object v0, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->text:Lpxb/android/StringItem;

    invoke-virtual {p1, v0}, Lpxb/android/axml/AxmlWriter;->update(Lpxb/android/StringItem;)Lpxb/android/StringItem;

    move-result-object v0

    iput-object v0, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->text:Lpxb/android/StringItem;

    .line 197
    iget-object v0, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->attrs:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x14

    add-int/lit8 v0, v0, 0x3c

    .line 199
    iget-object v1, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->children:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lpxb/android/axml/AxmlWriter$NodeImpl;

    .line 200
    invoke-virtual {v2, p1}, Lpxb/android/axml/AxmlWriter$NodeImpl;->prepare(Lpxb/android/axml/AxmlWriter;)I

    move-result v2

    add-int/2addr v0, v2

    goto :goto_1

    .line 202
    :cond_1
    iget-object p0, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->text:Lpxb/android/StringItem;

    if-eqz p0, :cond_2

    add-int/lit8 v0, v0, 0x1c

    :cond_2
    return v0
.end method

.method public text(ILjava/lang/String;)V
    .locals 1

    .line 210
    new-instance v0, Lpxb/android/StringItem;

    invoke-direct {v0, p2}, Lpxb/android/StringItem;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->text:Lpxb/android/StringItem;

    .line 211
    iput p1, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->textLineNumber:I

    return-void
.end method

.method write(Ljava/nio/ByteBuffer;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const v0, 0x100102

    .line 216
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 217
    iget-object v0, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->attrs:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x14

    add-int/lit8 v0, v0, 0x24

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 218
    iget v0, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->line:I

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/4 v0, -0x1

    .line 219
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 220
    iget-object v1, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->ns:Lpxb/android/StringItem;

    if-eqz v1, :cond_0

    iget v1, v1, Lpxb/android/StringItem;->index:I

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 221
    iget-object v1, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->name:Lpxb/android/StringItem;

    iget v1, v1, Lpxb/android/StringItem;->index:I

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const v1, 0x140014

    .line 222
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 223
    iget-object v1, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->attrs:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    int-to-short v1, v1

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 224
    iget-object v1, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->id:Lpxb/android/axml/AxmlWriter$Attr;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    iget v1, v1, Lpxb/android/axml/AxmlWriter$Attr;->index:I

    add-int/lit8 v1, v1, 0x1

    :goto_1
    int-to-short v1, v1

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 225
    iget-object v1, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->clz:Lpxb/android/axml/AxmlWriter$Attr;

    if-nez v1, :cond_2

    move v1, v2

    goto :goto_2

    :cond_2
    iget v1, v1, Lpxb/android/axml/AxmlWriter$Attr;->index:I

    add-int/lit8 v1, v1, 0x1

    :goto_2
    int-to-short v1, v1

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 226
    iget-object v1, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->style:Lpxb/android/axml/AxmlWriter$Attr;

    if-nez v1, :cond_3

    move v1, v2

    goto :goto_3

    :cond_3
    iget v1, v1, Lpxb/android/axml/AxmlWriter$Attr;->index:I

    add-int/lit8 v1, v1, 0x1

    :goto_3
    int-to-short v1, v1

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 227
    iget-object v1, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->attrs:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/16 v4, 0x18

    const/16 v5, 0x8

    if-eqz v3, :cond_d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lpxb/android/axml/AxmlWriter$Attr;

    .line 228
    iget-object v6, v3, Lpxb/android/axml/AxmlWriter$Attr;->ns:Lpxb/android/StringItem;

    if-nez v6, :cond_5

    move v6, v0

    goto :goto_5

    :cond_5
    iget-object v6, v3, Lpxb/android/axml/AxmlWriter$Attr;->ns:Lpxb/android/StringItem;

    iget v6, v6, Lpxb/android/StringItem;->index:I

    :goto_5
    invoke-virtual {p1, v6}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 229
    iget-object v6, v3, Lpxb/android/axml/AxmlWriter$Attr;->name:Lpxb/android/StringItem;

    iget v6, v6, Lpxb/android/StringItem;->index:I

    invoke-virtual {p1, v6}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 230
    iget-object v6, v3, Lpxb/android/axml/AxmlWriter$Attr;->raw:Lpxb/android/StringItem;

    if-eqz v6, :cond_6

    iget-object v6, v3, Lpxb/android/axml/AxmlWriter$Attr;->raw:Lpxb/android/StringItem;

    iget v6, v6, Lpxb/android/StringItem;->index:I

    goto :goto_6

    :cond_6
    move v6, v0

    :goto_6
    invoke-virtual {p1, v6}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 231
    iget v6, v3, Lpxb/android/axml/AxmlWriter$Attr;->type:I

    shl-int/lit8 v4, v6, 0x18

    or-int/2addr v4, v5

    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 232
    iget-object v4, v3, Lpxb/android/axml/AxmlWriter$Attr;->value:Ljava/lang/Object;

    .line 233
    instance-of v5, v4, Lpxb/android/StringItem;

    if-eqz v5, :cond_7

    .line 234
    iget-object v3, v3, Lpxb/android/axml/AxmlWriter$Attr;->value:Ljava/lang/Object;

    check-cast v3, Lpxb/android/StringItem;

    iget v3, v3, Lpxb/android/StringItem;->index:I

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    goto :goto_4

    .line 235
    :cond_7
    instance-of v5, v4, Ljava/lang/Boolean;

    if-eqz v5, :cond_9

    .line 236
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v3, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    move v3, v0

    goto :goto_7

    :cond_8
    move v3, v2

    :goto_7
    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    goto :goto_4

    .line 238
    :cond_9
    iget-object v4, v3, Lpxb/android/axml/AxmlWriter$Attr;->value:Ljava/lang/Object;

    instance-of v4, v4, Ljava/lang/Integer;

    if-eqz v4, :cond_a

    .line 239
    iget-object v3, v3, Lpxb/android/axml/AxmlWriter$Attr;->value:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    goto :goto_4

    .line 240
    :cond_a
    iget-object v4, v3, Lpxb/android/axml/AxmlWriter$Attr;->value:Ljava/lang/Object;

    instance-of v4, v4, Ljava/lang/String;

    if-eqz v4, :cond_4

    .line 241
    iget-object v4, v3, Lpxb/android/axml/AxmlWriter$Attr;->value:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    const-string v5, "true"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_b

    .line 242
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    goto/16 :goto_4

    .line 243
    :cond_b
    iget-object v4, v3, Lpxb/android/axml/AxmlWriter$Attr;->value:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    const-string v5, "false"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_c

    .line 244
    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    goto/16 :goto_4

    .line 247
    :cond_c
    :try_start_0
    iget-object v3, v3, Lpxb/android/axml/AxmlWriter$Attr;->value:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_4

    :catch_0
    move-exception v3

    .line 249
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_4

    .line 256
    :cond_d
    iget-object v1, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->text:Lpxb/android/StringItem;

    if-eqz v1, :cond_e

    const v1, 0x100104

    .line 257
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/16 v1, 0x1c

    .line 258
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 259
    iget v1, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->textLineNumber:I

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 260
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 261
    iget-object v1, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->text:Lpxb/android/StringItem;

    iget v1, v1, Lpxb/android/StringItem;->index:I

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 262
    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 263
    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 267
    :cond_e
    iget-object v1, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->children:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lpxb/android/axml/AxmlWriter$NodeImpl;

    .line 268
    invoke-virtual {v2, p1}, Lpxb/android/axml/AxmlWriter$NodeImpl;->write(Ljava/nio/ByteBuffer;)V

    goto :goto_8

    :cond_f
    const v1, 0x100103

    .line 272
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 273
    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 274
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 275
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 276
    iget-object v1, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->ns:Lpxb/android/StringItem;

    if-eqz v1, :cond_10

    iget v0, v1, Lpxb/android/StringItem;->index:I

    :cond_10
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 277
    iget-object p0, p0, Lpxb/android/axml/AxmlWriter$NodeImpl;->name:Lpxb/android/StringItem;

    iget p0, p0, Lpxb/android/StringItem;->index:I

    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    return-void
.end method
