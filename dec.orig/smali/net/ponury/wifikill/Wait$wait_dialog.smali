.class public Lnet/ponury/wifikill/Wait$wait_dialog;
.super Landroid/app/Dialog;
.source "Wait.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/ponury/wifikill/Wait;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "wait_dialog"
.end annotation


# instance fields
.field final synthetic this$0:Lnet/ponury/wifikill/Wait;


# direct methods
.method public constructor <init>(Lnet/ponury/wifikill/Wait;)V
    .locals 1

    .prologue
    .line 26
    iput-object p1, p0, Lnet/ponury/wifikill/Wait$wait_dialog;->this$0:Lnet/ponury/wifikill/Wait;

    .line 22
    invoke-static {p1}, Lnet/ponury/wifikill/Wait;->access$0(Lnet/ponury/wifikill/Wait;)Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 23
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/Wait$wait_dialog;->requestWindowFeature(I)Z

    .line 25
    const v0, 0x7f030005

    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/Wait$wait_dialog;->setContentView(I)V

    return-void
.end method
