.class Lnet/ponury/wifikill/wifikill$2;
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
    iput-object p1, p0, Lnet/ponury/wifikill/wifikill$2;->this$0:Lnet/ponury/wifikill/wifikill;

    .line 256
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 11
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    const/4 v10, 0x1

    const/4 v8, 0x0

    .line 258
    if-nez p1, :cond_info_check
    goto :cond_original

    :cond_info_check
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;
    move-result-object v6
    const-string v7, "friendly"
    invoke-virtual {v6, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    if-eqz v7, :cond_2
    const-string v8, "IP"
    invoke-virtual {v6, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    const-string v9, "manufacturer"
    invoke-virtual {v6, v9}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v9
    const-string v10, "model"
    invoke-virtual {v6, v10}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v10
    iget-object v6, p0, Lnet/ponury/wifikill/wifikill$2;->this$0:Lnet/ponury/wifikill/wifikill;
    invoke-static {v6}, Lnet/ponury/wifikill/wifikill;->access$1(Lnet/ponury/wifikill/wifikill;)Lnet/ponury/wifikill/WFKService;
    move-result-object v6
    iget-object v6, v6, Lnet/ponury/wifikill/WFKService;->adapter:Lnet/ponury/wifikill/WFKAdapter;
    invoke-virtual {v6, v8, v7, v9, v10}, Lnet/ponury/wifikill/WFKAdapter;->updateInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    return-void

    :cond_original

    .line 259
    iget-object v6, p0, Lnet/ponury/wifikill/wifikill$2;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v6}, Lnet/ponury/wifikill/wifikill;->access$8(Lnet/ponury/wifikill/wifikill;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 260
    iget-object v6, p0, Lnet/ponury/wifikill/wifikill$2;->this$0:Lnet/ponury/wifikill/wifikill;

    iget-object v6, v6, Lnet/ponury/wifikill/wifikill;->C:Landroid/content/Context;

    const-string v7, "WiFiKill Service started"

    invoke-static {v6, v7, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v6

    invoke-virtual {v6}, Landroid/widget/Toast;->show()V

    .line 268
    :goto_0
    iget-object v6, p0, Lnet/ponury/wifikill/wifikill$2;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v6}, Lnet/ponury/wifikill/wifikill;->access$1(Lnet/ponury/wifikill/wifikill;)Lnet/ponury/wifikill/WFKService;

    move-result-object v6

    iget-object v6, v6, Lnet/ponury/wifikill/WFKService;->error:Ljava/lang/String;

    if-eqz v6, :cond_0

    iget-object v6, p0, Lnet/ponury/wifikill/wifikill$2;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v6}, Lnet/ponury/wifikill/wifikill;->access$1(Lnet/ponury/wifikill/wifikill;)Lnet/ponury/wifikill/WFKService;

    move-result-object v6

    iget-object v6, v6, Lnet/ponury/wifikill/WFKService;->error:Ljava/lang/String;

    const-string v7, "Service Stopped"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 269
    new-instance v6, Lnet/ponury/wifikill/WFKAlert;

    iget-object v7, p0, Lnet/ponury/wifikill/wifikill$2;->this$0:Lnet/ponury/wifikill/wifikill;

    iget-object v7, v7, Lnet/ponury/wifikill/wifikill;->C:Landroid/content/Context;

    const-string v8, "Service Error"

    iget-object v9, p0, Lnet/ponury/wifikill/wifikill$2;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v9}, Lnet/ponury/wifikill/wifikill;->access$1(Lnet/ponury/wifikill/wifikill;)Lnet/ponury/wifikill/WFKService;

    move-result-object v9

    iget-object v9, v9, Lnet/ponury/wifikill/WFKService;->error:Ljava/lang/String;

    invoke-direct {v6, v7, v8, v9}, Lnet/ponury/wifikill/WFKAlert;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 311
    :cond_0
    :goto_1
    return-void

    .line 262
    :cond_1
    iget-object v6, p0, Lnet/ponury/wifikill/wifikill$2;->this$0:Lnet/ponury/wifikill/wifikill;

    iget-object v6, v6, Lnet/ponury/wifikill/wifikill;->C:Landroid/content/Context;

    const-string v7, "WiFiKill Service stopped"

    invoke-static {v6, v7, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v6

    invoke-virtual {v6}, Landroid/widget/Toast;->show()V

    .line 263
    iget-object v6, p0, Lnet/ponury/wifikill/wifikill$2;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v6}, Lnet/ponury/wifikill/wifikill;->access$9(Lnet/ponury/wifikill/wifikill;)V

    .line 264
    iget-object v6, p0, Lnet/ponury/wifikill/wifikill$2;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v6}, Lnet/ponury/wifikill/wifikill;->access$1(Lnet/ponury/wifikill/wifikill;)Lnet/ponury/wifikill/WFKService;

    move-result-object v6

    iget-object v6, v6, Lnet/ponury/wifikill/WFKService;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    monitor-enter v6

    .line 265
    :try_start_0
    iget-object v7, p0, Lnet/ponury/wifikill/wifikill$2;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v7}, Lnet/ponury/wifikill/wifikill;->access$1(Lnet/ponury/wifikill/wifikill;)Lnet/ponury/wifikill/WFKService;

    move-result-object v7

    iget-object v7, v7, Lnet/ponury/wifikill/WFKService;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    invoke-virtual {v7}, Lnet/ponury/wifikill/WFKAdapter;->clear()V

    .line 264
    monitor-exit v6

    goto :goto_0

    :catchall_0
    move-exception v7

    monitor-exit v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v7

    .line 275
    :cond_2
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    const-string v7, "IP"

    invoke-virtual {v6, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .local v4, "s":Ljava/lang/String;
    if-eqz v4, :cond_6

    .line 276
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    const-string v7, "HW"

    invoke-virtual {v6, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 277
    .local v0, "hw":Ljava/lang/String;
    const-string v6, ":"

    const-string v7, ""

    invoke-virtual {v0, v6, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x6

    invoke-virtual {v6, v8, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 278
    .local v1, "hwp":Ljava/lang/String;
    const/4 v5, 0x0

    .line 280
    .local v5, "vendor":Ljava/lang/String;
    sget-object v6, Lnet/ponury/wifikill/wifikill;->m2v:Ljava/util/HashMap;

    if-eqz v6, :cond_3

    .line 281
    sget-object v6, Lnet/ponury/wifikill/wifikill;->m2v:Ljava/util/HashMap;

    invoke-virtual {v6, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .end local v5    # "vendor":Ljava/lang/String;
    check-cast v5, Ljava/lang/String;

    .line 283
    .restart local v5    # "vendor":Ljava/lang/String;
    :cond_3
    if-nez v5, :cond_4

    .line 284
    const-string v5, "unknown vendor"

    .line 286
    :cond_4
    const-string v6, "WiFiKill"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v8, " DEVICE FOUND=["

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v8

    const-string v9, "IP"

    invoke-virtual {v8, v9}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ")]"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 287
    iget-object v6, p0, Lnet/ponury/wifikill/wifikill$2;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v6, v0}, Lnet/ponury/wifikill/wifikill;->access$10(Lnet/ponury/wifikill/wifikill;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 289
    .local v2, "name":Ljava/lang/String;
    iget-object v6, p0, Lnet/ponury/wifikill/wifikill$2;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v6}, Lnet/ponury/wifikill/wifikill;->access$1(Lnet/ponury/wifikill/wifikill;)Lnet/ponury/wifikill/WFKService;

    move-result-object v6

    iget-object v6, v6, Lnet/ponury/wifikill/WFKService;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    monitor-enter v6

    .line 290
    :try_start_1
    iget-object v7, p0, Lnet/ponury/wifikill/wifikill$2;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v7}, Lnet/ponury/wifikill/wifikill;->access$1(Lnet/ponury/wifikill/wifikill;)Lnet/ponury/wifikill/WFKService;

    move-result-object v7

    iget-object v7, v7, Lnet/ponury/wifikill/WFKService;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    invoke-virtual {v7, v2, v4, v0, v5}, Lnet/ponury/wifikill/WFKAdapter;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 291
    .local v3, "pos":I
    iget-object v7, p0, Lnet/ponury/wifikill/wifikill$2;->this$0:Lnet/ponury/wifikill/wifikill;

    iget-object v8, p0, Lnet/ponury/wifikill/wifikill$2;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v8}, Lnet/ponury/wifikill/wifikill;->access$1(Lnet/ponury/wifikill/wifikill;)Lnet/ponury/wifikill/WFKService;

    move-result-object v8

    iget-boolean v8, v8, Lnet/ponury/wifikill/WFKService;->killall:Z

    invoke-static {v7, v3, v8}, Lnet/ponury/wifikill/wifikill;->access$11(Lnet/ponury/wifikill/wifikill;IZ)V

    .line 293
    iget-object v7, p0, Lnet/ponury/wifikill/wifikill$2;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v7}, Lnet/ponury/wifikill/wifikill;->access$1(Lnet/ponury/wifikill/wifikill;)Lnet/ponury/wifikill/WFKService;

    move-result-object v7

    iget-object v7, v7, Lnet/ponury/wifikill/WFKService;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    invoke-virtual {v7}, Lnet/ponury/wifikill/WFKAdapter;->notifyDataSetChanged()V

    .line 289
    monitor-exit v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 295
    sget-object v6, Lnet/ponury/wifikill/wifikill;->prefs:Landroid/content/SharedPreferences;

    const-string v7, "vibrate_on_find"

    invoke-interface {v6, v7, v10}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 296
    iget-object v6, p0, Lnet/ponury/wifikill/wifikill$2;->this$0:Lnet/ponury/wifikill/wifikill;

    iget-object v6, v6, Lnet/ponury/wifikill/wifikill;->C:Landroid/content/Context;

    const-string v7, "vibrator"

    invoke-virtual {v6, v7}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/os/Vibrator;

    const-wide/16 v7, 0x32

    invoke-virtual {v6, v7, v8}, Landroid/os/Vibrator;->vibrate(J)V

    .line 310
    .end local v0    # "hw":Ljava/lang/String;
    .end local v1    # "hwp":Ljava/lang/String;
    .end local v2    # "name":Ljava/lang/String;
    .end local v3    # "pos":I
    .end local v5    # "vendor":Ljava/lang/String;
    :cond_5
    :goto_2
    iget-object v6, p0, Lnet/ponury/wifikill/wifikill$2;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v6}, Lnet/ponury/wifikill/wifikill;->access$7(Lnet/ponury/wifikill/wifikill;)V

    goto/16 :goto_1

    .line 289
    .restart local v0    # "hw":Ljava/lang/String;
    .restart local v1    # "hwp":Ljava/lang/String;
    .restart local v2    # "name":Ljava/lang/String;
    .restart local v5    # "vendor":Ljava/lang/String;
    :catchall_1
    move-exception v7

    :try_start_2
    monitor-exit v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v7

    .line 298
    .end local v0    # "hw":Ljava/lang/String;
    .end local v1    # "hwp":Ljava/lang/String;
    .end local v2    # "name":Ljava/lang/String;
    .end local v5    # "vendor":Ljava/lang/String;
    :cond_6
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    const-string v7, "confirmed"

    invoke-virtual {v6, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_5

    .line 299
    iget-object v6, p0, Lnet/ponury/wifikill/wifikill$2;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v6}, Lnet/ponury/wifikill/wifikill;->access$1(Lnet/ponury/wifikill/wifikill;)Lnet/ponury/wifikill/WFKService;

    move-result-object v6

    iget-object v6, v6, Lnet/ponury/wifikill/WFKService;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    monitor-enter v6

    .line 300
    :try_start_3
    iget-object v7, p0, Lnet/ponury/wifikill/wifikill$2;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v7}, Lnet/ponury/wifikill/wifikill;->access$1(Lnet/ponury/wifikill/wifikill;)Lnet/ponury/wifikill/WFKService;

    move-result-object v7

    iget-object v7, v7, Lnet/ponury/wifikill/WFKService;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    invoke-virtual {v7, v4}, Lnet/ponury/wifikill/WFKAdapter;->find_pos(Ljava/lang/String;)I

    move-result v3

    .line 301
    .restart local v3    # "pos":I
    const/4 v7, -0x1

    if-ne v3, v7, :cond_7

    .line 302
    const-string v7, "WiFiKill"

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Unknown IP confirmed as a kill: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    monitor-exit v6

    goto/16 :goto_1

    .line 299
    .end local v3    # "pos":I
    :catchall_2
    move-exception v7

    monitor-exit v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    throw v7

    .line 305
    .restart local v3    # "pos":I
    :cond_7
    :try_start_4
    iget-object v7, p0, Lnet/ponury/wifikill/wifikill$2;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v7}, Lnet/ponury/wifikill/wifikill;->access$1(Lnet/ponury/wifikill/wifikill;)Lnet/ponury/wifikill/WFKService;

    move-result-object v7

    iget-object v7, v7, Lnet/ponury/wifikill/WFKService;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    const/4 v8, 0x1

    invoke-virtual {v7, v3, v8}, Lnet/ponury/wifikill/WFKAdapter;->setKilled(IZ)V

    .line 306
    iget-object v7, p0, Lnet/ponury/wifikill/wifikill$2;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v7}, Lnet/ponury/wifikill/wifikill;->access$1(Lnet/ponury/wifikill/wifikill;)Lnet/ponury/wifikill/WFKService;

    move-result-object v7

    iget-object v7, v7, Lnet/ponury/wifikill/WFKService;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    invoke-virtual {v7}, Lnet/ponury/wifikill/WFKAdapter;->notifyDataSetChanged()V

    .line 299
    monitor-exit v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_2
.end method
