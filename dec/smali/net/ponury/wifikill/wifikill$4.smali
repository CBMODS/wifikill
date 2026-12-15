.class Lnet/ponury/wifikill/wifikill$4;
.super Landroid/os/Handler;
.source "wifikill.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/ponury/wifikill/wifikill;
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
    iput-object p1, p0, Lnet/ponury/wifikill/wifikill$4;->this$0:Lnet/ponury/wifikill/wifikill;

    .line 448
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 6
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 450
    const-string v0, "WiFiKill"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "HM.WHAT = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 451
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 460
    :cond_0
    :goto_0
    return-void

    .line 453
    :pswitch_0
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill$4;->this$0:Lnet/ponury/wifikill/wifikill;

    iget-object v1, p0, Lnet/ponury/wifikill/wifikill$4;->this$0:Lnet/ponury/wifikill/wifikill;

    iget-object v1, v1, Lnet/ponury/wifikill/wifikill;->C:Landroid/content/Context;

    const-string v2, "Shutting down"

    const-string v3, "Please wait..."

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-static {v1, v2, v3, v4, v5}, Landroid/app/ProgressDialog;->show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZZ)Landroid/app/ProgressDialog;

    move-result-object v1

    invoke-static {v0, v1}, Lnet/ponury/wifikill/wifikill;->access$15(Lnet/ponury/wifikill/wifikill;Landroid/app/ProgressDialog;)V

    goto :goto_0

    .line 456
    :pswitch_1
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill$4;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v0}, Lnet/ponury/wifikill/wifikill;->access$16(Lnet/ponury/wifikill/wifikill;)Landroid/app/ProgressDialog;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnet/ponury/wifikill/wifikill$4;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v0}, Lnet/ponury/wifikill/wifikill;->access$16(Lnet/ponury/wifikill/wifikill;)Landroid/app/ProgressDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 457
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill$4;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v0}, Lnet/ponury/wifikill/wifikill;->access$16(Lnet/ponury/wifikill/wifikill;)Landroid/app/ProgressDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    goto :goto_0

    .line 451
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
