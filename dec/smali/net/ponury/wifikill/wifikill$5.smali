.class Lnet/ponury/wifikill/wifikill$5;
.super Ljava/lang/Object;
.source "wifikill.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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
    iput-object p1, p0, Lnet/ponury/wifikill/wifikill$5;->this$0:Lnet/ponury/wifikill/wifikill;

    .line 521
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3
    .param p1, "arg0"    # Landroid/view/View;

    .prologue
    .line 525
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill$5;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v0}, Lnet/ponury/wifikill/wifikill;->access$1(Lnet/ponury/wifikill/wifikill;)Lnet/ponury/wifikill/WFKService;

    move-result-object v0

    invoke-virtual {v0}, Lnet/ponury/wifikill/WFKService;->stop_search()V

    .line 526
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill$5;->this$0:Lnet/ponury/wifikill/wifikill;

    iget-object v0, v0, Lnet/ponury/wifikill/wifikill;->C:Landroid/content/Context;

    const-string v1, "Stopping search, will restart after some delay :)"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 527
    return-void
.end method
