.class Lnet/ponury/wifikill/wifikill$service_stop_worker;
.super Ljava/lang/Thread;
.source "wifikill.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/ponury/wifikill/wifikill;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "service_stop_worker"
.end annotation


# instance fields
.field final synthetic this$0:Lnet/ponury/wifikill/wifikill;


# direct methods
.method private constructor <init>(Lnet/ponury/wifikill/wifikill;)V
    .locals 0

    .prologue
    .line 463
    iput-object p1, p0, Lnet/ponury/wifikill/wifikill$service_stop_worker;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lnet/ponury/wifikill/wifikill;Lnet/ponury/wifikill/wifikill$service_stop_worker;)V
    .locals 0

    .prologue
    .line 463
    invoke-direct {p0, p1}, Lnet/ponury/wifikill/wifikill$service_stop_worker;-><init>(Lnet/ponury/wifikill/wifikill;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 465
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    .line 466
    .local v0, "m":Landroid/os/Message;
    iput v2, v0, Landroid/os/Message;->what:I

    .line 467
    iget-object v1, p0, Lnet/ponury/wifikill/wifikill$service_stop_worker;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v1}, Lnet/ponury/wifikill/wifikill;->access$17(Lnet/ponury/wifikill/wifikill;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 469
    iget-object v1, p0, Lnet/ponury/wifikill/wifikill$service_stop_worker;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v1, v2}, Lnet/ponury/wifikill/wifikill;->access$18(Lnet/ponury/wifikill/wifikill;Z)V

    .line 471
    new-instance v0, Landroid/os/Message;

    .end local v0    # "m":Landroid/os/Message;
    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    .line 472
    .restart local v0    # "m":Landroid/os/Message;
    const/4 v1, 0x1

    iput v1, v0, Landroid/os/Message;->what:I

    .line 473
    iget-object v1, p0, Lnet/ponury/wifikill/wifikill$service_stop_worker;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v1}, Lnet/ponury/wifikill/wifikill;->access$17(Lnet/ponury/wifikill/wifikill;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 474
    return-void
.end method
