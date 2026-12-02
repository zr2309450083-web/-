.class Lpxb/android/axml/AxmlWriter$1;
.super Ljava/lang/Object;
.source "AxmlWriter.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lpxb/android/axml/AxmlWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lpxb/android/axml/AxmlWriter$Attr;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 48
    check-cast p1, Lpxb/android/axml/AxmlWriter$Attr;

    check-cast p2, Lpxb/android/axml/AxmlWriter$Attr;

    invoke-virtual {p0, p1, p2}, Lpxb/android/axml/AxmlWriter$1;->compare(Lpxb/android/axml/AxmlWriter$Attr;Lpxb/android/axml/AxmlWriter$Attr;)I

    move-result p0

    return p0
.end method

.method public compare(Lpxb/android/axml/AxmlWriter$Attr;Lpxb/android/axml/AxmlWriter$Attr;)I
    .locals 3

    .line 52
    iget p0, p1, Lpxb/android/axml/AxmlWriter$Attr;->resourceId:I

    iget v0, p2, Lpxb/android/axml/AxmlWriter$Attr;->resourceId:I

    sub-int/2addr p0, v0

    if-nez p0, :cond_5

    .line 54
    iget-object p0, p1, Lpxb/android/axml/AxmlWriter$Attr;->name:Lpxb/android/StringItem;

    iget-object p0, p0, Lpxb/android/StringItem;->data:Ljava/lang/String;

    iget-object v0, p2, Lpxb/android/axml/AxmlWriter$Attr;->name:Lpxb/android/StringItem;

    iget-object v0, v0, Lpxb/android/StringItem;->data:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_5

    .line 56
    iget-object p0, p1, Lpxb/android/axml/AxmlWriter$Attr;->ns:Lpxb/android/StringItem;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p0, :cond_0

    move p0, v0

    goto :goto_0

    :cond_0
    move p0, v1

    .line 57
    :goto_0
    iget-object v2, p2, Lpxb/android/axml/AxmlWriter$Attr;->ns:Lpxb/android/StringItem;

    if-nez v2, :cond_1

    move v2, v0

    goto :goto_1

    :cond_1
    move v2, v1

    :goto_1
    if-eqz p0, :cond_3

    if-eqz v2, :cond_2

    move p0, v1

    goto :goto_2

    :cond_2
    const/4 p0, -0x1

    goto :goto_2

    :cond_3
    if-eqz v2, :cond_4

    move p0, v0

    goto :goto_2

    .line 68
    :cond_4
    iget-object p0, p1, Lpxb/android/axml/AxmlWriter$Attr;->ns:Lpxb/android/StringItem;

    iget-object p0, p0, Lpxb/android/StringItem;->data:Ljava/lang/String;

    iget-object p1, p2, Lpxb/android/axml/AxmlWriter$Attr;->ns:Lpxb/android/StringItem;

    iget-object p1, p1, Lpxb/android/StringItem;->data:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    :cond_5
    :goto_2
    return p0
.end method
