.class public Lcom/wind/meditor/core/ManifestEditor;
.super Ljava/lang/Object;
.source "ManifestEditor.java"


# instance fields
.field private inputStream:Ljava/io/InputStream;

.field private needClosedStream:Z

.field private outputStream:Ljava/io/OutputStream;

.field private properties:Lcom/wind/meditor/property/ModificationProperty;


# direct methods
.method static bridge synthetic -$$Nest$fgetproperties(Lcom/wind/meditor/core/ManifestEditor;)Lcom/wind/meditor/property/ModificationProperty;
    .locals 0

    iget-object p0, p0, Lcom/wind/meditor/core/ManifestEditor;->properties:Lcom/wind/meditor/property/ModificationProperty;

    return-object p0
.end method

.method public constructor <init>(Ljava/io/InputStream;Ljava/io/OutputStream;Lcom/wind/meditor/property/ModificationProperty;)V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 28
    iput-boolean v0, p0, Lcom/wind/meditor/core/ManifestEditor;->needClosedStream:Z

    .line 44
    iput-object p3, p0, Lcom/wind/meditor/core/ManifestEditor;->properties:Lcom/wind/meditor/property/ModificationProperty;

    .line 45
    iput-object p1, p0, Lcom/wind/meditor/core/ManifestEditor;->inputStream:Ljava/io/InputStream;

    .line 46
    iput-object p2, p0, Lcom/wind/meditor/core/ManifestEditor;->outputStream:Ljava/io/OutputStream;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/wind/meditor/property/ModificationProperty;)V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 28
    iput-boolean v0, p0, Lcom/wind/meditor/core/ManifestEditor;->needClosedStream:Z

    .line 32
    iput-object p3, p0, Lcom/wind/meditor/core/ManifestEditor;->properties:Lcom/wind/meditor/property/ModificationProperty;

    .line 34
    :try_start_0
    new-instance p3, Ljava/io/FileInputStream;

    invoke-direct {p3, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    iput-object p3, p0, Lcom/wind/meditor/core/ManifestEditor;->inputStream:Ljava/io/InputStream;

    .line 35
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/wind/meditor/core/ManifestEditor;->outputStream:Ljava/io/OutputStream;
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 37
    invoke-virtual {p1}, Ljava/io/FileNotFoundException;->printStackTrace()V

    :goto_0
    const/4 p1, 0x1

    .line 39
    iput-boolean p1, p0, Lcom/wind/meditor/core/ManifestEditor;->needClosedStream:Z

    return-void
.end method


# virtual methods
.method public processManifest()V
    .locals 4

    .line 50
    iget-object v0, p0, Lcom/wind/meditor/core/ManifestEditor;->inputStream:Ljava/io/InputStream;

    if-eqz v0, :cond_3

    iget-object v1, p0, Lcom/wind/meditor/core/ManifestEditor;->outputStream:Ljava/io/OutputStream;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/wind/meditor/core/ManifestEditor;->properties:Lcom/wind/meditor/property/ModificationProperty;

    if-nez v1, :cond_0

    goto :goto_3

    .line 56
    :cond_0
    invoke-static {v0}, Lcom/wind/meditor/utils/Utils;->getBytesFromInputStream(Ljava/io/InputStream;)[B

    move-result-object v0

    .line 58
    new-instance v1, Lpxb/android/axml/AxmlReader;

    invoke-direct {v1, v0}, Lpxb/android/axml/AxmlReader;-><init>([B)V

    .line 59
    new-instance v0, Lpxb/android/axml/AxmlWriter;

    invoke-direct {v0}, Lpxb/android/axml/AxmlWriter;-><init>()V

    .line 62
    :try_start_0
    new-instance v2, Lcom/wind/meditor/core/ManifestEditor$1;

    invoke-direct {v2, p0, v0}, Lcom/wind/meditor/core/ManifestEditor$1;-><init>(Lcom/wind/meditor/core/ManifestEditor;Lpxb/android/axml/NodeVisitor;)V

    invoke-virtual {v1, v2}, Lpxb/android/axml/AxmlReader;->accept(Lpxb/android/axml/AxmlVisitor;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 70
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 74
    :goto_0
    :try_start_1
    invoke-virtual {v0}, Lpxb/android/axml/AxmlWriter;->toByteArray()[B

    move-result-object v0

    .line 75
    iget-object v1, p0, Lcom/wind/meditor/core/ManifestEditor;->outputStream:Ljava/io/OutputStream;

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 80
    iget-boolean v0, p0, Lcom/wind/meditor/core/ManifestEditor;->needClosedStream:Z

    if-eqz v0, :cond_1

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_2

    :catch_1
    move-exception v0

    .line 78
    :try_start_2
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 80
    iget-boolean v0, p0, Lcom/wind/meditor/core/ManifestEditor;->needClosedStream:Z

    if-eqz v0, :cond_1

    .line 81
    :goto_1
    iget-object v0, p0, Lcom/wind/meditor/core/ManifestEditor;->inputStream:Ljava/io/InputStream;

    invoke-static {v0}, Lcom/wind/meditor/utils/Utils;->close(Ljava/io/Closeable;)V

    .line 82
    iget-object p0, p0, Lcom/wind/meditor/core/ManifestEditor;->outputStream:Ljava/io/OutputStream;

    invoke-static {p0}, Lcom/wind/meditor/utils/Utils;->close(Ljava/io/Closeable;)V

    :cond_1
    return-void

    .line 80
    :goto_2
    iget-boolean v1, p0, Lcom/wind/meditor/core/ManifestEditor;->needClosedStream:Z

    if-eqz v1, :cond_2

    .line 81
    iget-object v1, p0, Lcom/wind/meditor/core/ManifestEditor;->inputStream:Ljava/io/InputStream;

    invoke-static {v1}, Lcom/wind/meditor/utils/Utils;->close(Ljava/io/Closeable;)V

    .line 82
    iget-object p0, p0, Lcom/wind/meditor/core/ManifestEditor;->outputStream:Ljava/io/OutputStream;

    invoke-static {p0}, Lcom/wind/meditor/utils/Utils;->close(Ljava/io/Closeable;)V

    .line 84
    :cond_2
    throw v0

    .line 51
    :cond_3
    :goto_3
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/wind/meditor/core/ManifestEditor;->outputStream:Ljava/io/OutputStream;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget-object p0, p0, Lcom/wind/meditor/core/ManifestEditor;->properties:Lcom/wind/meditor/property/ModificationProperty;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " processManifest failed , inputStream = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " outputStream="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " properties = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/wind/meditor/utils/Log;->i(Ljava/lang/String;)V

    return-void
.end method
