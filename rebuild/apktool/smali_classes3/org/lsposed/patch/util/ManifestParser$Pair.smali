.class public Lorg/lsposed/patch/util/ManifestParser$Pair;
.super Ljava/lang/Object;
.source "ManifestParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lsposed/patch/util/ManifestParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Pair"
.end annotation


# instance fields
.field public appComponentFactory:Ljava/lang/String;

.field public minSdkVersion:I

.field public packageName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    iput-object p1, p0, Lorg/lsposed/patch/util/ManifestParser$Pair;->packageName:Ljava/lang/String;

    .line 89
    iput-object p2, p0, Lorg/lsposed/patch/util/ManifestParser$Pair;->appComponentFactory:Ljava/lang/String;

    .line 90
    iput p3, p0, Lorg/lsposed/patch/util/ManifestParser$Pair;->minSdkVersion:I

    return-void
.end method
