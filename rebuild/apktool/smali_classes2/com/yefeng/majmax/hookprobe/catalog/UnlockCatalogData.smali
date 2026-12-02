.class public final Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;
.super Ljava/lang/Object;
.source "UnlockCatalogData.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;
    }
.end annotation


# static fields
.field public static final MAX_DATA_BYTES:I = 0x80000

.field public static final MAX_MANIFEST_BYTES:I = 0x4000

.field public static final SECTIONS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x7

    .line 21
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "character"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "skin"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "title"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "item"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "loading_image"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "emoji"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "endings"

    aput-object v2, v0, v1

    sput-object v0, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->SECTIONS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static appendList(Ljava/lang/StringBuilder;Lorg/json/JSONArray;Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 101
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    const v2, 0xc350

    if-gt v0, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    const-string v2, "\u6e05\u5355\u5217\u8868\u957f\u5ea6\u65e0\u6548"

    invoke-static {v0, v2}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->require(ZLjava/lang/String;)V

    .line 102
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 103
    :goto_1
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 104
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->id(Ljava/lang/Object;)J

    move-result-wide v2

    .line 105
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v4

    const-string v5, "\u6e05\u5355\u5305\u542b\u91cd\u590d ID"

    invoke-static {v4, v5}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->require(ZLjava/lang/String;)V

    .line 106
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "- "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method private static id(Ljava/lang/Object;)J
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 111
    invoke-static {p0, v0}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->number(Ljava/lang/Object;Z)J

    move-result-wide v1

    const-wide v3, 0xffffffffL

    cmp-long p0, v1, v3

    if-gtz p0, :cond_0

    const/4 v0, 0x1

    .line 112
    :cond_0
    const-string p0, "\u6e05\u5355 ID \u8d85\u51fa\u8303\u56f4"

    invoke-static {v0, p0}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->require(ZLjava/lang/String;)V

    return-wide v1
.end method

.method public static manifest(Ljava/lang/String;I)Lorg/json/JSONObject;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 44
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    array-length v0, v0

    const/16 v1, 0x4000

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-gt v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    const-string v1, "\u6e05\u5355\u7248\u672c\u6587\u4ef6\u8fc7\u5927"

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->require(ZLjava/lang/String;)V

    .line 45
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 46
    const-string p0, "schemaVersion"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, v3}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->number(Ljava/lang/Object;Z)J

    move-result-wide v4

    const-wide/16 v6, 0x1

    cmp-long p0, v4, v6

    if-nez p0, :cond_1

    move p0, v2

    goto :goto_1

    :cond_1
    move p0, v3

    :goto_1
    const-string v1, "\u6e05\u5355\u683c\u5f0f\u9700\u8981\u66f4\u65b0\u5e94\u7528\u540e\u624d\u80fd\u8bfb\u53d6"

    invoke-static {p0, v1}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->require(ZLjava/lang/String;)V

    .line 47
    const-string p0, "version"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, v3}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->number(Ljava/lang/Object;Z)J

    move-result-wide v4

    const-wide v6, 0x1fffffffffffffL

    cmp-long p0, v4, v6

    if-gtz p0, :cond_2

    move p0, v2

    goto :goto_2

    :cond_2
    move p0, v3

    :goto_2
    const-string v1, "\u6e05\u5355\u7248\u672c\u65e0\u6548"

    invoke-static {p0, v1}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->require(ZLjava/lang/String;)V

    .line 48
    const-string p0, "minModuleVersionCode"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, v3}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->number(Ljava/lang/Object;Z)J

    move-result-wide v4

    int-to-long p0, p1

    cmp-long p0, v4, p0

    if-gtz p0, :cond_3

    move p0, v2

    goto :goto_3

    :cond_3
    move p0, v3

    .line 49
    :goto_3
    const-string p1, "\u6b64\u6e05\u5355\u9700\u8981\u66f4\u65b0\u5e94\u7528\u540e\u624d\u80fd\u4f7f\u7528"

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->require(ZLjava/lang/String;)V

    .line 50
    const-string p0, "dataFile"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "unlock-data.json"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const-string p1, "\u6e05\u5355\u6570\u636e\u6587\u4ef6\u540d\u65e0\u6548"

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->require(ZLjava/lang/String;)V

    .line 51
    const-string p0, "sha256"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "[a-f0-9]{64}"

    invoke-virtual {p0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    const-string p1, "\u6e05\u5355\u6821\u9a8c\u503c\u65e0\u6548"

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->require(ZLjava/lang/String;)V

    .line 52
    const-string p0, "size"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, v3}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->number(Ljava/lang/Object;Z)J

    move-result-wide p0

    const-wide/32 v4, 0x80000

    cmp-long p0, p0, v4

    if-gtz p0, :cond_4

    move p0, v2

    goto :goto_4

    :cond_4
    move p0, v3

    .line 53
    :goto_4
    const-string p1, "\u6e05\u5355\u6570\u636e\u8fc7\u5927"

    invoke-static {p0, p1}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->require(ZLjava/lang/String;)V

    .line 54
    const-string p0, "versionName"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 55
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v1, 0x40

    if-gt p1, v1, :cond_5

    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_5

    goto :goto_5

    :cond_5
    move v2, v3

    :goto_5
    const-string p0, "\u6e05\u5355\u7248\u672c\u540d\u79f0\u65e0\u6548"

    invoke-static {v2, p0}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->require(ZLjava/lang/String;)V

    return-object v0
