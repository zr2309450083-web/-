.class public final Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;
.super Ljava/lang/Object;
.source "UnlockCatalogData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final characterCount:I

.field public final manifest:Ljava/lang/String;

.field public final payload:Ljava/lang/String;

.field public final sha256:Ljava/lang/String;

.field public final skinCount:I

.field public final version:J

.field public final versionName:Ljava/lang/String;

.field public final yaml:Ljava/lang/String;

.field public final yamlSha256:Ljava/lang/String;


# direct methods
.method private constructor <init>(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    const-string v0, "version"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->version:J

    .line 29
    const-string v0, "versionName"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->versionName:Ljava/lang/String;

    .line 30
    const-string v0, "sha256"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->sha256:Ljava/lang/String;

    .line 31
    iput-object p5, p0, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->yaml:Ljava/lang/String;

    .line 32
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p5, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-static {p1}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData;->sha256([B)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->yamlSha256:Ljava/lang/String;

    .line 33
    iput-object p3, p0, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->manifest:Ljava/lang/String;

    .line 34
    iput-object p4, p0, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->payload:Ljava/lang/String;

    .line 35
    const-string p1, "skin"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p1

    iput p1, p0, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->skinCount:I

    .line 36
    const-string p1, "character"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p1

    iput p1, p0, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->characterCount:I

    return-void
.end method

.method synthetic constructor <init>(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData-IA;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;-><init>(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public envelope()Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 39
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "manifest"

    iget-object v2, p0, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->manifest:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "payload"

    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/catalog/UnlockCatalogData$Snapshot;->payload:Ljava/lang/String;

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
