.class public Lpxb/android/axml/AxmlWriter;
.super Lpxb/android/axml/AxmlVisitor;
.source "AxmlWriter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lpxb/android/axml/AxmlWriter$NodeImpl;,
        Lpxb/android/axml/AxmlWriter$Ns;,
        Lpxb/android/axml/AxmlWriter$Attr;
    }
.end annotation


# static fields
.field static final ATTR_CMP:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lpxb/android/axml/AxmlWriter$Attr;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private firsts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lpxb/android/axml/AxmlWriter$NodeImpl;",
            ">;"
        }
    .end annotation
.end field

.field private nses:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lpxb/android/axml/AxmlWriter$Ns;",
            ">;"
        }
    .end annotation
.end field

.field private otherString:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lpxb/android/StringItem;",
            ">;"
        }
    .end annotation
.end field

.field private resourceId2Str:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lpxb/android/StringItem;",
            ">;"
        }
    .end annotation
.end field

.field private resourceIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private resourceString:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lpxb/android/StringItem;",
            ">;"
        }
    .end annotation
.end field

.field private stringItems:Lpxb/android/StringItems;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 48
    new-instance v0, Lpxb/android/axml/AxmlWriter$1;

    invoke-direct {v0}, Lpxb/android/axml/AxmlWriter$1;-><init>()V

    sput-object v0, Lpxb/android/axml/AxmlWriter;->ATTR_CMP:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 47
    invoke-direct {p0}, Lpxb/android/axml/AxmlVisitor;-><init>()V

    .line 294
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lpxb/android/axml/AxmlWriter;->firsts:Ljava/util/List;

    .line 296
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lpxb/android/axml/AxmlWriter;->nses:Ljava/util/Map;

    .line 298
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lpxb/android/axml/AxmlWriter;->otherString:Ljava/util/List;

    .line 300
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lpxb/android/axml/AxmlWriter;->resourceId2Str:Ljava/util/Map;

    .line 302
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lpxb/android/axml/AxmlWriter;->resourceIds:Ljava/util/List;

    .line 304
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lpxb/android/axml/AxmlWriter;->resourceString:Ljava/util/List;

    .line 306
    new-instance v0, Lpxb/android/StringItems;

    invoke-direct {v0}, Lpxb/android/StringItems;-><init>()V

    iput-object v0, p0, Lpxb/android/axml/AxmlWriter;->stringItems:Lpxb/android/StringItems;

    return-void
.end method

.method private prepare()I
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 330
    iget-object v0, p0, Lpxb/android/axml/AxmlWriter;->firsts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lpxb/android/axml/AxmlWriter$NodeImpl;

    .line 331
    invoke-virtual {v3, p0}, Lpxb/android/axml/AxmlWriter$NodeImpl;->prepare(Lpxb/android/axml/AxmlWriter;)I

    move-result v3

    add-int/2addr v2, v3

    goto :goto_0

    .line 335
    :cond_0
    iget-object v0, p0, Lpxb/android/axml/AxmlWriter;->nses:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v3, v1

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 336
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lpxb/android/axml/AxmlWriter$Ns;

    if-nez v6, :cond_1

    .line 338
    new-instance v6, Lpxb/android/axml/AxmlWriter$Ns;

    new-instance v7, Lpxb/android/StringItem;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-direct {v7, v8}, Lpxb/android/StringItem;-><init>(Ljava/lang/String;)V

    invoke-direct {v6, v5, v7, v1}, Lpxb/android/axml/AxmlWriter$Ns;-><init>(Lpxb/android/StringItem;Lpxb/android/StringItem;I)V

    .line 339
    invoke-interface {v4, v6}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 341
    :cond_1
    iget-object v4, v6, Lpxb/android/axml/AxmlWriter$Ns;->prefix:Lpxb/android/StringItem;

    if-nez v4, :cond_2

    .line 342
    new-instance v4, Lpxb/android/StringItem;

    add-int/lit8 v5, v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v7, "axml_auto_%02d"

    invoke-static {v7, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v3}, Lpxb/android/StringItem;-><init>(Ljava/lang/String;)V

    iput-object v4, v6, Lpxb/android/axml/AxmlWriter$Ns;->prefix:Lpxb/android/StringItem;

    move v3, v5

    .line 344
    :cond_2
    iget-object v4, v6, Lpxb/android/axml/AxmlWriter$Ns;->prefix:Lpxb/android/StringItem;

    invoke-virtual {p0, v4}, Lpxb/android/axml/AxmlWriter;->update(Lpxb/android/StringItem;)Lpxb/android/StringItem;

    move-result-object v4

    iput-object v4, v6, Lpxb/android/axml/AxmlWriter$Ns;->prefix:Lpxb/android/StringItem;

    .line 345
    iget-object v4, v6, Lpxb/android/axml/AxmlWriter$Ns;->uri:Lpxb/android/StringItem;

    invoke-virtual {p0, v4}, Lpxb/android/axml/AxmlWriter;->update(Lpxb/android/StringItem;)Lpxb/android/StringItem;

    move-result-object v4

    iput-object v4, v6, Lpxb/android/axml/AxmlWriter$Ns;->uri:Lpxb/android/StringItem;

    goto :goto_1

    .line 349
    :cond_3
    iget-object v0, p0, Lpxb/android/axml/AxmlWriter;->nses:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x30

    add-int/2addr v2, v0

    .line 351
    iget-object v0, p0, Lpxb/android/axml/AxmlWriter;->stringItems:Lpxb/android/StringItems;

    iget-object v1, p0, Lpxb/android/axml/AxmlWriter;->resourceString:Ljava/util/List;

    invoke-virtual {v0, v1}, Lpxb/android/StringItems;->addAll(Ljava/util/Collection;)Z

    .line 352
    iput-object v5, p0, Lpxb/android/axml/AxmlWriter;->resourceString:Ljava/util/List;

    .line 353
    iget-object v0, p0, Lpxb/android/axml/AxmlWriter;->stringItems:Lpxb/android/StringItems;

    iget-object v1, p0, Lpxb/android/axml/AxmlWriter;->otherString:Ljava/util/List;

    invoke-virtual {v0, v1}, Lpxb/android/StringItems;->addAll(Ljava/util/Collection;)Z

    .line 354
    iput-object v5, p0, Lpxb/android/axml/AxmlWriter;->otherString:Ljava/util/List;

    .line 355
    iget-object v0, p0, Lpxb/android/axml/AxmlWriter;->stringItems:Lpxb/android/StringItems;

    invoke-virtual {v0}, Lpxb/android/StringItems;->prepare()V

    .line 356
    iget-object v0, p0, Lpxb/android/axml/AxmlWriter;->stringItems:Lpxb/android/StringItems;

    invoke-virtual {v0}, Lpxb/android/StringItems;->getSize()I

    move-result v0

    .line 357
    rem-int/lit8 v1, v0, 0x4

    if-eqz v1, :cond_4

    rsub-int/lit8 v1, v1, 0x4

    add-int/2addr v0, v1

    :cond_4
    add-int/lit8 v0, v0, 0x8

    add-int/2addr v2, v0

    .line 361
    iget-object p0, p0, Lpxb/android/axml/AxmlWriter;->resourceIds:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    mul-int/lit8 p0, p0, 0x4

    add-int/lit8 p0, p0, 0x8

    add-int/2addr v2, p0

    return v2
