.class public final synthetic Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow$$ExternalSyntheticLambda31;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow$$ExternalSyntheticLambda31;->f$0:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow$$ExternalSyntheticLambda31;->f$0:Landroid/widget/EditText;

    invoke-static {p0, p1, p2, p3}, Lcom/yefeng/majmax/hookprobe/manager/AiFloatingWindow;->$r8$lambda$cPmFbzULG9ocG1Greo06WtUQDRo(Landroid/widget/EditText;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method
