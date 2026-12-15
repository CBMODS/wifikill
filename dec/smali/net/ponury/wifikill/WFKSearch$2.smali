.class Lnet/ponury/wifikill/WFKSearch$2;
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
    iput-object p1, p0, Lnet/ponury/wifikill/WFKSearch$2;->this$0:Lnet/ponury/wifikill/WFKSearch;

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "arg0"    # Landroid/view/View;

    .prologue
    .line 56
    iget-object v0, p0, Lnet/ponury/wifikill/WFKSearch$2;->this$0:Lnet/ponury/wifikill/WFKSearch;

    invoke-static {v0}, Lnet/ponury/wifikill/WFKSearch;->access$2(Lnet/ponury/wifikill/WFKSearch;)Lnet/ponury/wifikill/WFKSearch$search_dialog;

    move-result-object v0

    invoke-virtual {v0}, Lnet/ponury/wifikill/WFKSearch$search_dialog;->dismiss()V

    .line 57
    return-void
.end method