.end method


# virtual methods
.method public child(Ljava/lang/String;Ljava/lang/String;)Lpxb/android/axml/NodeVisitor;
    .locals 1

    .line 313
    new-instance v0, Lpxb/android/axml/AxmlWriter$NodeImpl;

    invoke-direct {v0, p1, p2}, Lpxb/android/axml/AxmlWriter$NodeImpl;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 314
    iget-object p0, p0, Lpxb/android/axml/AxmlWriter;->firsts:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public end()V
    .locals 0

    return-void
.end method

.method public ns(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 2

    .line 324
    iget-object p0, p0, Lpxb/android/axml/AxmlWriter;->nses:Ljava/util/Map;

    new-instance v0, Lpxb/android/axml/AxmlWriter$Ns;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    new-instance v1, Lpxb/android/StringItem;

    invoke-direct {v1, p1}, Lpxb/android/StringItem;-><init>(Ljava/lang/String;)V

    move-object p1, v1

    :goto_0
    new-instance v1, Lpxb/android/StringItem;

    invoke-direct {v1, p2}, Lpxb/android/StringItem;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, p1, v1, p3}, Lpxb/android/axml/AxmlWriter$Ns;-><init>(Lpxb/android/StringItem;Lpxb/android/StringItem;I)V

    invoke-interface {p0, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public toByteArray()[B
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 367
    invoke-direct {p0}, Lpxb/android/axml/AxmlWriter;->prepare()I

    move-result v0

    add-int/lit8 v0, v0, 0x8

    .line 368
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    const v2, 0x80003

    .line 370
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 371
    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 373
    iget-object v0, p0, Lpxb/android/axml/AxmlWriter;->stringItems:Lpxb/android/StringItems;

    invoke-virtual {v0}, Lpxb/android/StringItems;->getSize()I

    move-result v0

    .line 375
    rem-int/lit8 v2, v0, 0x4

    if-eqz v2, :cond_0

    rsub-int/lit8 v2, v2, 0x4

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const v3, 0x1c0001

    .line 378
    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    add-int/2addr v0, v2

    add-int/lit8 v0, v0, 0x8

    .line 379
    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 380
    iget-object v0, p0, Lpxb/android/axml/AxmlWriter;->stringItems:Lpxb/android/StringItems;

    invoke-virtual {v0, v1}, Lpxb/android/StringItems;->write(Ljava/nio/ByteBuffer;)V

    .line 381
    new-array v0, v2, [B

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const v0, 0x80180

    .line 383
    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 384
    iget-object v0, p0, Lpxb/android/axml/AxmlWriter;->resourceIds:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x4

    add-int/lit8 v0, v0, 0x8

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 385
    iget-object v0, p0, Lpxb/android/axml/AxmlWriter;->resourceIds:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 386
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    goto :goto_1

    .line 389
    :cond_1
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    .line 390
    iget-object v2, p0, Lpxb/android/axml/AxmlWriter;->nses:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/16 v4, 0x18

    const/4 v5, -0x1

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 391
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lpxb/android/axml/AxmlWriter$Ns;

    .line 392
    invoke-virtual {v0, v3}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    const v6, 0x100100

    .line 393
    invoke-virtual {v1, v6}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 394
    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 395
    invoke-virtual {v1, v5}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 396
    invoke-virtual {v1, v5}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 397
    iget-object v4, v3, Lpxb/android/axml/AxmlWriter$Ns;->prefix:Lpxb/android/StringItem;

    iget v4, v4, Lpxb/android/StringItem;->index:I

    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 398
    iget-object v3, v3, Lpxb/android/axml/AxmlWriter$Ns;->uri:Lpxb/android/StringItem;

    iget v3, v3, Lpxb/android/StringItem;->index:I

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    goto :goto_2

    .line 401
    :cond_2
    iget-object p0, p0, Lpxb/android/axml/AxmlWriter;->firsts:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lpxb/android/axml/AxmlWriter$NodeImpl;

    .line 402
    invoke-virtual {v2, v1}, Lpxb/android/axml/AxmlWriter$NodeImpl;->write(Ljava/nio/ByteBuffer;)V

    goto :goto_3

    .line 405
    :cond_3
    :goto_4
    invoke-virtual {v0}, Ljava/util/Stack;->size()I

    move-result p0

    if-lez p0, :cond_4

    .line 406
    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lpxb/android/axml/AxmlWriter$Ns;

    const v2, 0x100101

    .line 407
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 408
    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 409
    iget v2, p0, Lpxb/android/axml/AxmlWriter$Ns;->ln:I

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 410
    invoke-virtual {v1, v5}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 411
    iget-object v2, p0, Lpxb/android/axml/AxmlWriter$Ns;->prefix:Lpxb/android/StringItem;

    iget v2, v2, Lpxb/android/StringItem;->index:I

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 412
    iget-object p0, p0, Lpxb/android/axml/AxmlWriter$Ns;->uri:Lpxb/android/StringItem;

    iget p0, p0, Lpxb/android/StringItem;->index:I

    invoke-virtual {v1, p0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    goto :goto_4

    .line 414
    :cond_4
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method update(Lpxb/android/StringItem;)Lpxb/android/StringItem;
    .locals 1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 420
    :cond_0
    iget-object v0, p0, Lpxb/android/axml/AxmlWriter;->otherString:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    if-gez v0, :cond_1

    .line 422
    new-instance v0, Lpxb/android/StringItem;

    iget-object p1, p1, Lpxb/android/StringItem;->data:Ljava/lang/String;

    invoke-direct {v0, p1}, Lpxb/android/StringItem;-><init>(Ljava/lang/String;)V

    .line 423
    iget-object p0, p0, Lpxb/android/axml/AxmlWriter;->otherString:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 426
    :cond_1
    iget-object p0, p0, Lpxb/android/axml/AxmlWriter;->otherString:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lpxb/android/StringItem;

    return-object p0
.end method

.method updateNs(Lpxb/android/StringItem;)Lpxb/android/StringItem;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 434
    :cond_0
    iget-object v1, p1, Lpxb/android/StringItem;->data:Ljava/lang/String;

    .line 435
    iget-object v2, p0, Lpxb/android/axml/AxmlWriter;->nses:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 436
    iget-object v2, p0, Lpxb/android/axml/AxmlWriter;->nses:Ljava/util/Map;

    invoke-interface {v2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 438
    :cond_1
    invoke-virtual {p0, p1}, Lpxb/android/axml/AxmlWriter;->update(Lpxb/android/StringItem;)Lpxb/android/StringItem;

    move-result-object p0

    return-object p0
.end method

.method updateWithResourceId(Lpxb/android/StringItem;I)Lpxb/android/StringItem;
    .locals 2

    .line 442
    iget-object v0, p1, Lpxb/android/StringItem;->data:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 443
    iget-object v1, p0, Lpxb/android/axml/AxmlWriter;->resourceId2Str:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lpxb/android/StringItem;

    if-eqz v1, :cond_0

    return-object v1

    .line 447
    :cond_0
    new-instance v1, Lpxb/android/StringItem;

    iget-object p1, p1, Lpxb/android/StringItem;->data:Ljava/lang/String;

    invoke-direct {v1, p1}, Lpxb/android/StringItem;-><init>(Ljava/lang/String;)V

    .line 448
    iget-object p1, p0, Lpxb/android/axml/AxmlWriter;->resourceIds:Ljava/util/List;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 449
    iget-object p1, p0, Lpxb/android/axml/AxmlWriter;->resourceString:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 450
    iget-object p0, p0, Lpxb/android/axml/AxmlWriter;->resourceId2Str:Ljava/util/Map;

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1
.end method