.end method

.method private static number(Ljava/lang/Object;Z)J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 117
    instance-of v0, p0, Ljava/lang/Number;

    const-string v1, "\u6e05\u5355\u6570\u5b57\u7c7b\u578b\u65e0\u6548"

    invoke-static {v0, v1}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->require(ZLjava/lang/String;)V

    .line 118
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    if-eqz p1, :cond_0

    .line 119
    const-string p1, "[0-9]+"

    goto :goto_0

    :cond_0
    const-string p1, "[1-9][0-9]*"

    :goto_0
    invoke-virtual {p0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    const-string v0, "\u6e05\u5355\u6570\u5b57\u65e0\u6548"

    invoke-static {p1, v0}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->require(ZLjava/lang/String;)V

    .line 120
    :try_start_0
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide p0

    .line 121
    :catch_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u6e05\u5355\u6570\u5b57\u8d85\u51fa\u8303\u56f4"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static parse(Ljava/lang/String;Ljava/lang/String;I)Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v4, p1

    move-object/from16 v3, p0

    move/from16 v0, p2

    .line 60
    invoke-static {v3, v0}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->manifest(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    .line 61
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 62
    array-length v2, v0

    int-to-long v5, v2

    const-string v2, "size"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v7

    cmp-long v2, v5, v7

    if-nez v2, :cond_0

    array-length v2, v0

    const/high16 v7, 0x80000

    if-gt v2, v7, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const-string v7, "\u6e05\u5355\u6570\u636e\u957f\u5ea6\u6821\u9a8c\u5931\u8d25"

    invoke-static {v2, v7}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->require(ZLjava/lang/String;)V

    .line 63
    invoke-static {v0}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->sha256([B)Ljava/lang/String;

    move-result-object v0

    const-string v2, "sha256"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "\u6e05\u5355\u6570\u636e SHA-256 \u6821\u9a8c\u5931\u8d25"

    invoke-static {v0, v2}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->require(ZLjava/lang/String;)V

    .line 64
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 65
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 66
    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v7

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v8, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$$ExternalSyntheticLambda0;

    invoke-direct {v8, v0}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$$ExternalSyntheticLambda0;-><init>(Ljava/util/Set;)V

    invoke-interface {v7, v8}, Ljava/util/Iterator;->forEachRemaining(Ljava/util/function/Consumer;)V

    .line 67
    new-instance v7, Ljava/util/HashSet;

    sget-object v8, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->SECTIONS:[Ljava/lang/String;

    invoke-static {v8}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    invoke-direct {v7, v9}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v7, "\u6e05\u5355\u6570\u636e\u680f\u76ee\u4e0d\u5b8c\u6574\u6216\u542b\u672a\u77e5\u680f\u76ee"

    invoke-static {v0, v7}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->require(ZLjava/lang/String;)V

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 70
    array-length v7, v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_1
    if-ge v9, v7, :cond_6

    aget-object v11, v8, v9

    .line 71
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, ":\n"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    const-string v12, "emoji"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_1

    .line 73
    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    .line 74
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v12

    add-int/2addr v10, v12

    .line 75
    const-string v12, ""

    invoke-static {v0, v11, v12}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->appendList(Ljava/lang/StringBuilder;Lorg/json/JSONArray;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 77
    :cond_1
    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    .line 78
    invoke-virtual {v11}, Lorg/json/JSONObject;->length()I

    move-result v12

    if-lez v12, :cond_2

    invoke-virtual {v11}, Lorg/json/JSONObject;->length()I

    move-result v12

    const/16 v14, 0x7d0

    if-gt v12, v14, :cond_2

    const/4 v12, 0x1

    goto :goto_2

    :cond_2
    const/4 v12, 0x0

    :goto_2
    const-string v14, "\u8868\u60c5\u89d2\u8272\u6e05\u5355\u957f\u5ea6\u65e0\u6548"

    invoke-static {v12, v14}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->require(ZLjava/lang/String;)V

    .line 79
    new-instance v12, Ljava/util/TreeSet;

    invoke-direct {v12}, Ljava/util/TreeSet;-><init>()V

    .line 80
    invoke-virtual {v11}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v14

    .line 81
    :goto_3
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_4

    .line 82
    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    .line 83
    const-string v5, "[1-9][0-9]*"

    invoke-virtual {v15, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    const-string v6, "\u8868\u60c5\u89d2\u8272 ID \u65e0\u6548"

    invoke-static {v5, v6}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->require(ZLjava/lang/String;)V

    .line 84
    invoke-static {v15}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    const-wide v16, 0xffffffffL

    cmp-long v15, v5, v16

    if-gtz v15, :cond_3

    const/4 v15, 0x1

    goto :goto_4

    :cond_3
    const/4 v15, 0x0

    .line 85
    :goto_4
    const-string v3, "\u8868\u60c5\u89d2\u8272 ID \u8d85\u51fa\u8303\u56f4"

    invoke-static {v15, v3}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->require(ZLjava/lang/String;)V

    .line 86
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v12, v3}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    move-object/from16 v3, p0

    goto :goto_3

    .line 88
    :cond_4
    invoke-virtual {v12}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    .line 89
    invoke-static {v5, v6}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v12

    .line 90
    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v14

    add-int/2addr v10, v14

    .line 91
    const-string v14, "  "

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    invoke-static {v0, v12, v14}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->appendList(Ljava/lang/StringBuilder;Lorg/json/JSONArray;Ljava/lang/String;)V

    goto :goto_5

    :cond_5
    :goto_6
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v3, p0

    goto/16 :goto_1

    :cond_6
    const v3, 0xc350

    if-gt v10, v3, :cond_7

    const/4 v5, 0x1

    goto :goto_7

    :cond_7
    const/4 v5, 0x0

    .line 96
    :goto_7
    const-string v3, "\u6e05\u5355 ID \u6570\u91cf\u8fc7\u591a"

    invoke-static {v5, v3}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->require(ZLjava/lang/String;)V

    .line 97
    new-instance v7, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    move-object v0, v7

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    invoke-direct/range {v0 .. v6}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;-><init>(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData-IA;)V

    return-object v7
.end method

.method public static readBounded(Ljava/io/InputStream;I)[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 125
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    .line 126
    new-array v1, v1, [B

    .line 128
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    .line 129
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    add-int/2addr v3, v2

    const/4 v4, 0x0

    if-gt v3, p1, :cond_0

    const/4 v3, 0x1

    goto :goto_1

    :cond_0
    move v3, v4

    :goto_1
    const-string v5, "\u4e0b\u8f7d\u5185\u5bb9\u8d85\u8fc7\u5927\u5c0f\u9650\u5236"

    invoke-static {v3, v5}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->require(ZLjava/lang/String;)V

    .line 130
    invoke-virtual {v0, v1, v4, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 132
    :cond_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static require(ZLjava/lang/String;)V
    .locals 0

    if-eqz p0, :cond_0

    return-void

    .line 147
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static sha256([B)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 141
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 142
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%02x"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 143
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static utf8([B)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 136
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/CodingErrorAction;->REPORT:Ljava/nio/charset/CodingErrorAction;

    invoke-virtual {v0, v1}, Ljava/nio/charset/CharsetDecoder;->onMalformedInput(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetDecoder;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/CodingErrorAction;->REPORT:Ljava/nio/charset/CodingErrorAction;

    .line 137
    invoke-virtual {v0, v1}, Ljava/nio/charset/CharsetDecoder;->onUnmappableCharacter(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetDecoder;

    move-result-object v0

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/CharBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
