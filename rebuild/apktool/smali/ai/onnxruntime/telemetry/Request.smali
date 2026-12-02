.class Lai/onnxruntime/telemetry/Request;
.super Ljava/lang/Object;
.source "HttpClient.java"

# interfaces
.implements Lai/onnxruntime/telemetry/HttpClientRequest;


# instance fields
.field private m_body:[B

.field private m_connection:Ljava/net/HttpURLConnection;

.field private final m_parent:Lai/onnxruntime/telemetry/HttpClient;

.field private m_request_id:Ljava/lang/String;


# direct methods
.method constructor <init>(Lai/onnxruntime/telemetry/HttpClient;Ljava/lang/String;Ljava/lang/String;[BLjava/lang/String;Lai/onnxruntime/telemetry/HttpClientRequest$Headers;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    iput-object p1, p0, Lai/onnxruntime/telemetry/Request;->m_parent:Lai/onnxruntime/telemetry/HttpClient;

    .line 99
    invoke-virtual {p1, p2}, Lai/onnxruntime/telemetry/HttpClient;->newUrl(Ljava/lang/String;)Ljava/net/URL;

    move-result-object p1

    invoke-virtual {p1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    iput-object p1, p0, Lai/onnxruntime/telemetry/Request;->m_connection:Ljava/net/HttpURLConnection;

    .line 100
    invoke-virtual {p1, p3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 101
    iput-object p4, p0, Lai/onnxruntime/telemetry/Request;->m_body:[B

    .line 102
    array-length p1, p4

    if-lez p1, :cond_0

    .line 103
    iget-object p1, p0, Lai/onnxruntime/telemetry/Request;->m_connection:Ljava/net/HttpURLConnection;

    array-length p2, p4

    invoke-virtual {p1, p2}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 104
    iget-object p1, p0, Lai/onnxruntime/telemetry/Request;->m_connection:Ljava/net/HttpURLConnection;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 106
    :cond_0
    iput-object p5, p0, Lai/onnxruntime/telemetry/Request;->m_request_id:Ljava/lang/String;

    .line 107
    :goto_0
    invoke-virtual {p6}, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 108
    invoke-virtual {p6}, Lai/onnxruntime/telemetry/HttpClientRequest$Headers;->next()Lai/onnxruntime/telemetry/HttpClientRequest$HeaderEntry;

    move-result-object p1

    .line 109
    iget-object p2, p0, Lai/onnxruntime/telemetry/Request;->m_connection:Ljava/net/HttpURLConnection;

    iget-object p3, p1, Lai/onnxruntime/telemetry/HttpClientRequest$HeaderEntry;->key:Ljava/lang/String;

    iget-object p1, p1, Lai/onnxruntime/telemetry/HttpClientRequest$HeaderEntry;->value:Ljava/lang/String;

    invoke-virtual {p2, p3, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    const/4 v0, 0x0

    .line 116
    new-array v1, v0, [Ljava/lang/String;

    .line 117
    new-array v2, v0, [B

    .line 120
    :try_start_0
    iget-object v3, p0, Lai/onnxruntime/telemetry/Request;->m_body:[B

    array-length v3, v3

    if-lez v3, :cond_0

    .line 121
    iget-object v3, p0, Lai/onnxruntime/telemetry/Request;->m_connection:Ljava/net/HttpURLConnection;

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    .line 122
    iget-object v4, p0, Lai/onnxruntime/telemetry/Request;->m_body:[B

    invoke-virtual {v3, v4}, Ljava/io/OutputStream;->write([B)V

    .line 124
    :cond_0
    iget-object v3, p0, Lai/onnxruntime/telemetry/Request;->m_connection:Ljava/net/HttpURLConnection;

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 125
    :try_start_1
    iget-object v4, p0, Lai/onnxruntime/telemetry/Request;->m_connection:Ljava/net/HttpURLConnection;

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v4

    .line 126
    new-instance v5, Ljava/util/Vector;

    invoke-direct {v5}, Ljava/util/Vector;-><init>()V

    .line 127
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 128
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_1

    .line 129
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 130
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v5, v9}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 131
    invoke-virtual {v5, v8}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 135
    :cond_2
    invoke-virtual {v5, v1}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/16 v1, 0x12c

    if-lt v3, v1, :cond_3

    .line 138
    :try_start_2
    new-instance v1, Ljava/io/BufferedInputStream;

    iget-object v5, p0, Lai/onnxruntime/telemetry/Request;->m_connection:Ljava/net/HttpURLConnection;

    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v5

    invoke-direct {v1, v5}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    goto :goto_1

    .line 140
    :cond_3
    new-instance v1, Ljava/io/BufferedInputStream;

    iget-object v5, p0, Lai/onnxruntime/telemetry/Request;->m_connection:Ljava/net/HttpURLConnection;

    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    invoke-direct {v1, v5}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    :goto_1
    const/16 v5, 0x400

    .line 142
    new-array v6, v5, [B

    .line 143
    new-instance v7, Ljava/util/Vector;

    invoke-direct {v7}, Ljava/util/Vector;-><init>()V

    move v8, v0

    .line 146
    :cond_4
    :goto_2
    invoke-virtual {v1, v6, v0, v5}, Ljava/io/BufferedInputStream;->read([BII)I

    move-result v9

    if-gez v9, :cond_7

    .line 155
    new-array v2, v8, [B

    .line 157
    invoke-virtual {v7}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v5, v0

    :cond_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    .line 158
    array-length v7, v6

    move v8, v0

    :goto_3
    if-ge v8, v7, :cond_5

    aget-byte v9, v6, v8

    .line 159
    aput-byte v9, v2, v5
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 169
    :cond_6
    iget-object v0, p0, Lai/onnxruntime/telemetry/Request;->m_connection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_5

    :cond_7
    if-lez v9, :cond_4

    .line 151
    :try_start_3
    invoke-static {v6, v0, v9}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    add-int/2addr v8, v9

    goto :goto_2

    :catch_0
    move v0, v3

    move-object v1, v4

    goto :goto_4

    :catch_1
    move v0, v3

    goto :goto_4

    :catchall_0
    move-exception v0

    .line 169
    iget-object p0, p0, Lai/onnxruntime/telemetry/Request;->m_connection:Ljava/net/HttpURLConnection;

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 170
    throw v0

    .line 169
    :catch_2
    :goto_4
    iget-object v3, p0, Lai/onnxruntime/telemetry/Request;->m_connection:Ljava/net/HttpURLConnection;

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    move v3, v0

    move-object v4, v1

    .line 171
    :goto_5
    iget-object v0, p0, Lai/onnxruntime/telemetry/Request;->m_parent:Lai/onnxruntime/telemetry/HttpClient;

    iget-object p0, p0, Lai/onnxruntime/telemetry/Request;->m_request_id:Ljava/lang/String;

    invoke-virtual {v0, p0, v3, v4, v2}, Lai/onnxruntime/telemetry/HttpClient;->dispatchCallback(Ljava/lang/String;I[Ljava/lang/Object;[B)V

    return-void
.end method
