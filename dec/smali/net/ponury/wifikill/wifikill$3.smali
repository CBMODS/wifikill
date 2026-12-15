.class Lnet/ponury/wifikill/wifikill$3;
.super Landroid/os/ResultReceiver;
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
.method constructor <init>(Lnet/ponury/wifikill/wifikill;Landroid/os/Handler;)V
    .locals 0
    .param p2, "$anonymous0"    # Landroid/os/Handler;

    .prologue
    .line 1
    iput-object p1, p0, Lnet/ponury/wifikill/wifikill$3;->this$0:Lnet/ponury/wifikill/wifikill;

    .line 314
    invoke-direct {p0, p2}, Landroid/os/ResultReceiver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method protected onReceiveResult(ILandroid/os/Bundle;)V
    .locals 5
    .param p1, "resultCode"    # I
    .param p2, "resultData"    # Landroid/os/Bundle;

    .prologue
    const/4 v4, 0x0

    .line 317
    const-string v1, "WiFiKill"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ResultReceiver: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 318
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    .line 319
    .local v0, "msg":Landroid/os/Message;
    invoke-virtual {v0, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 321
    const/16 v1, 0x9
    if-ne p1, v1, :not_info
    iget-object v1, p0, Lnet/ponury/wifikill/wifikill$3;->this$0:Lnet/ponury/wifikill/wifikill;
    invoke-static {v1}, Lnet/ponury/wifikill/wifikill;->access$14(Lnet/ponury/wifikill/wifikill;)Landroid/os/Handler;
    move-result-object v1
    invoke-virtual {v1, v0}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V
    return-void
    :not_info
    sparse-switch p1, :sswitch_data_0

    .line 344
    const-string v1, "WiFiKill"

    const-string v2, "Unknown resultcode?!"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 347
    :goto_0
    :sswitch_0
    iget-object v1, p0, Lnet/ponury/wifikill/wifikill$3;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v1}, Lnet/ponury/wifikill/wifikill;->access$14(Lnet/ponury/wifikill/wifikill;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 348
    return-void

    .line 323
    :sswitch_1
    iget-object v1, p0, Lnet/ponury/wifikill/wifikill$3;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v1, v4}, Lnet/ponury/wifikill/wifikill;->access$2(Lnet/ponury/wifikill/wifikill;Z)V

    .line 324
    const/4 v0, 0x0

    .line 325
    goto :goto_0

    .line 327
    :sswitch_2
    iget-object v1, p0, Lnet/ponury/wifikill/wifikill$3;->this$0:Lnet/ponury/wifikill/wifikill;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lnet/ponury/wifikill/wifikill;->access$2(Lnet/ponury/wifikill/wifikill;Z)V

    .line 328
    const/4 v0, 0x0

    .line 329
    goto :goto_0

    .line 331
    :sswitch_3
    iget-object v1, p0, Lnet/ponury/wifikill/wifikill$3;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v1}, Lnet/ponury/wifikill/wifikill;->access$12(Lnet/ponury/wifikill/wifikill;)Landroid/widget/TextView;

    move-result-object v1

    const-string v2, "0"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 332
    iget-object v1, p0, Lnet/ponury/wifikill/wifikill$3;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v1}, Lnet/ponury/wifikill/wifikill;->access$13(Lnet/ponury/wifikill/wifikill;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 335
    :sswitch_4
    iget-object v1, p0, Lnet/ponury/wifikill/wifikill$3;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v1}, Lnet/ponury/wifikill/wifikill;->access$13(Lnet/ponury/wifikill/wifikill;)Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 338
    :sswitch_5
    iget-object v1, p0, Lnet/ponury/wifikill/wifikill$3;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v1}, Lnet/ponury/wifikill/wifikill;->access$12(Lnet/ponury/wifikill/wifikill;)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "scan"

    invoke-virtual {p2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 339
    iget-object v1, p0, Lnet/ponury/wifikill/wifikill$3;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v1}, Lnet/ponury/wifikill/wifikill;->access$13(Lnet/ponury/wifikill/wifikill;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 321
    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_1
        0x1 -> :sswitch_2
        0x10 -> :sswitch_3
        0x11 -> :sswitch_5
        0x12 -> :sswitch_4
        0x13 -> :sswitch_0
    .end sparse-switch
.end method
