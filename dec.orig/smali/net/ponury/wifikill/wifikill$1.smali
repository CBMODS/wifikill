.class Lnet/ponury/wifikill/wifikill$1;
.super Ljava/lang/Object;
.source "wifikill.java"

# interfaces
.implements Landroid/content/ServiceConnection;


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
    iput-object p1, p0, Lnet/ponury/wifikill/wifikill$1;->this$0:Lnet/ponury/wifikill/wifikill;

    .line 230
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 6
    .param p1, "arg0"    # Landroid/content/ComponentName;
    .param p2, "binder"    # Landroid/os/IBinder;

    .prologue
    .line 237
    const-string v2, "WiFiKill"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "binder = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    move-object v0, p2

    check-cast v0, Lnet/ponury/wifikill/WFKService$WFKBinder;

    move-object v1, v0

    .line 239
    .local v1, "b":Lnet/ponury/wifikill/WFKService$WFKBinder;
    iget-object v2, p0, Lnet/ponury/wifikill/wifikill$1;->this$0:Lnet/ponury/wifikill/wifikill;

    iget-object v3, p0, Lnet/ponury/wifikill/wifikill$1;->this$0:Lnet/ponury/wifikill/wifikill;

    iget-object v3, v3, Lnet/ponury/wifikill/wifikill;->receiver:Landroid/os/ResultReceiver;

    invoke-virtual {v1, v3}, Lnet/ponury/wifikill/WFKService$WFKBinder;->getWFKService(Landroid/os/ResultReceiver;)Lnet/ponury/wifikill/WFKService;

    move-result-object v3

    invoke-static {v2, v3}, Lnet/ponury/wifikill/wifikill;->access$0(Lnet/ponury/wifikill/wifikill;Lnet/ponury/wifikill/WFKService;)V

    .line 241
    iget-object v2, p0, Lnet/ponury/wifikill/wifikill$1;->this$0:Lnet/ponury/wifikill/wifikill;

    iget-object v3, p0, Lnet/ponury/wifikill/wifikill$1;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v3}, Lnet/ponury/wifikill/wifikill;->access$1(Lnet/ponury/wifikill/wifikill;)Lnet/ponury/wifikill/WFKService;

    move-result-object v3

    iget-boolean v3, v3, Lnet/ponury/wifikill/WFKService;->running:Z

    invoke-static {v2, v3}, Lnet/ponury/wifikill/wifikill;->access$2(Lnet/ponury/wifikill/wifikill;Z)V

    .line 242
    iget-object v2, p0, Lnet/ponury/wifikill/wifikill$1;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v2}, Lnet/ponury/wifikill/wifikill;->access$3(Lnet/ponury/wifikill/wifikill;)Landroid/widget/ListView;

    move-result-object v2

    iget-object v3, p0, Lnet/ponury/wifikill/wifikill$1;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v3}, Lnet/ponury/wifikill/wifikill;->access$1(Lnet/ponury/wifikill/wifikill;)Lnet/ponury/wifikill/WFKService;

    move-result-object v3

    iget-object v3, v3, Lnet/ponury/wifikill/WFKService;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    invoke-virtual {v2, v3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 243
    iget-object v2, p0, Lnet/ponury/wifikill/wifikill$1;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v2}, Lnet/ponury/wifikill/wifikill;->access$3(Lnet/ponury/wifikill/wifikill;)Landroid/widget/ListView;

    move-result-object v2

    new-instance v3, Lnet/ponury/wifikill/Set_HW_Name;

    iget-object v4, p0, Lnet/ponury/wifikill/wifikill$1;->this$0:Lnet/ponury/wifikill/wifikill;

    iget-object v4, v4, Lnet/ponury/wifikill/wifikill;->C:Landroid/content/Context;

    iget-object v5, p0, Lnet/ponury/wifikill/wifikill$1;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v5}, Lnet/ponury/wifikill/wifikill;->access$1(Lnet/ponury/wifikill/wifikill;)Lnet/ponury/wifikill/WFKService;

    move-result-object v5

    iget-object v5, v5, Lnet/ponury/wifikill/WFKService;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    invoke-direct {v3, v4, v5}, Lnet/ponury/wifikill/Set_HW_Name;-><init>(Landroid/content/Context;Lnet/ponury/wifikill/WFKAdapter;)V

    invoke-virtual {v2, v3}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 246
    iget-object v2, p0, Lnet/ponury/wifikill/wifikill$1;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v2}, Lnet/ponury/wifikill/wifikill;->access$4(Lnet/ponury/wifikill/wifikill;)Lnet/ponury/wifikill/Wait;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 247
    iget-object v2, p0, Lnet/ponury/wifikill/wifikill$1;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v2}, Lnet/ponury/wifikill/wifikill;->access$4(Lnet/ponury/wifikill/wifikill;)Lnet/ponury/wifikill/Wait;

    move-result-object v2

    iget-object v2, v2, Lnet/ponury/wifikill/Wait;->wd:Lnet/ponury/wifikill/Wait$wait_dialog;

    invoke-virtual {v2}, Lnet/ponury/wifikill/Wait$wait_dialog;->dismiss()V

    .line 248
    iget-object v2, p0, Lnet/ponury/wifikill/wifikill$1;->this$0:Lnet/ponury/wifikill/wifikill;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lnet/ponury/wifikill/wifikill;->access$5(Lnet/ponury/wifikill/wifikill;Lnet/ponury/wifikill/Wait;)V

    .line 251
    :cond_0
    iget-object v2, p0, Lnet/ponury/wifikill/wifikill$1;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v2}, Lnet/ponury/wifikill/wifikill;->access$6(Lnet/ponury/wifikill/wifikill;)V

    .line 252
    iget-object v2, p0, Lnet/ponury/wifikill/wifikill$1;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v2}, Lnet/ponury/wifikill/wifikill;->access$7(Lnet/ponury/wifikill/wifikill;)V

    .line 253
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 2
    .param p1, "arg0"    # Landroid/content/ComponentName;

    .prologue
    .line 233
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill$1;->this$0:Lnet/ponury/wifikill/wifikill;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lnet/ponury/wifikill/wifikill;->access$0(Lnet/ponury/wifikill/wifikill;Lnet/ponury/wifikill/WFKService;)V

    .line 234
    return-void
.end method
