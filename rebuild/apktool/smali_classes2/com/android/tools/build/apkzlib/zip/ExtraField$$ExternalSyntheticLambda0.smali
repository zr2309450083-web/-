.class public final synthetic Lcom/android/tools/build/apkzlib/zip/ExtraField$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/tools/build/apkzlib/zip/ExtraField$SegmentFactory;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final make(I[B)Lcom/android/tools/build/apkzlib/zip/ExtraField$Segment;
    .locals 0

    .line 0
    new-instance p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$AlignmentSegment;

    invoke-direct {p0, p1, p2}, Lcom/android/tools/build/apkzlib/zip/ExtraField$AlignmentSegment;-><init>(I[B)V

    check-cast p0, Lcom/android/tools/build/apkzlib/zip/ExtraField$Segment;

    return-object p0
.end method
