.class public Lnet/ponury/wifikill/WFKSearch$search_dialog;
.super Landroid/app/Dialog;
.source "WFKSearch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/ponury/wifikill/WFKSearch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "search_dialog"
.end annotation


# instance fields
.field final synthetic this$0:Lnet/ponury/wifikill/WFKSearch;


# direct methods
.method public constructor <init>(Lnet/ponury/wifikill/WFKSearch;)V
    .locals 1

    .prologue
    .line 67
    iput-object p1, p0, Lnet/ponury/wifikill/WFKSearch$search_dialog;->this$0:Lnet/ponury/wifikill/WFKSearch;

    .line 64
    invoke-static {p1}, Lnet/ponury/wifikill/WFKSearch;->access$0(Lnet/ponury/wifikill/WFKSearch;)Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 65
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/WFKSearch$search_dialog;->requestWindowFeature(I)Z

    .line 66
    const v0, 0x7f030002

    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/WFKSearch$search_dialog;->setContentView(I)V

    return-void
.end method
