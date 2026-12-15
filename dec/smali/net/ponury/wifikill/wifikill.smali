.class public Lnet/ponury/wifikill/wifikill;
.super Landroid/app/Activity;
.source "wifikill.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/ponury/wifikill/wifikill$service_stop_worker;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/app/Activity;",
        "Landroid/widget/AdapterView$OnItemClickListener;"
    }
.end annotation


# static fields
.field public static app_name:Ljava/lang/String;

.field public static data_dir:Ljava/lang/String;

.field public static m2v:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static prefs:Landroid/content/SharedPreferences;


# instance fields
.field public C:Landroid/content/Context;

.field private WFKS:Lnet/ponury/wifikill/WFKService;

.field private WFKSConn:Landroid/content/ServiceConnection;


.field private b_start:Landroid/widget/ToggleButton;

.field private cb_all:Landroid/widget/CheckBox;

.field private dev_list:Landroid/widget/ListView;

.field private final handler:Landroid/os/Handler;

.field private ll_ad:Landroid/widget/LinearLayout;

.field private ll_search:Landroid/widget/LinearLayout;

.field private pd:Landroid/app/ProgressDialog;

.field private progressH:Landroid/os/Handler;

.field receiver:Landroid/os/ResultReceiver;

.field private search_percent:Landroid/widget/TextView;

.field private service_running:Z

.field private tv_dev_count:Landroid/widget/TextView;

.field private tv_dev_off:Landroid/widget/TextView;

.field private tv_dev_on:Landroid/widget/TextView;

.field private verbose:Z

.field private version:Ljava/lang/String;

.field private wait_dialog:Lnet/ponury/wifikill/Wait;

.field private wfk_preferences:Landroid/content/SharedPreferences;

.field private wl:Landroid/os/PowerManager$WakeLock;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 66
    const-string v0, "WiFiKill"

    sput-object v0, Lnet/ponury/wifikill/wifikill;->app_name:Ljava/lang/String;

    .line 79
    const-string v0, "/data/data/net.ponury.wifikill"

    sput-object v0, Lnet/ponury/wifikill/wifikill;->data_dir:Ljava/lang/String;

    .line 80
    const/4 v0, 0x0

    sput-object v0, Lnet/ponury/wifikill/wifikill;->m2v:Ljava/util/HashMap;

    .line 53
    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .prologue
    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 53
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 54
    iput-object v2, p0, Lnet/ponury/wifikill/wifikill;->b_start:Landroid/widget/ToggleButton;

    .line 56
    iput-object v2, p0, Lnet/ponury/wifikill/wifikill;->dev_list:Landroid/widget/ListView;

    .line 57
    iput-object v2, p0, Lnet/ponury/wifikill/wifikill;->tv_dev_count:Landroid/widget/TextView;

    .line 58
    iput-object v2, p0, Lnet/ponury/wifikill/wifikill;->tv_dev_on:Landroid/widget/TextView;

    .line 59
    iput-object v2, p0, Lnet/ponury/wifikill/wifikill;->tv_dev_off:Landroid/widget/TextView;

    .line 60
    iput-object v2, p0, Lnet/ponury/wifikill/wifikill;->ll_search:Landroid/widget/LinearLayout;

    .line 61
    iput-object v2, p0, Lnet/ponury/wifikill/wifikill;->ll_ad:Landroid/widget/LinearLayout;

    .line 62
    iput-object v2, p0, Lnet/ponury/wifikill/wifikill;->search_percent:Landroid/widget/TextView;

    .line 64
    iput-object v2, p0, Lnet/ponury/wifikill/wifikill;->wait_dialog:Lnet/ponury/wifikill/Wait;

    .line 69
    iput-boolean v0, p0, Lnet/ponury/wifikill/wifikill;->verbose:Z

    .line 70
    iput-boolean v0, p0, Lnet/ponury/wifikill/wifikill;->service_running:Z

    .line 72

    .line 73
    # must match WFK_VERSION in native/wfk.c, otherwise check_binary()
    # re-copies the binary on every launch
    const-string v0, "0.5"

    iput-object v0, p0, Lnet/ponury/wifikill/wifikill;->version:Ljava/lang/String;

    .line 230
    new-instance v0, Lnet/ponury/wifikill/wifikill$1;

    invoke-direct {v0, p0}, Lnet/ponury/wifikill/wifikill$1;-><init>(Lnet/ponury/wifikill/wifikill;)V

    iput-object v0, p0, Lnet/ponury/wifikill/wifikill;->WFKSConn:Landroid/content/ServiceConnection;

    .line 256
    new-instance v0, Lnet/ponury/wifikill/wifikill$2;

    invoke-direct {v0, p0}, Lnet/ponury/wifikill/wifikill$2;-><init>(Lnet/ponury/wifikill/wifikill;)V

    iput-object v0, p0, Lnet/ponury/wifikill/wifikill;->handler:Landroid/os/Handler;

    .line 314
    new-instance v0, Lnet/ponury/wifikill/wifikill$3;

    iget-object v1, p0, Lnet/ponury/wifikill/wifikill;->handler:Landroid/os/Handler;

    invoke-direct {v0, p0, v1}, Lnet/ponury/wifikill/wifikill$3;-><init>(Lnet/ponury/wifikill/wifikill;Landroid/os/Handler;)V

    iput-object v0, p0, Lnet/ponury/wifikill/wifikill;->receiver:Landroid/os/ResultReceiver;

    .line 447
    iput-object v2, p0, Lnet/ponury/wifikill/wifikill;->pd:Landroid/app/ProgressDialog;

    .line 448
    new-instance v0, Lnet/ponury/wifikill/wifikill$4;

    invoke-direct {v0, p0}, Lnet/ponury/wifikill/wifikill$4;-><init>(Lnet/ponury/wifikill/wifikill;)V

    iput-object v0, p0, Lnet/ponury/wifikill/wifikill;->progressH:Landroid/os/Handler;

    .line 53
    return-void
.end method

.method static synthetic access$0(Lnet/ponury/wifikill/wifikill;Lnet/ponury/wifikill/WFKService;)V
    .locals 0

    .prologue
    .line 71
    iput-object p1, p0, Lnet/ponury/wifikill/wifikill;->WFKS:Lnet/ponury/wifikill/WFKService;

    return-void
