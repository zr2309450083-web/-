.class public Lpxb/android/axml/Axml$Node$Text;
.super Ljava/lang/Object;
.source "Axml.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lpxb/android/axml/Axml$Node;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Text"
.end annotation


# instance fields
.field public ln:I

.field public text:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Lpxb/android/axml/NodeVisitor;)V
    .locals 1

    .line 39
    iget v0, p0, Lpxb/android/axml/Axml$Node$Text;->ln:I

    iget-object p0, p0, Lpxb/android/axml/Axml$Node$Text;->text:Ljava/lang/String;

    invoke-virtual {p1, v0, p0}, Lpxb/android/axml/NodeVisitor;->text(ILjava/lang/String;)V

    return-void
.end method
