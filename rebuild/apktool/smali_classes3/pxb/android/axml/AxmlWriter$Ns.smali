.class Lpxb/android/axml/AxmlWriter$Ns;
.super Ljava/lang/Object;
.source "AxmlWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lpxb/android/axml/AxmlWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Ns"
.end annotation


# instance fields
.field ln:I

.field prefix:Lpxb/android/StringItem;

.field uri:Lpxb/android/StringItem;


# direct methods
.method public constructor <init>(Lpxb/android/StringItem;Lpxb/android/StringItem;I)V
    .locals 0

    .line 287
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 288
    iput-object p1, p0, Lpxb/android/axml/AxmlWriter$Ns;->prefix:Lpxb/android/StringItem;

    .line 289
    iput-object p2, p0, Lpxb/android/axml/AxmlWriter$Ns;->uri:Lpxb/android/StringItem;

    .line 290
    iput p3, p0, Lpxb/android/axml/AxmlWriter$Ns;->ln:I

    return-void
.end method
