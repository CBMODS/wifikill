.class Lnet/ponury/wifikill/wifikill$8;
.super Ljava/lang/Object;
.source "wifikill.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/ponury/wifikill/wifikill;->setup_gui()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/ponury/wifikill/wifikill;


# direct methods
.method constructor <init>(Lnet/ponury/wifikill/wifikill;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lnet/ponury/wifikill/wifikill$8;->this$0:Lnet/ponury/wifikill/wifikill;

    .line 553
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2
    .param p1, "arg0"    # Landroid/view/View;

    .prologue
    const/4 v1, 0x1

    .line 556
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill$8;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v0, v1}, Lnet/ponury/wifikill/wifikill;->access$20(Lnet/ponury/wifikill/wifikill;Z)V

    .line 557
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill$8;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v0}, Lnet/ponury/wifikill/wifikill;->access$21(Lnet/ponury/wifikill/wifikill;)Landroid/widget/ToggleButton;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ToggleButton;->setChecked(Z)V

    .line 558
    return v1
.end method
