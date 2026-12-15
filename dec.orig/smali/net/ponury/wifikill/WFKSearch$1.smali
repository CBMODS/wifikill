.class Lnet/ponury/wifikill/WFKSearch$1;
.super Ljava/lang/Object;
.source "WFKSearch.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/ponury/wifikill/WFKSearch;->show()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/ponury/wifikill/WFKSearch;


# direct methods
.method constructor <init>(Lnet/ponury/wifikill/WFKSearch;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lnet/ponury/wifikill/WFKSearch$1;->this$0:Lnet/ponury/wifikill/WFKSearch;

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 38
    iget-object v2, p0, Lnet/ponury/wifikill/WFKSearch$1;->this$0:Lnet/ponury/wifikill/WFKSearch;

    invoke-static {v2}, Lnet/ponury/wifikill/WFKSearch;->access$1(Lnet/ponury/wifikill/WFKSearch;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 39
    .local v1, "s":Ljava/lang/String;
    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 40
    iget-object v2, p0, Lnet/ponury/wifikill/WFKSearch$1;->this$0:Lnet/ponury/wifikill/WFKSearch;

    invoke-static {v2}, Lnet/ponury/wifikill/WFKSearch;->access$2(Lnet/ponury/wifikill/WFKSearch;)Lnet/ponury/wifikill/WFKSearch$search_dialog;

    move-result-object v2

    invoke-virtual {v2}, Lnet/ponury/wifikill/WFKSearch$search_dialog;->dismiss()V

    .line 50
    :goto_0
    return-void

    .line 44
    :cond_0
    iget-object v2, p0, Lnet/ponury/wifikill/WFKSearch$1;->this$0:Lnet/ponury/wifikill/WFKSearch;

    invoke-static {v2}, Lnet/ponury/wifikill/WFKSearch;->access$3(Lnet/ponury/wifikill/WFKSearch;)Lnet/ponury/wifikill/WFKAdapter;

    move-result-object v2

    invoke-virtual {v2, v1}, Lnet/ponury/wifikill/WFKAdapter;->find(Ljava/lang/String;)I

    move-result v0

    .line 45
    .local v0, "pos":I
    const/4 v2, -0x1

    if-ne v0, v2, :cond_1

    .line 46
    iget-object v2, p0, Lnet/ponury/wifikill/WFKSearch$1;->this$0:Lnet/ponury/wifikill/WFKSearch;

    invoke-static {v2}, Lnet/ponury/wifikill/WFKSearch;->access$0(Lnet/ponury/wifikill/WFKSearch;)Landroid/content/Context;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "not found"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 49
    :goto_1
    iget-object v2, p0, Lnet/ponury/wifikill/WFKSearch$1;->this$0:Lnet/ponury/wifikill/WFKSearch;

    invoke-static {v2}, Lnet/ponury/wifikill/WFKSearch;->access$2(Lnet/ponury/wifikill/WFKSearch;)Lnet/ponury/wifikill/WFKSearch$search_dialog;

    move-result-object v2

    invoke-virtual {v2}, Lnet/ponury/wifikill/WFKSearch$search_dialog;->dismiss()V

    goto :goto_0

    .line 48
    :cond_1
    iget-object v2, p0, Lnet/ponury/wifikill/WFKSearch$1;->this$0:Lnet/ponury/wifikill/WFKSearch;

    invoke-static {v2}, Lnet/ponury/wifikill/WFKSearch;->access$4(Lnet/ponury/wifikill/WFKSearch;)Landroid/widget/ListView;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/ListView;->setSelection(I)V

    goto :goto_1
.end method
