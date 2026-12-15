.class Lnet/ponury/wifikill/wifikill$6;
.super Ljava/lang/Object;
.source "wifikill.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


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
    iput-object p1, p0, Lnet/ponury/wifikill/wifikill$6;->this$0:Lnet/ponury/wifikill/wifikill;

    .line 533
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 4
    .param p1, "arg0"    # Landroid/widget/CompoundButton;
    .param p2, "arg1"    # Z

    .prologue
    .line 536
    iget-object v1, p0, Lnet/ponury/wifikill/wifikill$6;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v1}, Lnet/ponury/wifikill/wifikill;->access$1(Lnet/ponury/wifikill/wifikill;)Lnet/ponury/wifikill/WFKService;

    move-result-object v1

    iput-boolean p2, v1, Lnet/ponury/wifikill/WFKService;->killall:Z

    .line 538
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lnet/ponury/wifikill/wifikill$6;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v1}, Lnet/ponury/wifikill/wifikill;->access$1(Lnet/ponury/wifikill/wifikill;)Lnet/ponury/wifikill/WFKService;

    move-result-object v1

    iget-object v1, v1, Lnet/ponury/wifikill/WFKService;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    invoke-virtual {v1}, Lnet/ponury/wifikill/WFKAdapter;->getCount()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 541
    iget-object v1, p0, Lnet/ponury/wifikill/wifikill$6;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v1}, Lnet/ponury/wifikill/wifikill;->access$1(Lnet/ponury/wifikill/wifikill;)Lnet/ponury/wifikill/WFKService;

    move-result-object v1

    iget-object v1, v1, Lnet/ponury/wifikill/WFKService;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    invoke-virtual {v1}, Lnet/ponury/wifikill/WFKAdapter;->notifyDataSetChanged()V

    .line 542
    iget-object v1, p0, Lnet/ponury/wifikill/wifikill$6;->this$0:Lnet/ponury/wifikill/wifikill;

    iget-object v1, v1, Lnet/ponury/wifikill/wifikill;->C:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    if-eqz p2, :cond_1

    const-string v3, "Disabled"

    :goto_1
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, " all "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lnet/ponury/wifikill/wifikill$6;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v3}, Lnet/ponury/wifikill/wifikill;->access$1(Lnet/ponury/wifikill/wifikill;)Lnet/ponury/wifikill/WFKService;

    move-result-object v3

    iget v3, v3, Lnet/ponury/wifikill/WFKService;->dev_count:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " devices!"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 543
    return-void

    .line 539
    :cond_0
    iget-object v1, p0, Lnet/ponury/wifikill/wifikill$6;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v1, v0, p2}, Lnet/ponury/wifikill/wifikill;->access$11(Lnet/ponury/wifikill/wifikill;IZ)V

    .line 538
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 542
    :cond_1
    const-string v3, "Enabled"

    goto :goto_1
.end method
