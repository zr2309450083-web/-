.class public Lpxb/android/StringItems;
.super Ljava/util/ArrayList;
.source "StringItems.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/ArrayList<",
        "Lpxb/android/StringItem;",
        ">;"
    }
.end annotation


# static fields
.field private static final UTF8_FLAG:I = 0x100


# instance fields
.field stringData:[B

.field private useUTF8:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x1

    .line 150
    iput-boolean v0, p0, Lpxb/android/StringItems;->useUTF8:Z

    return-void
.end method

.method public static read(Ljava/nio/ByteBuffer;)[Ljava/lang/String;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/lit8 v0, v0, -0x8

    .line 33
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    .line 34
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 35
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    .line 36
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    .line 37
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 38
    new-array v4, v1, [I

    .line 39
    new-array v5, v1, [Ljava/lang/String;

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    if-ge v7, v1, :cond_0

    .line 41
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v8

    aput v8, v4, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_0
    add-int/2addr v0, v3

    :goto_1
    if-ge v6, v1, :cond_3

    .line 46
    aget v3, v4, v6

    add-int/2addr v3, v0

    invoke-virtual {p0, v3}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    and-int/lit16 v3, v2, 0x100

    if-eqz v3, :cond_2

    .line 50
    invoke-static {p0}, Lpxb/android/StringItems;->u8length(Ljava/nio/ByteBuffer;)I

    .line 51
    invoke-static {p0}, Lpxb/android/StringItems;->u8length(Ljava/nio/ByteBuffer;)I

    move-result v3

    .line 52
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v7

    :goto_2
    add-int v8, v7, v3

    .line 54
    invoke-virtual {p0, v8}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v8

    if-eqz v8, :cond_1

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 57
    :cond_1
    new-instance v8, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v9

    const-string v10, "UTF-8"

    invoke-direct {v8, v9, v7, v3, v10}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    goto :goto_3

    .line 59
    :cond_2
    invoke-static {p0}, Lpxb/android/StringItems;->u16length(Ljava/nio/ByteBuffer;)I

    move-result v3

    .line 60
    new-instance v8, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v7

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v9

    mul-int/lit8 v3, v3, 0x2

    const-string v10, "UTF-16LE"

    invoke-direct {v8, v7, v9, v3, v10}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 62
    :goto_3
    aput-object v8, v5, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_3
    return-object v5
.end method

.method static u16length(Ljava/nio/ByteBuffer;)I
    .locals 4

    .line 68
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    const v1, 0xffff

    and-int v2, v0, v1

    const/16 v3, 0x7fff

    if-le v2, v3, :cond_0

    and-int/2addr v0, v3

    shl-int/lit8 v0, v0, 0x8

    .line 70
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p0

    and-int/2addr p0, v1

    or-int v2, v0, p0

    :cond_0
    return v2
.end method

.method static u8length(Ljava/nio/ByteBuffer;)I
    .locals 3

    .line 76
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v1, v0, 0xff

    and-int/lit16 v2, v0, 0x80

    if-eqz v2, :cond_0

    and-int/lit8 v0, v0, 0x7f

    shl-int/lit8 v0, v0, 0x8

    .line 78
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    and-int/lit16 p0, p0, 0xff

    or-int v1, v0, p0

    :cond_0
    return v1
.end method


# virtual methods
.method public getSize()I
    .locals 1

    .line 86
    invoke-virtual {p0}, Lpxb/android/StringItems;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x4

    add-int/lit8 v0, v0, 0x14

    iget-object p0, p0, Lpxb/android/StringItems;->stringData:[B

    array-length p0, p0

    add-int/2addr v0, p0

    return v0
.end method

.method public prepare()V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 90
    invoke-virtual {p0}, Lpxb/android/StringItems;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/16 v2, 0x7fff

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lpxb/android/StringItem;

    .line 91
    iget-object v1, v1, Lpxb/android/StringItem;->data:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v2, :cond_0

    .line 92
    iput-boolean v3, p0, Lpxb/android/StringItems;->useUTF8:Z

    goto :goto_0

    .line 95
    :cond_1
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 98
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 99
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 100
    invoke-virtual {p0}, Lpxb/android/StringItems;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v5, v3

    move v6, v5

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lpxb/android/StringItem;

    add-int/lit8 v8, v5, 0x1

    .line 101
    iput v5, v7, Lpxb/android/StringItem;->index:I

    .line 102
    iget-object v5, v7, Lpxb/android/StringItem;->data:Ljava/lang/String;

    .line 103
    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    if-eqz v9, :cond_2

    .line 105
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iput v5, v7, Lpxb/android/StringItem;->dataOffset:I

    goto :goto_2

    .line 107
    :cond_2
    iput v6, v7, Lpxb/android/StringItem;->dataOffset:I

    .line 108
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v1, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    iget-boolean v7, p0, Lpxb/android/StringItems;->useUTF8:Z

    if-eqz v7, :cond_5

    .line 110
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    .line 111
    const-string v9, "UTF-8"

    invoke-virtual {v5, v9}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v5

    .line 112
    array-length v9, v5

    const/16 v10, 0x7f

    if-le v7, v10, :cond_3

    add-int/lit8 v6, v6, 0x1

    shr-int/lit8 v11, v7, 0x8

    or-int/lit16 v11, v11, 0x80

    .line 116
    invoke-virtual {v0, v11}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 118
    :cond_3
    invoke-virtual {v0, v7}, Ljava/io/ByteArrayOutputStream;->write(I)V

    if-le v9, v10, :cond_4

    add-int/lit8 v6, v6, 0x1

    shr-int/lit8 v7, v9, 0x8

    or-int/lit16 v7, v7, 0x80

    .line 122
    invoke-virtual {v0, v7}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 124
    :cond_4
    invoke-virtual {v0, v9}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 125
    invoke-virtual {v0, v5}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 126
    invoke-virtual {v0, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    add-int/lit8 v9, v9, 0x3

    add-int/2addr v6, v9

    goto :goto_2

    .line 129
    :cond_5
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    .line 130
    const-string v9, "UTF-16LE"

    invoke-virtual {v5, v9}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v5

    if-le v7, v2, :cond_6

    shr-int/lit8 v9, v7, 0x10

    const v10, 0x8000

    or-int/2addr v9, v10

    .line 133
    invoke-virtual {v0, v9}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 v9, v9, 0x8

    .line 134
    invoke-virtual {v0, v9}, Ljava/io/ByteArrayOutputStream;->write(I)V

    add-int/lit8 v6, v6, 0x2

    .line 137
    :cond_6
    invoke-virtual {v0, v7}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 v7, v7, 0x8

    .line 138
    invoke-virtual {v0, v7}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 139
    invoke-virtual {v0, v5}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 140
    invoke-virtual {v0, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 141
    invoke-virtual {v0, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 142
    array-length v5, v5

    add-int/lit8 v5, v5, 0x4

    add-int/2addr v6, v5

    :goto_2
    move v5, v8

    goto/16 :goto_1

    .line 147
    :cond_7
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lpxb/android/StringItems;->stringData:[B

    return-void
.end method

.method public write(Ljava/nio/ByteBuffer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 153
    invoke-virtual {p0}, Lpxb/android/StringItems;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/4 v0, 0x0

    .line 154
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 155
    iget-boolean v1, p0, Lpxb/android/StringItems;->useUTF8:Z

    if-eqz v1, :cond_0

    const/16 v1, 0x100

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 156
    invoke-virtual {p0}, Lpxb/android/StringItems;->size()I

    move-result v1

    mul-int/lit8 v1, v1, 0x4

    add-int/lit8 v1, v1, 0x1c

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 157
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 158
    invoke-virtual {p0}, Lpxb/android/StringItems;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lpxb/android/StringItem;

    .line 159
    iget v1, v1, Lpxb/android/StringItem;->dataOffset:I

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    goto :goto_1

    .line 161
    :cond_1
    iget-object p0, p0, Lpxb/android/StringItems;->stringData:[B

    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    return-void
.end method
