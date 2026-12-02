.class public Lpxb/android/axml/AxmlParser;
.super Ljava/lang/Object;
.source "AxmlParser.java"

# interfaces
.implements Lpxb/android/ResConst;


# static fields
.field public static final END_FILE:I = 0x7

.field public static final END_NS:I = 0x5

.field public static final END_TAG:I = 0x3

.field public static final START_FILE:I = 0x1

.field public static final START_NS:I = 0x4

.field public static final START_TAG:I = 0x2

.field public static final TEXT:I = 0x6


# instance fields
.field private attributeCount:I

.field private attrs:Ljava/nio/IntBuffer;

.field private classAttribute:I

.field private fileSize:I

.field private idAttribute:I

.field private in:Ljava/nio/ByteBuffer;

.field private lineNumber:I

.field private nameIdx:I

.field private nsIdx:I

.field private prefixIdx:I

.field private resourceIds:[I

.field private strings:[Ljava/lang/String;

.field private styleAttribute:I

.field private textIdx:I


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 1

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 56
    iput v0, p0, Lpxb/android/axml/AxmlParser;->fileSize:I

    .line 79
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    return-void
.end method

.method public constructor <init>([B)V
    .locals 0

    .line 74
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-direct {p0, p1}, Lpxb/android/axml/AxmlParser;-><init>(Ljava/nio/ByteBuffer;)V

    return-void
.end method


# virtual methods
.method public getAttrCount()I
    .locals 0

    .line 83
    iget p0, p0, Lpxb/android/axml/AxmlParser;->attributeCount:I

    return p0
.end method

.method public getAttrName(I)Ljava/lang/String;
    .locals 1

    .line 91
    iget-object v0, p0, Lpxb/android/axml/AxmlParser;->attrs:Ljava/nio/IntBuffer;

    mul-int/lit8 p1, p1, 0x5

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Ljava/nio/IntBuffer;->get(I)I

    move-result p1

    .line 92
    iget-object p0, p0, Lpxb/android/axml/AxmlParser;->strings:[Ljava/lang/String;

    aget-object p0, p0, p1

    return-object p0
.end method

.method public getAttrNs(I)Ljava/lang/String;
    .locals 1

    .line 97
    iget-object v0, p0, Lpxb/android/axml/AxmlParser;->attrs:Ljava/nio/IntBuffer;

    mul-int/lit8 p1, p1, 0x5

    invoke-virtual {v0, p1}, Ljava/nio/IntBuffer;->get(I)I

    move-result p1

    if-ltz p1, :cond_0

    .line 98
    iget-object p0, p0, Lpxb/android/axml/AxmlParser;->strings:[Ljava/lang/String;

    aget-object p0, p0, p1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method getAttrRawString(I)Ljava/lang/String;
    .locals 1

    .line 102
    iget-object v0, p0, Lpxb/android/axml/AxmlParser;->attrs:Ljava/nio/IntBuffer;

    mul-int/lit8 p1, p1, 0x5

    add-int/lit8 p1, p1, 0x2

    invoke-virtual {v0, p1}, Ljava/nio/IntBuffer;->get(I)I

    move-result p1

    if-ltz p1, :cond_0

    .line 104
    iget-object p0, p0, Lpxb/android/axml/AxmlParser;->strings:[Ljava/lang/String;

    aget-object p0, p0, p1

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getAttrResId(I)I
    .locals 1

    .line 110
    iget-object v0, p0, Lpxb/android/axml/AxmlParser;->resourceIds:[I

    if-eqz v0, :cond_0

    .line 111
    iget-object v0, p0, Lpxb/android/axml/AxmlParser;->attrs:Ljava/nio/IntBuffer;

    mul-int/lit8 p1, p1, 0x5

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Ljava/nio/IntBuffer;->get(I)I

    move-result p1

    if-ltz p1, :cond_0

    .line 112
    iget-object p0, p0, Lpxb/android/axml/AxmlParser;->resourceIds:[I

    array-length v0, p0

    if-ge p1, v0, :cond_0

    .line 113
    aget p0, p0, p1

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public getAttrType(I)I
    .locals 0

    .line 120
    iget-object p0, p0, Lpxb/android/axml/AxmlParser;->attrs:Ljava/nio/IntBuffer;

    mul-int/lit8 p1, p1, 0x5

    add-int/lit8 p1, p1, 0x3

    invoke-virtual {p0, p1}, Ljava/nio/IntBuffer;->get(I)I

    move-result p0

    shr-int/lit8 p0, p0, 0x18

    return p0
.end method

.method public getAttrValue(I)Ljava/lang/Object;
    .locals 3

    .line 124
    iget-object v0, p0, Lpxb/android/axml/AxmlParser;->attrs:Ljava/nio/IntBuffer;

    mul-int/lit8 v1, p1, 0x5

    add-int/lit8 v1, v1, 0x4

    invoke-virtual {v0, v1}, Ljava/nio/IntBuffer;->get(I)I

    move-result v0

    .line 126
    invoke-virtual {p0, p1}, Lpxb/android/axml/AxmlParser;->getAttrType(I)I

    move-result v1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_6

    const/16 v2, 0x10

    if-eq v1, v2, :cond_5

    const/16 v2, 0x12

    if-eq v1, v2, :cond_3

    .line 135
    iget v1, p0, Lpxb/android/axml/AxmlParser;->idAttribute:I

    if-ne p1, v1, :cond_0

    .line 136
    invoke-virtual {p0, p1}, Lpxb/android/axml/AxmlParser;->getAttrRawString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lpxb/android/axml/ValueWrapper;->wrapId(ILjava/lang/String;)Lpxb/android/axml/ValueWrapper;

    move-result-object p0

    return-object p0

    .line 137
    :cond_0
    iget v1, p0, Lpxb/android/axml/AxmlParser;->styleAttribute:I

    if-ne p1, v1, :cond_1

    .line 138
    invoke-virtual {p0, p1}, Lpxb/android/axml/AxmlParser;->getAttrRawString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lpxb/android/axml/ValueWrapper;->wrapStyle(ILjava/lang/String;)Lpxb/android/axml/ValueWrapper;

    move-result-object p0

    return-object p0

    .line 139
    :cond_1
    iget v1, p0, Lpxb/android/axml/AxmlParser;->classAttribute:I

    if-ne p1, v1, :cond_2

    .line 140
    invoke-virtual {p0, p1}, Lpxb/android/axml/AxmlParser;->getAttrRawString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lpxb/android/axml/ValueWrapper;->wrapClass(ILjava/lang/String;)Lpxb/android/axml/ValueWrapper;

    move-result-object p0

    return-object p0

    .line 143
    :cond_2
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_3
    if-eqz v0, :cond_4

    const/4 p0, 0x1

    goto :goto_0

    :cond_4
    const/4 p0, 0x0

    .line 132
    :goto_0
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 128
    :cond_5
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 130
    :cond_6
    iget-object p0, p0, Lpxb/android/axml/AxmlParser;->strings:[Ljava/lang/String;

    aget-object p0, p0, v0

    return-object p0
.end method

.method public getAttributeCount()I
    .locals 0

    .line 87
    iget p0, p0, Lpxb/android/axml/AxmlParser;->attributeCount:I

    return p0
.end method

.method public getLineNumber()I
    .locals 0

    .line 147
    iget p0, p0, Lpxb/android/axml/AxmlParser;->lineNumber:I

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 151
    iget-object v0, p0, Lpxb/android/axml/AxmlParser;->strings:[Ljava/lang/String;

    iget p0, p0, Lpxb/android/axml/AxmlParser;->nameIdx:I

    aget-object p0, v0, p0

    return-object p0
.end method

.method public getNamespacePrefix()Ljava/lang/String;
    .locals 1

    .line 155
    iget-object v0, p0, Lpxb/android/axml/AxmlParser;->strings:[Ljava/lang/String;

    iget p0, p0, Lpxb/android/axml/AxmlParser;->prefixIdx:I

    aget-object p0, v0, p0

    return-object p0
.end method

.method public getNamespaceUri()Ljava/lang/String;
    .locals 1

    .line 159
    iget v0, p0, Lpxb/android/axml/AxmlParser;->nsIdx:I

    if-ltz v0, :cond_0

    iget-object p0, p0, Lpxb/android/axml/AxmlParser;->strings:[Ljava/lang/String;

    aget-object p0, p0, v0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    .line 163
    iget-object v0, p0, Lpxb/android/axml/AxmlParser;->strings:[Ljava/lang/String;

    iget p0, p0, Lpxb/android/axml/AxmlParser;->textIdx:I

    aget-object p0, v0, p0

    return-object p0
.end method

.method public next()I
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 167
    iget v0, p0, Lpxb/android/axml/AxmlParser;->fileSize:I

    const/4 v1, 0x3

    const/4 v2, 0x1

    const v3, 0xffff

    if-gez v0, :cond_1

    .line 168
    iget-object v0, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    and-int/2addr v0, v3

    if-ne v0, v1, :cond_0

    .line 172
    iget-object v0, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    iput v0, p0, Lpxb/android/axml/AxmlParser;->fileSize:I

    return v2

    .line 170
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    .line 176
    :cond_1
    :goto_0
    iget-object v0, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    iget v4, p0, Lpxb/android/axml/AxmlParser;->fileSize:I

    if-ge v0, v4, :cond_6

    .line 177
    iget-object v4, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    and-int/2addr v4, v3

    .line 178
    iget-object v5, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v5

    if-eq v4, v2, :cond_5

    const/16 v6, 0x180

    const/4 v7, 0x2

    if-eq v4, v6, :cond_3

    packed-switch v4, :pswitch_data_0

    .line 271
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    .line 261
    :pswitch_0
    iget-object v1, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, p0, Lpxb/android/axml/AxmlParser;->lineNumber:I

    .line 262
    iget-object v1, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    .line 263
    iget-object v1, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, p0, Lpxb/android/axml/AxmlParser;->textIdx:I

    .line 265
    iget-object v1, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    .line 266
    iget-object v1, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    const/4 v1, 0x6

    goto/16 :goto_1

    .line 233
    :pswitch_1
    iget-object v2, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    add-int v3, v0, v5

    invoke-virtual {v2, v3}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    goto/16 :goto_1

    .line 182
    :pswitch_2
    iget-object v1, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, p0, Lpxb/android/axml/AxmlParser;->lineNumber:I

    .line 183
    iget-object v1, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    .line 184
    iget-object v1, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, p0, Lpxb/android/axml/AxmlParser;->nsIdx:I

    .line 185
    iget-object v1, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, p0, Lpxb/android/axml/AxmlParser;->nameIdx:I

    .line 186
    iget-object v1, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    const v4, 0x140014

    if-ne v1, v4, :cond_2

    .line 192
    iget-object v1, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    and-int/2addr v1, v3

    iput v1, p0, Lpxb/android/axml/AxmlParser;->attributeCount:I

    .line 193
    iget-object v1, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    and-int/2addr v1, v3

    sub-int/2addr v1, v2

    iput v1, p0, Lpxb/android/axml/AxmlParser;->idAttribute:I

    .line 194
    iget-object v1, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    and-int/2addr v1, v3

    sub-int/2addr v1, v2

    iput v1, p0, Lpxb/android/axml/AxmlParser;->classAttribute:I

    .line 195
    iget-object v1, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    and-int/2addr v1, v3

    sub-int/2addr v1, v2

    iput v1, p0, Lpxb/android/axml/AxmlParser;->styleAttribute:I

    .line 197
    iget-object v1, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->asIntBuffer()Ljava/nio/IntBuffer;

    move-result-object v1

    iput-object v1, p0, Lpxb/android/axml/AxmlParser;->attrs:Ljava/nio/IntBuffer;

    move v1, v7

    goto :goto_1

    .line 188
    :cond_2
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    .line 245
    :pswitch_3
    iget-object v1, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    add-int v2, v0, v5

    invoke-virtual {v1, v2}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    const/4 v1, 0x5

    goto :goto_1

    .line 238
    :pswitch_4
    iget-object v1, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, p0, Lpxb/android/axml/AxmlParser;->lineNumber:I

    .line 239
    iget-object v1, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    .line 240
    iget-object v1, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, p0, Lpxb/android/axml/AxmlParser;->prefixIdx:I

    .line 241
    iget-object v1, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, p0, Lpxb/android/axml/AxmlParser;->nsIdx:I

    const/4 v1, 0x4

    .line 273
    :goto_1
    iget-object p0, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    add-int/2addr v0, v5

    invoke-virtual {p0, v0}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    return v1

    .line 253
    :cond_3
    div-int/lit8 v4, v5, 0x4

    sub-int/2addr v4, v7

    .line 254
    new-array v6, v4, [I

    iput-object v6, p0, Lpxb/android/axml/AxmlParser;->resourceIds:[I

    const/4 v6, 0x0

    :goto_2
    if-ge v6, v4, :cond_4

    .line 256
    iget-object v7, p0, Lpxb/android/axml/AxmlParser;->resourceIds:[I

    iget-object v8, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v8

    aput v8, v7, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 258
    :cond_4
    iget-object v4, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    add-int/2addr v0, v5

    invoke-virtual {v4, v0}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    goto/16 :goto_0

    .line 249
    :cond_5
    iget-object v4, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lpxb/android/StringItems;->read(Ljava/nio/ByteBuffer;)[Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lpxb/android/axml/AxmlParser;->strings:[Ljava/lang/String;

    .line 250
    iget-object v4, p0, Lpxb/android/axml/AxmlParser;->in:Ljava/nio/ByteBuffer;

    add-int/2addr v0, v5

    invoke-virtual {v4, v0}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    goto/16 :goto_0

    :cond_6
    const/4 p0, 0x7

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x100
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
