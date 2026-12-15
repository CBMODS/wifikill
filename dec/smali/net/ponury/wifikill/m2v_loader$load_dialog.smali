.class public Lnet/ponury/wifikill/m2v_loader$load_dialog;
.super Landroid/app/Dialog;
.source "m2v_loader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/ponury/wifikill/m2v_loader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "load_dialog"
.end annotation


# instance fields
.field final synthetic this$0:Lnet/ponury/wifikill/m2v_loader;


# direct methods
.method public constructor <init>(Lnet/ponury/wifikill/m2v_loader;)V
    .locals 1

    .prologue
    .line 38
    iput-object p1, p0, Lnet/ponury/wifikill/m2v_loader$load_dialog;->this$0:Lnet/ponury/wifikill/m2v_loader;

    .line 35
    invoke-static {p1}, Lnet/ponury/wifikill/m2v_loader;->access$3(Lnet/ponury/wifikill/m2v_loader;)Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 36
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/m2v_loader$load_dialog;->requestWindowFeature(I)Z

    .line 37
    const/high16 v0, 0x7f030000

    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/m2v_loader$load_dialog;->setContentView(I)V

    return-void
.end method