.end method

.method static synthetic access$1(Lnet/ponury/wifikill/wifikill;)Lnet/ponury/wifikill/WFKService;
    .locals 1

    .prologue
    .line 71
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->WFKS:Lnet/ponury/wifikill/WFKService;

    return-object v0
.end method

.method static synthetic access$10(Lnet/ponury/wifikill/wifikill;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 362
    invoke-direct {p0, p1}, Lnet/ponury/wifikill/wifikill;->get_name(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$11(Lnet/ponury/wifikill/wifikill;IZ)V
    .locals 0

    .prologue
    .line 382
    invoke-direct {p0, p1, p2}, Lnet/ponury/wifikill/wifikill;->set(IZ)V

    return-void
.end method

.method static synthetic access$12(Lnet/ponury/wifikill/wifikill;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 62
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->search_percent:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$13(Lnet/ponury/wifikill/wifikill;)Landroid/widget/LinearLayout;
    .locals 1

    .prologue
    .line 60
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->ll_search:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method static synthetic access$14(Lnet/ponury/wifikill/wifikill;)Landroid/os/Handler;
    .locals 1

    .prologue
    .line 256
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$15(Lnet/ponury/wifikill/wifikill;Landroid/app/ProgressDialog;)V
    .locals 0

    .prologue
    .line 447
    iput-object p1, p0, Lnet/ponury/wifikill/wifikill;->pd:Landroid/app/ProgressDialog;

    return-void
.end method

.method static synthetic access$16(Lnet/ponury/wifikill/wifikill;)Landroid/app/ProgressDialog;
    .locals 1

    .prologue
    .line 447
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->pd:Landroid/app/ProgressDialog;

    return-object v0
.end method

.method static synthetic access$17(Lnet/ponury/wifikill/wifikill;)Landroid/os/Handler;
    .locals 1

    .prologue
    .line 448
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->progressH:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$18(Lnet/ponury/wifikill/wifikill;Z)V
    .locals 0

    .prologue
    .line 221
    invoke-direct {p0, p1}, Lnet/ponury/wifikill/wifikill;->stopService(Z)V

    return-void
.end method

.method static synthetic access$19(Lnet/ponury/wifikill/wifikill;)V
    .locals 0

    .prologue
    .line 488
    invoke-direct {p0}, Lnet/ponury/wifikill/wifikill;->click()V

    return-void
.end method

.method static synthetic access$2(Lnet/ponury/wifikill/wifikill;Z)V
    .locals 0

    .prologue
    .line 70
    iput-boolean p1, p0, Lnet/ponury/wifikill/wifikill;->service_running:Z

    return-void
.end method

.method static synthetic access$20(Lnet/ponury/wifikill/wifikill;Z)V
    .locals 0

    .prologue
    .line 69
    iput-boolean p1, p0, Lnet/ponury/wifikill/wifikill;->verbose:Z

    return-void
.end method

.method static synthetic access$21(Lnet/ponury/wifikill/wifikill;)Landroid/widget/ToggleButton;
    .locals 1

    .prologue
    .line 54
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->b_start:Landroid/widget/ToggleButton;

    return-object v0
.end method

.method static synthetic access$3(Lnet/ponury/wifikill/wifikill;)Landroid/widget/ListView;
    .locals 1

    .prologue
    .line 56
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->dev_list:Landroid/widget/ListView;

    return-object v0
.end method

.method static synthetic access$4(Lnet/ponury/wifikill/wifikill;)Lnet/ponury/wifikill/Wait;
    .locals 1

    .prologue
    .line 64
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->wait_dialog:Lnet/ponury/wifikill/Wait;

    return-object v0
.end method

.method static synthetic access$5(Lnet/ponury/wifikill/wifikill;Lnet/ponury/wifikill/Wait;)V
    .locals 0

    .prologue
    .line 64
    iput-object p1, p0, Lnet/ponury/wifikill/wifikill;->wait_dialog:Lnet/ponury/wifikill/Wait;

    return-void
.end method

.method static synthetic access$6(Lnet/ponury/wifikill/wifikill;)V
    .locals 0

    .prologue
    .line 400
    invoke-direct {p0}, Lnet/ponury/wifikill/wifikill;->check_binary()V

    return-void
.end method

.method static synthetic access$7(Lnet/ponury/wifikill/wifikill;)V
    .locals 0

    .prologue
    .line 391
    invoke-direct {p0}, Lnet/ponury/wifikill/wifikill;->update_status()V

    return-void
.end method

.method static synthetic access$8(Lnet/ponury/wifikill/wifikill;)Z
    .locals 1

    .prologue
    .line 70
    iget-boolean v0, p0, Lnet/ponury/wifikill/wifikill;->service_running:Z

    return v0
.end method

.method static synthetic access$9(Lnet/ponury/wifikill/wifikill;)V
    .locals 0

    .prologue
    .line 508
    invoke-direct {p0}, Lnet/ponury/wifikill/wifikill;->setup_gui()V

    return-void
.end method

.method private bindService()V
    .locals 4

    .prologue
    .line 200
    const-string v1, "WiFiKill"

    .line 201
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lnet/ponury/wifikill/WFKService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 202
    .local v0, "I":Landroid/content/Intent;
    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/wifikill;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v3

    const-string v2, "startService -> "

    .line 203
    iget-object v1, p0, Lnet/ponury/wifikill/wifikill;->WFKSConn:Landroid/content/ServiceConnection;

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lnet/ponury/wifikill/wifikill;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;
    move-result-object v3

    const-string v2, "bindService -> "

    .line 204
    return-void
.end method

.method private check_binary()V
    .locals 4

    .prologue
    .line 402
    iget-boolean v2, p0, Lnet/ponury/wifikill/wifikill;->service_running:Z

    if-eqz v2, :cond_0

    .line 419
    :goto_0
    return-void

    .line 404
    :cond_0
    new-instance v0, Lnet/ponury/wifikill/Executor;

    invoke-direct {v0}, Lnet/ponury/wifikill/Executor;-><init>()V

    .line 405
    .local v0, "E":Lnet/ponury/wifikill/Executor;
    const/4 v1, 0x0

    .line 407
    .local v1, "l":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "chmod 777 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lnet/ponury/wifikill/wifikill;->data_dir:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/wfk && "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lnet/ponury/wifikill/wifikill;->data_dir:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/wfk -V"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lnet/ponury/wifikill/Executor;->exec_cmd(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_1

    .line 408
    const-string v2, "WiFiKill"

    const-string v3, "no wifikill binary!"


    .line 409
    invoke-direct {p0}, Lnet/ponury/wifikill/wifikill;->copy_binary()V

    .line 418
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "chmod 777 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lnet/ponury/wifikill/wifikill;->data_dir:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/wfk"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lnet/ponury/wifikill/Executor;->exec_cmd(Ljava/lang/String;)I

    goto :goto_0

    .line 411
    :cond_1
    invoke-virtual {v0}, Lnet/ponury/wifikill/Executor;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object v2, p0, Lnet/ponury/wifikill/wifikill;->version:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 412
    :cond_2
    const-string v2, "WiFiKill"

    const-string v3, "old wifikill binary - updating"


    .line 413
    invoke-direct {p0}, Lnet/ponury/wifikill/wifikill;->copy_binary()V

    goto :goto_1

    .line 416
    :cond_3
    const-string v2, "WiFiKill"

    const-string v3, "wifikill binary fresh"


    goto :goto_1
.end method

.method private click()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 489
    iget-object v2, p0, Lnet/ponury/wifikill/wifikill;->WFKS:Lnet/ponury/wifikill/WFKService;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v3
    const-string v4, "click WFKS="

    if-nez v2, :cond_0

    .line 506
    :goto_0
    return-void

    .line 492
    :cond_0
    iget-object v2, p0, Lnet/ponury/wifikill/wifikill;->WFKS:Lnet/ponury/wifikill/WFKService;

    iget-boolean v2, v2, Lnet/ponury/wifikill/WFKService;->running:Z

    if-eqz v2, :cond_1

    .line 493
    new-instance v1, Lnet/ponury/wifikill/wifikill$service_stop_worker;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lnet/ponury/wifikill/wifikill$service_stop_worker;-><init>(Lnet/ponury/wifikill/wifikill;Lnet/ponury/wifikill/wifikill$service_stop_worker;)V

    .line 494
    .local v1, "ssw":Lnet/ponury/wifikill/wifikill$service_stop_worker;
    invoke-virtual {v1}, Lnet/ponury/wifikill/wifikill$service_stop_worker;->start()V

    .line 496
    invoke-direct {p0}, Lnet/ponury/wifikill/wifikill;->setup_gui()V

    .line 497
    iput-boolean v5, p0, Lnet/ponury/wifikill/wifikill;->verbose:Z

    .line 504
    .end local v1    # "ssw":Lnet/ponury/wifikill/wifikill$service_stop_worker;
    :goto_1
    iget-object v2, p0, Lnet/ponury/wifikill/wifikill;->C:Landroid/content/Context;

    const-string v3, "vibrator"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Vibrator;

    const-wide/16 v3, 0x14

    invoke-virtual {v2, v3, v4}, Landroid/os/Vibrator;->vibrate(J)V

    .line 505
    iget-boolean v2, p0, Lnet/ponury/wifikill/wifikill;->service_running:Z

    if-eqz v2, :cond_2

    move v2, v5

    :goto_2
    iput-boolean v2, p0, Lnet/ponury/wifikill/wifikill;->service_running:Z

    goto :goto_0

    .line 500
    :cond_1
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 501
    .local v0, "I":Landroid/content/Intent;
    const-class v2, Lnet/ponury/wifikill/WFKService;

    invoke-virtual {v0, p0, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 502
    invoke-direct {p0}, Lnet/ponury/wifikill/wifikill;->startService()V

    goto :goto_1

    .line 505
    .end local v0    # "I":Landroid/content/Intent;
    :cond_2
    const/4 v2, 0x1

    goto :goto_2
.end method

.method private copy_binary()V
    .locals 10

    .prologue
    .line 423
    :try_start_0
    new-instance v3, Ljava/io/File;

    sget-object v7, Lnet/ponury/wifikill/wifikill;->data_dir:Ljava/lang/String;

    const-string v8, "/wfk"

    invoke-direct {v3, v7, v8}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 425
    .local v3, "f":Ljava/io/File;
    invoke-virtual {p0}, Lnet/ponury/wifikill/wifikill;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v7

    const-string v8, "wfk"

    invoke-virtual {v7, v8}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v5

    .line 426
    .local v5, "is":Ljava/io/InputStream;
    invoke-virtual {v3}, Ljava/io/File;->createNewFile()Z

    .line 427
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 428
    .local v4, "fw":Ljava/io/FileOutputStream;
    const/16 v7, 0x2000

    new-array v0, v7, [B

    .line 429
    .local v0, "b":[B
    const/4 v1, 0x0

    .line 430
    .local v1, "bw":I
    const/4 v6, 0x0

    .line 432
    .local v6, "total_written":I
    :goto_0
    invoke-virtual {v5, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-gez v1, :cond_0

    .line 437
    const-string v7, "WiFiKill"

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Total Bytes Written: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8


    .line 438
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    .line 439
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 445
    .end local v0    # "b":[B
    .end local v1    # "bw":I
    .end local v3    # "f":Ljava/io/File;
    .end local v4    # "fw":Ljava/io/FileOutputStream;
    .end local v5    # "is":Ljava/io/InputStream;
    .end local v6    # "total_written":I
    :goto_1
    return-void

    .line 433
    .restart local v0    # "b":[B
    .restart local v1    # "bw":I
    .restart local v3    # "f":Ljava/io/File;
    .restart local v4    # "fw":Ljava/io/FileOutputStream;
    .restart local v5    # "is":Ljava/io/InputStream;
    .restart local v6    # "total_written":I
    :cond_0
    const/4 v7, 0x0

    invoke-virtual {v4, v0, v7, v1}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 434
    add-int/2addr v6, v1

    goto :goto_0

    .line 440
    .end local v0    # "b":[B
    .end local v1    # "bw":I
    .end local v3    # "f":Ljava/io/File;
    .end local v4    # "fw":Ljava/io/FileOutputStream;
    .end local v5    # "is":Ljava/io/InputStream;
    .end local v6    # "total_written":I
    :catch_0
    move-exception v7

    move-object v2, v7

    .line 441
    .local v2, "e":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 442
    const-string v7, "WiFiKill"

    const-string v8, "Copying binary failed!"


    .line 443
    new-instance v7, Lnet/ponury/wifikill/WFKAlert;

    const-string v8, "ERROR"

    const-string v9, "Unable to copy binary file!"

    invoke-direct {v7, p0, v8, v9}, Lnet/ponury/wifikill/WFKAlert;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1
.end method

.method private get_name(Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p1, "hw"    # Ljava/lang/String;

    .prologue
    .line 363
    new-instance v2, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    sget-object v5, Lnet/ponury/wifikill/wifikill;->data_dir:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "/unames/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 364
    .local v2, "f":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_0

    .line 365
    const/4 v4, 0x0

    .line 379
    :goto_0
    return-object v4

    .line 368
    :cond_0
    const/4 v3, 0x0

    .line 370
    .local v3, "name":Ljava/lang/String;
    :try_start_0
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/FileReader;

    invoke-direct {v4, v2}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 371
    .local v0, "br":Ljava/io/BufferedReader;
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    .line 372
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .end local v0    # "br":Ljava/io/BufferedReader;
    :goto_1
    move-object v4, v3

    .line 379
    goto :goto_0

    .line 373
    :catch_0
    move-exception v4

    move-object v1, v4

    .line 374
    .local v1, "e":Ljava/io/FileNotFoundException;
    invoke-virtual {v1}, Ljava/io/FileNotFoundException;->printStackTrace()V

    goto :goto_1

    .line 375
    .end local v1    # "e":Ljava/io/FileNotFoundException;
    :catch_1
    move-exception v4

    move-object v1, v4

    .line 376
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1
.end method

.method private initialize()V
    .locals 10

    .prologue
    const/4 v9, 0x0

    .line 572
    iget-object v5, p0, Lnet/ponury/wifikill/wifikill;->wfk_preferences:Landroid/content/SharedPreferences;

    const-string v6, "first_run"

    const/4 v7, 0x1

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 573
    new-instance v5, Lnet/ponury/wifikill/WFKAlert;

    iget-object v6, p0, Lnet/ponury/wifikill/wifikill;->C:Landroid/content/Context;

    const-string v7, "Disclaimer"

    .line 574
    const-string v8, "This program is released \"as-is\" - without any warranty, responsibility or liability. I do not take any responsibility for anything you do using this application. Using (or even keeping) this app might be illegal in your country. Use at your own risk!"

    .line 573
    invoke-direct {v5, v6, v7, v8}, Lnet/ponury/wifikill/WFKAlert;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 578
    iget-object v5, p0, Lnet/ponury/wifikill/wifikill;->wfk_preferences:Landroid/content/SharedPreferences;

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 579
    .local v3, "edit":Landroid/content/SharedPreferences$Editor;
    const-string v5, "first_run"

    invoke-interface {v3, v5, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 580
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 584
    .end local v3    # "edit":Landroid/content/SharedPreferences$Editor;
    :cond_0
    const/4 v0, 0x0

    .line 586
    .local v0, "appInfo":Landroid/content/pm/ApplicationInfo;
    :try_start_0
    invoke-virtual {p0}, Lnet/ponury/wifikill/wifikill;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    invoke-virtual {p0}, Lnet/ponury/wifikill/wifikill;->getPackageName()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v7}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 587
    iget-object v5, v0, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    sput-object v5, Lnet/ponury/wifikill/wifikill;->data_dir:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 592
    :goto_0
    const-string v5, "power"

    invoke-virtual {p0, v5}, Lnet/ponury/wifikill/wifikill;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/PowerManager;

    .line 593
    .local v4, "pm":Landroid/os/PowerManager;
    const/16 v5, 0x1a

    const-string v6, "DoNotDimScreen"

    invoke-virtual {v4, v5, v6}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v5

    iput-object v5, p0, Lnet/ponury/wifikill/wifikill;->wl:Landroid/os/PowerManager$WakeLock;

    # The 2011 Google AdMob SDK (com.google.ads) is dead: its network
    # endpoints no longer exist and it blocks the UI thread on load.
    # The ad container stays in the layout but is simply left empty.
    return-void

    .line 588
    .end local v4    # "pm":Landroid/os/PowerManager;
    :catch_0
    move-exception v5

    move-object v2, v5

    .line 589
    .local v2, "e1":Landroid/content/pm/PackageManager$NameNotFoundException;
    invoke-virtual {v2}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    goto :goto_0
.end method

.method private request_notifications()V
    .locals 3

    # Only meaningful on API 33+; on older releases checkSelfPermission for
    # an unknown permission returns GRANTED, so this is a no-op there.
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/wifikill;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_ask

    return-void

    :cond_ask
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    # request code; no result handling needed, the framework retries
    const/16 v2, 0x64

    invoke-virtual {p0, v1, v2}, Lnet/ponury/wifikill/wifikill;->requestPermissions([Ljava/lang/String;I)V

    return-void
.end method

.method private set(IZ)V
    .locals 4
    .param p1, "position"    # I
    .param p2, "state"    # Z

    .prologue
    .line 383
    iget-object v1, p0, Lnet/ponury/wifikill/wifikill;->WFKS:Lnet/ponury/wifikill/WFKService;

    iget-object v1, v1, Lnet/ponury/wifikill/WFKService;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    invoke-virtual {v1, p1}, Lnet/ponury/wifikill/WFKAdapter;->getIP(I)Ljava/lang/String;

    move-result-object v0

    .line 385
    .local v0, "ip":Ljava/lang/String;
    const-string v1, "WiFiKill"

    new-instance v2, Ljava/lang/StringBuilder;

    if-eqz p2, :cond_0

    const-string v3, "Killing: "

    :goto_0
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2


    .line 387
    iget-object v1, p0, Lnet/ponury/wifikill/wifikill;->WFKS:Lnet/ponury/wifikill/WFKService;

    invoke-virtual {v1, v0, p1, p2}, Lnet/ponury/wifikill/WFKService;->set_state(Ljava/lang/String;IZ)V

    .line 388
    invoke-direct {p0}, Lnet/ponury/wifikill/wifikill;->update_status()V

    .line 389
    return-void

    .line 385
    :cond_0
    const-string v3, "Resurrecting: "

    goto :goto_0
.end method

.method private setup_gui()V
    .locals 2

    .prologue
    .line 509
    const v0, 0x7f060005

    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/wifikill;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ToggleButton;

    iput-object v0, p0, Lnet/ponury/wifikill/wifikill;->b_start:Landroid/widget/ToggleButton;

    .line 510
    const v0, 0x7f060006

    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/wifikill;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lnet/ponury/wifikill/wifikill;->cb_all:Landroid/widget/CheckBox;

    .line 511
    const v0, 0x7f060014

    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/wifikill;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/ponury/wifikill/wifikill;->tv_dev_count:Landroid/widget/TextView;

    .line 512
    const v0, 0x7f060016

    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/wifikill;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/ponury/wifikill/wifikill;->tv_dev_on:Landroid/widget/TextView;

    .line 513
    const v0, 0x7f060018

    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/wifikill;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/ponury/wifikill/wifikill;->tv_dev_off:Landroid/widget/TextView;

    .line 514
    const v0, 0x7f06000c

    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/wifikill;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lnet/ponury/wifikill/wifikill;->ll_search:Landroid/widget/LinearLayout;

    .line 515
    const v0, 0x7f060009

    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/wifikill;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lnet/ponury/wifikill/wifikill;->ll_ad:Landroid/widget/LinearLayout;

    .line 517
    const v0, 0x7f06000f

    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/wifikill;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/ponury/wifikill/wifikill;->search_percent:Landroid/widget/TextView;

    .line 519
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->b_start:Landroid/widget/ToggleButton;

    iget-boolean v1, p0, Lnet/ponury/wifikill/wifikill;->service_running:Z

    invoke-virtual {v0, v1}, Landroid/widget/ToggleButton;->setChecked(Z)V

    .line 521
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->ll_search:Landroid/widget/LinearLayout;

    new-instance v1, Lnet/ponury/wifikill/wifikill$5;

    invoke-direct {v1, p0}, Lnet/ponury/wifikill/wifikill$5;-><init>(Lnet/ponury/wifikill/wifikill;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 530
    const v0, 0x7f06000a

    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/wifikill;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lnet/ponury/wifikill/wifikill;->dev_list:Landroid/widget/ListView;

    .line 531
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->dev_list:Landroid/widget/ListView;

    invoke-virtual {v0, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 533
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->cb_all:Landroid/widget/CheckBox;

    new-instance v1, Lnet/ponury/wifikill/wifikill$6;

    invoke-direct {v1, p0}, Lnet/ponury/wifikill/wifikill$6;-><init>(Lnet/ponury/wifikill/wifikill;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 546
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->b_start:Landroid/widget/ToggleButton;

    new-instance v1, Lnet/ponury/wifikill/wifikill$7;

    invoke-direct {v1, p0}, Lnet/ponury/wifikill/wifikill$7;-><init>(Lnet/ponury/wifikill/wifikill;)V

    invoke-virtual {v0, v1}, Landroid/widget/ToggleButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 553
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->b_start:Landroid/widget/ToggleButton;

    new-instance v1, Lnet/ponury/wifikill/wifikill$8;

    invoke-direct {v1, p0}, Lnet/ponury/wifikill/wifikill$8;-><init>(Lnet/ponury/wifikill/wifikill;)V

    invoke-virtual {v0, v1}, Landroid/widget/ToggleButton;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 562
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->WFKS:Lnet/ponury/wifikill/WFKService;

    if-nez v0, :cond_0

    .line 563
    new-instance v0, Lnet/ponury/wifikill/Wait;

    iget-object v1, p0, Lnet/ponury/wifikill/wifikill;->C:Landroid/content/Context;

    invoke-direct {v0, v1}, Lnet/ponury/wifikill/Wait;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lnet/ponury/wifikill/wifikill;->wait_dialog:Lnet/ponury/wifikill/Wait;

    .line 564
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->wait_dialog:Lnet/ponury/wifikill/Wait;

    invoke-virtual {v0}, Lnet/ponury/wifikill/Wait;->show()V

    .line 567
    :cond_0
    invoke-direct {p0}, Lnet/ponury/wifikill/wifikill;->update_status()V

    .line 568
    return-void
.end method

.method public static sleep(J)V
    .locals 3
    .param p0, "ms"    # J

    .prologue
    .line 615
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 620
    :goto_0
    return-void

    .line 616
    :catch_0
    move-exception v0

    .line 617
    .local v0, "e":Ljava/lang/InterruptedException;
    const-string v1, "WiFiKill"

    const-string v2, "sleep interrupted"


    .line 618
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0
.end method

.method private startService()V
    .locals 6

    .prologue
    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 207
    iget-boolean v2, p0, Lnet/ponury/wifikill/wifikill;->verbose:Z

    if-eqz v2, :cond_0

    .line 208
    iget-object v2, p0, Lnet/ponury/wifikill/wifikill;->C:Landroid/content/Context;

    const-string v3, "DEBUG MODE ON"

    invoke-static {v2, v3, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 210
    :cond_0
    sget-object v2, Lnet/ponury/wifikill/wifikill;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "start_ip"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 211
    .local v0, "start_ip":Ljava/lang/String;
    sget-object v2, Lnet/ponury/wifikill/wifikill;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "stop_ip"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 212
    .local v1, "stop_ip":Ljava/lang/String;
    if-eqz v0, :cond_1

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 213
    :cond_1
    const/4 v0, 0x0

    .line 214
    :cond_2
    if-eqz v1, :cond_3

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 215
    :cond_3
    const/4 v1, 0x0

    .line 217
    :cond_4
    iget-object v2, p0, Lnet/ponury/wifikill/wifikill;->WFKS:Lnet/ponury/wifikill/WFKService;

    iget-boolean v3, p0, Lnet/ponury/wifikill/wifikill;->verbose:Z

    iget-object v4, p0, Lnet/ponury/wifikill/wifikill;->cb_all:Landroid/widget/CheckBox;

    invoke-virtual {v4}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v4

    invoke-virtual {v2, v3, v4, v0, v1}, Lnet/ponury/wifikill/WFKService;->wfk_start(ZZLjava/lang/String;Ljava/lang/String;)V

    .line 218
    iput-boolean v5, p0, Lnet/ponury/wifikill/wifikill;->verbose:Z

    .line 219
    return-void
.end method

.method private stopService(Z)V
    .locals 2
    .param p1, "stop_service"    # Z

    .prologue
    .line 222
    iget-object v1, p0, Lnet/ponury/wifikill/wifikill;->WFKS:Lnet/ponury/wifikill/WFKService;

    if-eqz v1, :cond_0

    .line 223
    iget-object v1, p0, Lnet/ponury/wifikill/wifikill;->WFKS:Lnet/ponury/wifikill/WFKService;

    invoke-virtual {v1}, Lnet/ponury/wifikill/WFKService;->wfk_stop()V

    .line 224
    :cond_0
    if-eqz p1, :cond_1

    .line 225
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lnet/ponury/wifikill/WFKService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 226
    .local v0, "I":Landroid/content/Intent;
    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/wifikill;->stopService(Landroid/content/Intent;)Z

    .line 228
    .end local v0    # "I":Landroid/content/Intent;
    :cond_1
    return-void
.end method

.method private update_status()V
    .locals 4

    .prologue
    .line 392
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->WFKS:Lnet/ponury/wifikill/WFKService;

    if-nez v0, :cond_0

    .line 398
    :goto_0
    return-void

    .line 394
    :cond_0
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->tv_dev_count:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lnet/ponury/wifikill/wifikill;->WFKS:Lnet/ponury/wifikill/WFKService;

    iget v2, v2, Lnet/ponury/wifikill/WFKService;->dev_count:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 395
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->tv_dev_on:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lnet/ponury/wifikill/wifikill;->WFKS:Lnet/ponury/wifikill/WFKService;

    iget v2, v2, Lnet/ponury/wifikill/WFKService;->dev_count:I

    iget-object v3, p0, Lnet/ponury/wifikill/wifikill;->WFKS:Lnet/ponury/wifikill/WFKService;

    iget v3, v3, Lnet/ponury/wifikill/WFKService;->dev_off:I

    sub-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 396
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->tv_dev_off:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lnet/ponury/wifikill/wifikill;->WFKS:Lnet/ponury/wifikill/WFKService;

    iget v2, v2, Lnet/ponury/wifikill/WFKService;->dev_off:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 397
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->b_start:Landroid/widget/ToggleButton;

    iget-boolean v1, p0, Lnet/ponury/wifikill/wifikill;->service_running:Z

    invoke-virtual {v0, v1}, Landroid/widget/ToggleButton;->setChecked(Z)V

    goto :goto_0
.end method

.method public static ip_of(Ljava/net/NetworkInterface;)Ljava/lang/String;
    .locals 3
    .param p0, "ni"    # Ljava/net/NetworkInterface;

    if-nez p0, :cond_go

    const/4 v0, 0x0

    return-object v0

    :cond_go
    :try_start_ipof
    invoke-virtual {p0}, Ljava/net/NetworkInterface;->getInetAddresses()Ljava/util/Enumeration;

    move-result-object v0

    if-nez v0, :done_ipof

    :cond_loop
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :done_ipof

    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/net/InetAddress;

    invoke-virtual {v1}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v2

    if-eqz v2, :cond_loop

    instance-of v2, v1, Ljava/net/Inet4Address;

    if-eqz v2, :cond_loop

    invoke-virtual {v1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    return-object v2

    :done_ipof
    :try_end_ipof
    .catch Ljava/lang/Exception; {:try_start_ipof .. :try_end_ipof} :catch_ipof

    const/4 v2, 0x0

    return-object v2

    :catch_ipof
    move-exception v2

    const/4 v2, 0x0

    return-object v2
.end method

.method public static read_ip_file()Ljava/lang/String;
    .locals 4

    :try_start_rip
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/FileReader;

    const-string v2, "/data/data/net.ponury.wifikill/ip.txt"

    invoke-direct {v1, v2}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    if-nez v1, :null_rip

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-gtz v2, :null_rip

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :null_rip


    return-object v1

    :null_rip
    :try_end_rip
    .catch Ljava/lang/Exception; {:try_start_rip .. :try_end_rip} :catch_rip

    const/4 v1, 0x0

    return-object v1

    :catch_rip
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;
    move-result-object v2
    const-string v3, "read_ip_file exception="

    const/4 v1, 0x0

    return-object v1
.end method

.method public static wifi_ip(Landroid/content/Context;)Ljava/lang/String;
    .locals 8
    .param p0, "C"    # Landroid/content/Context;

    # LAN IPv4. 1) NetworkInterface (no root, works on most builds).
    # 2) root shell writing to a file, because KernelSU's "su -c" can return
    #    before the child has flushed its output.
    :try_start_0

    const-string v0, "wlan0"

    invoke-static {v0}, Ljava/net/NetworkInterface;->getByName(Ljava/lang/String;)Ljava/net/NetworkInterface;

    move-result-object v0

    invoke-static {v0}, Lnet/ponury/wifikill/wifikill;->ip_of(Ljava/net/NetworkInterface;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v7

    if-eqz v1, :cond_eth

    return-object v1

    :cond_eth
    const-string v0, "eth0"

    invoke-static {v0}, Ljava/net/NetworkInterface;->getByName(Ljava/lang/String;)Ljava/net/NetworkInterface;

    move-result-object v0

    invoke-static {v0}, Lnet/ponury/wifikill/wifikill;->ip_of(Ljava/net/NetworkInterface;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_shell

    return-object v1

    :cond_shell
    # Create ip.txt in app context first so root can overwrite it (SELinux MLS:
    # a root-created file lands at s0 and the app at s0:cNN cannot read it).
    new-instance v2, Ljava/io/File;

    const-string v3, "/data/data/net.ponury.wifikill/ip.txt"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->createNewFile()Z

    new-instance v2, Lnet/ponury/wifikill/Executor;

    invoke-direct {v2}, Lnet/ponury/wifikill/Executor;-><init>()V

    const-string v3, "ip -4 -o addr show wlan0 2>/dev/null | awk '{print $4}' | cut -d/ -f1 > /data/data/net.ponury.wifikill/ip.txt"

    invoke-virtual {v2, v3}, Lnet/ponury/wifikill/Executor;->exec_cmd(Ljava/lang/String;)I

    const/4 v4, 0x0

    :loop_wait
    invoke-static {}, Lnet/ponury/wifikill/wifikill;->read_ip_file()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :got_ip

    const/16 v5, 0x19

    if-ge v4, v5, :done

    const-wide/16 v5, 0x32

    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit8 v4, v4, 0x1

    goto :loop_wait

    :got_ip
    return-object v1

    :done
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, ""

    return-object v0

    :catch_0
    move-exception v0

    const-string v0, ""

    return-object v0
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .prologue
    .line 124
    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 125
    const-string v0, "WiFiKill"

    const-string v1, "onConfigurationChanged()"


    .line 126
    invoke-direct {p0}, Lnet/ponury/wifikill/wifikill;->setup_gui()V

    .line 127
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/16 v2, 0x400

    const/4 v3, 0x0

    .line 84
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 86
    const-string v0, "WiFiKillPrefs"

    invoke-virtual {p0, v0, v3}, Lnet/ponury/wifikill/wifikill;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lnet/ponury/wifikill/wifikill;->wfk_preferences:Landroid/content/SharedPreferences;

    .line 87
    invoke-virtual {p0}, Lnet/ponury/wifikill/wifikill;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    sput-object v0, Lnet/ponury/wifikill/wifikill;->prefs:Landroid/content/SharedPreferences;

    .line 89
    const v0, 0x7f030001

    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/wifikill;->setContentView(I)V

    # API 33+ requires a runtime grant before the foreground-service
    # notification can be posted. Asking here keeps the service alive.
    invoke-direct {p0}, Lnet/ponury/wifikill/wifikill;->request_notifications()V

    .line 90
    sget-object v0, Lnet/ponury/wifikill/wifikill;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "notification_bar"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 91
    invoke-virtual {p0}, Lnet/ponury/wifikill/wifikill;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v2, v2}, Landroid/view/Window;->setFlags(II)V

    .line 93
    :cond_0
    iput-object p0, p0, Lnet/ponury/wifikill/wifikill;->C:Landroid/content/Context;

    .line 95
    invoke-direct {p0}, Lnet/ponury/wifikill/wifikill;->setup_gui()V

    .line 96
    invoke-direct {p0}, Lnet/ponury/wifikill/wifikill;->initialize()V

    .line 98
    sget-object v0, Lnet/ponury/wifikill/wifikill;->m2v:Ljava/util/HashMap;

    if-nez v0, :cond_2

    .line 99
    sget-object v0, Lnet/ponury/wifikill/wifikill;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "m2v_load"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 100
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lnet/ponury/wifikill/wifikill;->m2v:Ljava/util/HashMap;

    .line 101
    new-instance v0, Lnet/ponury/wifikill/m2v_loader;

    iget-object v1, p0, Lnet/ponury/wifikill/wifikill;->C:Landroid/content/Context;

    invoke-direct {v0, v1}, Lnet/ponury/wifikill/m2v_loader;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lnet/ponury/wifikill/m2v_loader;->show()V

    .line 109
    :goto_0
    new-instance v0, Lnet/ponury/wifikill/Up2DateChecker;

    invoke-direct {v0, p0}, Lnet/ponury/wifikill/Up2DateChecker;-><init>(Landroid/content/Context;)V

    .line 110
    return-void

    .line 104
    :cond_1
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->C:Landroid/content/Context;

    const-string v1, "Not loading vendor list (check settings)"

    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 107
    :cond_2
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->C:Landroid/content/Context;

    const-string v1, "Vendor list already loaded"

    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 4
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 154
    const-string v0, "DONATE!"

    invoke-interface {p1, v2, v2, v2, v0}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v0

    const v1, 0x1080041

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 155
    const-string v0, "Settings"

    invoke-interface {p1, v2, v3, v2, v0}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v0

    const v1, 0x1080049

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 156
    const/4 v0, 0x2

    const-string v1, "Go to website"

    invoke-interface {p1, v2, v0, v2, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v0

    const v1, 0x1080040

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 157
    const/4 v0, 0x3

    const-string v1, "SEARCH"

    invoke-interface {p1, v3, v0, v2, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v0

    const v1, 0x108004f

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 158
    return v3
.end method

.method public onDestroy()V
    .locals 2

    .prologue
    .line 114
    const-string v0, "WiFiKill"

    const-string v1, "onDestroy()"


    .line 115
    iget-boolean v0, p0, Lnet/ponury/wifikill/wifikill;->service_running:Z

    if-nez v0, :cond_0

    .line 116
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lnet/ponury/wifikill/wifikill;->stopService(Z)V

    .line 117
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 120
    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 6
    .param p2, "arg1"    # Landroid/view/View;
    .param p3, "arg2"    # I
    .param p4, "arg3"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .prologue
    .local p1, "arg0":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    const/4 v5, 0x0

    .line 353
    iget-object v2, p0, Lnet/ponury/wifikill/wifikill;->WFKS:Lnet/ponury/wifikill/WFKService;

    iget-object v2, v2, Lnet/ponury/wifikill/WFKService;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    invoke-virtual {v2, p3}, Lnet/ponury/wifikill/WFKAdapter;->getIP(I)Ljava/lang/String;

    move-result-object v0

    .line 354
    .local v0, "ip":Ljava/lang/String;
    iget-object v2, p0, Lnet/ponury/wifikill/wifikill;->WFKS:Lnet/ponury/wifikill/WFKService;

    iget-object v2, v2, Lnet/ponury/wifikill/WFKService;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    invoke-virtual {v2, p3}, Lnet/ponury/wifikill/WFKAdapter;->getState(I)Z

    move-result v1

    .line 357
    .local v1, "state":Z
    if-eqz v1, :cond_0

    move v2, v5

    :goto_0
    invoke-direct {p0, p3, v2}, Lnet/ponury/wifikill/wifikill;->set(IZ)V

    .line 358
    iget-object v2, p0, Lnet/ponury/wifikill/wifikill;->C:Landroid/content/Context;

    new-instance v3, Ljava/lang/StringBuilder;

    if-nez v1, :cond_1

    const-string v4, "Killing: "

    :goto_1
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 359
    iget-object v2, p0, Lnet/ponury/wifikill/wifikill;->WFKS:Lnet/ponury/wifikill/WFKService;

    iget-object v2, v2, Lnet/ponury/wifikill/WFKService;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    invoke-virtual {v2}, Lnet/ponury/wifikill/WFKAdapter;->notifyDataSetChanged()V

    .line 360
    return-void

    .line 357
    :cond_0
    const/4 v2, 0x1

    goto :goto_0

    .line 358
    :cond_1
    const-string v4, "Resurrecting: "

    goto :goto_1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 5
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v4, 0x1

    .line 189
    const/16 v0, 0x54

    if-eq p1, v0, :cond_0

    .line 190
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v0

    .line 196
    :goto_0
    return v0

    .line 192
    :cond_0
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->WFKS:Lnet/ponury/wifikill/WFKService;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->dev_list:Landroid/widget/ListView;

    if-nez v0, :cond_2

    :cond_1
    move v0, v4

    .line 193
    goto :goto_0

    .line 195
    :cond_2
    new-instance v0, Lnet/ponury/wifikill/WFKSearch;

    iget-object v1, p0, Lnet/ponury/wifikill/wifikill;->C:Landroid/content/Context;

    iget-object v2, p0, Lnet/ponury/wifikill/wifikill;->WFKS:Lnet/ponury/wifikill/WFKService;

    iget-object v2, v2, Lnet/ponury/wifikill/WFKService;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    iget-object v3, p0, Lnet/ponury/wifikill/wifikill;->dev_list:Landroid/widget/ListView;

    invoke-direct {v0, v1, v2, v3}, Lnet/ponury/wifikill/WFKSearch;-><init>(Landroid/content/Context;Lnet/ponury/wifikill/WFKAdapter;Landroid/widget/ListView;)V

    invoke-virtual {v0}, Lnet/ponury/wifikill/WFKSearch;->show()V

    move v0, v4

    .line 196
    goto :goto_0
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 5
    .param p1, "item"    # Landroid/view/MenuItem;

    .prologue
    .line 165
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v3

    packed-switch v3, :pswitch_data_0

    .line 184
    :goto_0
    const/4 v3, 0x1

    return v3

    .line 167
    :pswitch_0
    new-instance v1, Landroid/content/Intent;

    const-string v3, "android.intent.action.VIEW"

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 168
    .local v1, "intent":Landroid/content/Intent;
    const-string v3, "http://forum.ponury.net/viewtopic.php?f=8&t=9"

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 169
    .local v0, "data":Landroid/net/Uri;
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 170
    invoke-virtual {p0, v1}, Lnet/ponury/wifikill/wifikill;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 173
    .end local v0    # "data":Landroid/net/Uri;
    .end local v1    # "intent":Landroid/content/Intent;
    :pswitch_1
    new-instance v2, Landroid/content/Intent;

    invoke-virtual {p0}, Lnet/ponury/wifikill/wifikill;->getBaseContext()Landroid/content/Context;

    move-result-object v3

    const-class v4, Lnet/ponury/wifikill/WFKPreferences;

    invoke-direct {v2, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 174
    .local v2, "settingsActivity":Landroid/content/Intent;
    invoke-virtual {p0, v2}, Lnet/ponury/wifikill/wifikill;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 177
    .end local v2    # "settingsActivity":Landroid/content/Intent;
    :pswitch_2
    new-instance v1, Landroid/content/Intent;

    const-string v3, "android.intent.action.VIEW"

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 178
    .restart local v1    # "intent":Landroid/content/Intent;
    const-string v3, "http://forum.ponury.net/"

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 179
    .restart local v0    # "data":Landroid/net/Uri;
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 180
    invoke-virtual {p0, v1}, Lnet/ponury/wifikill/wifikill;->startActivity(Landroid/content/Intent;)V

    .line 182
    .end local v0    # "data":Landroid/net/Uri;
    .end local v1    # "intent":Landroid/content/Intent;
    :pswitch_3
    const/16 v3, 0x54

    const/4 v4, 0x0

    invoke-virtual {p0, v3, v4}, Lnet/ponury/wifikill/wifikill;->onKeyUp(ILandroid/view/KeyEvent;)Z

    goto :goto_0

    .line 165
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method public onPause()V
    .locals 2

    .prologue
    .line 139
    const-string v0, "WiFiKill"

    const-string v1, "onPause()"


    .line 140
    iget-boolean v0, p0, Lnet/ponury/wifikill/wifikill;->service_running:Z

    if-nez v0, :cond_0

    .line 141
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lnet/ponury/wifikill/wifikill;->stopService(Z)V

    .line 142
    :cond_0
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->WFKSConn:Landroid/content/ServiceConnection;

    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/wifikill;->unbindService(Landroid/content/ServiceConnection;)V

    .line 143
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->wl:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 144
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 145
    return-void
.end method

.method public onResume()V
    .locals 2

    .prologue
    .line 131
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 132
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill;->wl:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    .line 133
    const-string v0, "WiFiKill"



    .line 134
    invoke-direct {p0}, Lnet/ponury/wifikill/wifikill;->bindService()V

    .line 135
    return-void
.end method

.method public onStop()V
    .locals 2

    .prologue
    .line 149
    const-string v0, "WiFiKill"

    const-string v1, "onStop()"


    .line 150
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    .line 151
    return-void
.end method

