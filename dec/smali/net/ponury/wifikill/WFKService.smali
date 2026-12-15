.class public Lnet/ponury/wifikill/WFKService;
.super Landroid/app/Service;
.source "WFKService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/ponury/wifikill/WFKService$WFKBinder;
    }
.end annotation


# static fields
.field private static final mSetForegroundSignature:[Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/lang/Class",
            "<*>;"
        }
    .end annotation
.end field

.field private static final mStartForegroundSignature:[Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/lang/Class",
            "<*>;"
        }
    .end annotation
.end field

.field private static final mStopForegroundSignature:[Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/lang/Class",
            "<*>;"
        }
    .end annotation
.end field

.field private static receiver:Landroid/os/ResultReceiver;


# instance fields
.field private WFK_PID:I

.field private WIFI_IP:Ljava/lang/String;

.field public adapter:Lnet/ponury/wifikill/WFKAdapter;

.field private final binder:Landroid/os/IBinder;

.field public dev_count:I

.field public dev_off:I

.field public error:Ljava/lang/String;

.field private exec:Lnet/ponury/wifikill/Executor;

.field public killall:Z

.field private mNM:Landroid/app/NotificationManager;

.field private mSetForeground:Ljava/lang/reflect/Method;

.field private mSetForegroundArgs:[Ljava/lang/Object;

.field private mStartForeground:Ljava/lang/reflect/Method;

.field private mStartForegroundArgs:[Ljava/lang/Object;

.field private mStopForeground:Ljava/lang/reflect/Method;

.field private mStopForegroundArgs:[Ljava/lang/Object;

.field public running:Z

.field public start_ip:Ljava/lang/String;

.field public stop_ip:Ljava/lang/String;

.field private th:Ljava/lang/Thread;

.field public verbose:Z


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 32
    const/4 v0, 0x0

    sput-object v0, Lnet/ponury/wifikill/WFKService;->receiver:Landroid/os/ResultReceiver;

    .line 36
    new-array v0, v3, [Ljava/lang/Class;

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v1, v0, v2

    sput-object v0, Lnet/ponury/wifikill/WFKService;->mSetForegroundSignature:[Ljava/lang/Class;

    .line 37
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v0, v2

    const-class v1, Landroid/app/Notification;

    aput-object v1, v0, v3

    sput-object v0, Lnet/ponury/wifikill/WFKService;->mStartForegroundSignature:[Ljava/lang/Class;

    .line 38
    new-array v0, v3, [Ljava/lang/Class;

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v1, v0, v2

    sput-object v0, Lnet/ponury/wifikill/WFKService;->mStopForegroundSignature:[Ljava/lang/Class;

    .line 17
    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 17
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 18
    iput-boolean v0, p0, Lnet/ponury/wifikill/WFKService;->running:Z

    .line 19
    iput-boolean v0, p0, Lnet/ponury/wifikill/WFKService;->verbose:Z

    .line 20
    iput-boolean v0, p0, Lnet/ponury/wifikill/WFKService;->killall:Z

    .line 21
    iput-object v1, p0, Lnet/ponury/wifikill/WFKService;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    .line 22
    iput v0, p0, Lnet/ponury/wifikill/WFKService;->dev_count:I

    .line 23
    iput v0, p0, Lnet/ponury/wifikill/WFKService;->dev_off:I

    .line 24
    iput-object v1, p0, Lnet/ponury/wifikill/WFKService;->start_ip:Ljava/lang/String;

    .line 25
    iput-object v1, p0, Lnet/ponury/wifikill/WFKService;->stop_ip:Ljava/lang/String;

    .line 27
    iput-object v1, p0, Lnet/ponury/wifikill/WFKService;->error:Ljava/lang/String;

    .line 28
    iput-object v1, p0, Lnet/ponury/wifikill/WFKService;->WIFI_IP:Ljava/lang/String;

    .line 29
    const/4 v0, -0x1

    iput v0, p0, Lnet/ponury/wifikill/WFKService;->WFK_PID:I

    .line 31
    new-instance v0, Lnet/ponury/wifikill/WFKService$WFKBinder;

    invoke-direct {v0, p0}, Lnet/ponury/wifikill/WFKService$WFKBinder;-><init>(Lnet/ponury/wifikill/WFKService;)V

    iput-object v0, p0, Lnet/ponury/wifikill/WFKService;->binder:Landroid/os/IBinder;

    .line 33
    iput-object v1, p0, Lnet/ponury/wifikill/WFKService;->th:Ljava/lang/Thread;

    .line 34
    iput-object v1, p0, Lnet/ponury/wifikill/WFKService;->exec:Lnet/ponury/wifikill/Executor;

    .line 44
    new-array v0, v2, [Ljava/lang/Object;

    iput-object v0, p0, Lnet/ponury/wifikill/WFKService;->mSetForegroundArgs:[Ljava/lang/Object;

    .line 45
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    iput-object v0, p0, Lnet/ponury/wifikill/WFKService;->mStartForegroundArgs:[Ljava/lang/Object;

    .line 46
    new-array v0, v2, [Ljava/lang/Object;

    iput-object v0, p0, Lnet/ponury/wifikill/WFKService;->mStopForegroundArgs:[Ljava/lang/Object;

    .line 17
    return-void
.end method

.method static synthetic access$0()Landroid/os/ResultReceiver;
    .locals 1

    .prologue
    .line 32
    sget-object v0, Lnet/ponury/wifikill/WFKService;->receiver:Landroid/os/ResultReceiver;

    return-object v0
.end method

.method static synthetic access$1(Landroid/os/ResultReceiver;)V
    .locals 0

    .prologue
    .line 32
    sput-object p0, Lnet/ponury/wifikill/WFKService;->receiver:Landroid/os/ResultReceiver;

    return-void
.end method

.method private state_changed(I)V
    .locals 2
    .param p1, "state"    # I

    .prologue
    .line 171
    sget-object v0, Lnet/ponury/wifikill/WFKService;->receiver:Landroid/os/ResultReceiver;

    if-eqz v0, :cond_0

    .line 172
    sget-object v0, Lnet/ponury/wifikill/WFKService;->receiver:Landroid/os/ResultReceiver;

    sget-object v1, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    invoke-virtual {v0, p1, v1}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    .line 174
    :cond_0
    if-nez p1, :cond_1

    .line 175
    const/4 v0, 0x0

    iput-boolean v0, p0, Lnet/ponury/wifikill/WFKService;->running:Z

    .line 178
    :goto_0
    return-void

    .line 177
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lnet/ponury/wifikill/WFKService;->running:Z

    goto :goto_0
.end method


# virtual methods
.method check_su()Z
    .locals 1

    .prologue

    .line 239
    new-instance v0, Lnet/ponury/wifikill/Executor;

    invoke-direct {v0}, Lnet/ponury/wifikill/Executor;-><init>()V

    invoke-virtual {v0}, Lnet/ponury/wifikill/Executor;->check_su()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 240
    const/4 v0, 0x1

    .line 242
    :goto_0
    return v0

    .line 241
    :cond_0
    const-string v0, "This phone is not rooted or you didn\'t give root permissions to WiFiKill"

    iput-object v0, p0, Lnet/ponury/wifikill/WFKService;->error:Ljava/lang/String;

    .line 242
    const/4 v0, 0x0

    goto :goto_0
.end method

.method check_wifi()Z
    .locals 3

    .prologue

    .line 230
    invoke-static {p0}, Lnet/ponury/wifikill/wifikill;->wifi_ip(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lnet/ponury/wifikill/WFKService;->WIFI_IP:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1

    if-nez v0, :cond_0

    # wifi_ip returned null; native binary auto-detects IP via default route
    const-string v0, ""

    iput-object v0, p0, Lnet/ponury/wifikill/WFKService;->WIFI_IP:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1

    .line 234
    :cond_0
    const-string v0, "WiFiKill"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "WFKService: ip = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lnet/ponury/wifikill/WFKService;->WIFI_IP:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1


    .line 235
    const/4 v0, 0x1

    return v0
.end method

.method fill_iptables()Z
    .locals 10

    .prologue

    const/4 v9, 0x1

    .line 246
    iget-object v4, p0, Lnet/ponury/wifikill/WFKService;->WIFI_IP:Ljava/lang/String;

    if-nez v4, :cond_0

    const-string v4, "127.0.0.1"

    iput-object v4, p0, Lnet/ponury/wifikill/WFKService;->WIFI_IP:Ljava/lang/String;

    :cond_0
    # The original ran "iptables -F && iptables -t nat -F", which flushes
    # *every* rule on the device, including vendor chains (oem_fwd,
    # tethering, firewall apps) and never puts them back. Instead we own a
    # private chain and only ever insert a jump into it.
    const/4 v9, 0x1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "iptables -w -N wifikill_fwd 2>/dev/null; "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "iptables -w -F wifikill_fwd; "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lnet/ponury/wifikill/wifikill;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "redirect_to"

    const-string v6, "127.0.0.1"

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .local v3, "redirect_to":Ljava/lang/String;
    sget-object v4, Lnet/ponury/wifikill/wifikill;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "use_iptables"

    invoke-interface {v4, v5, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_1

    sget-object v4, Lnet/ponury/wifikill/wifikill;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "iptables_reject"

    const-string v6, "1"

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .local v1, "iptr":I
    packed-switch v1, :pswitch_data_0

    const-string v4, "WiFiKill"

    const-string v5, "Unknown iptables_reject type"


    :goto_0
    .end local v1    # "iptr":I
    :cond_1
    # ip_forward off: we are the man in the middle, not a router
    const-string v4, "echo 0 > /proc/sys/net/ipv4/ip_forward; "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    # hook our chain (idempotent: check first, then insert)
    const-string v4, "iptables -w -C FORWARD -j wifikill_fwd 2>/dev/null || iptables -w -I FORWARD -j wifikill_fwd"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 288
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Lnet/ponury/wifikill/Executor;

    invoke-direct {v4}, Lnet/ponury/wifikill/Executor;-><init>()V

    invoke-virtual {v4, v0}, Lnet/ponury/wifikill/Executor;->exec_cmd(Ljava/lang/String;)I

    move-result v4

    if-eqz v4, :cond_2

    const-string v4, "WiFiKill"

    const-string v5, "killing method error"


    const-string v4, "iptables not available - check killing method in settings"

    iput-object v4, p0, Lnet/ponury/wifikill/WFKService;->error:Ljava/lang/String;

    const/4 v4, 0x0

    return v4

    :cond_2
    return v9

    # reject strategies, appended to our private chain
    :pswitch_0
    const-string v4, "iptables -w -A wifikill_fwd -j DROP; "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :pswitch_1
    const-string v4, "iptables -w -A wifikill_fwd -p tcp -j REJECT --reject-with tcp-reset; "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "iptables -w -A wifikill_fwd -p udp --dport 53 -j ACCEPT; "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "iptables -w -A wifikill_fwd -j DROP; "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :pswitch_2
    const-string v4, "iptables -w -A wifikill_fwd -p tcp -j DNAT --to-destination "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "; "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "iptables -w -A wifikill_fwd -j DROP; "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method handleCommand(Landroid/content/Intent;)V
    .locals 6
    .param p1, "intent"    # Landroid/content/Intent;

    const/16 v1, 0x539

    # Modern foreground service: the API-23-era Notification constructor
    # plus setLatestEventInfo() no longer exist, and API 26+ additionally
    # requires a NotificationChannel. Build the notification properly and
    # call startForeground() directly.
    new-instance v2, Landroid/content/Intent;

    const-class v3, Lnet/ponury/wifikill/wifikill;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "android.intent.action.MAIN"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v3, "android.intent.category.LAUNCHER"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    # PendingIntent must declare mutability from API 31 on
    const/high16 v3, 0x4000000

    invoke-static {p0, v1, v2, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    const-string v3, "wifikill_service"

    invoke-direct {p0, v3}, Lnet/ponury/wifikill/WFKService;->ensure_channel(Ljava/lang/String;)V

    new-instance v2, Landroid/app/Notification$Builder;

    invoke-direct {v2, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    const v4, 0x7f020003

    invoke-virtual {v2, v4}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v2

    const-string v4, "WiFiKill service running"

    invoke-virtual {v2, v4}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    const-string v4, "Tap to open"

    invoke-virtual {v2, v4}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v2

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setChannelId(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v2

    # foregroundServiceType MUST match the manifest attribute
    # (android:foregroundServiceType="specialUse" == 0x40000000).
    const v4, 0x40000000

    invoke-virtual {p0, v1, v2, v4}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;I)V

    return-void
.end method

.method private ensure_channel(Ljava/lang/String;)V
    .locals 4
    .param p1, "id"    # Ljava/lang/String;

    # API 26+ silently drops notifications that have no channel
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/WFKService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-nez v0, :cond_go

    return-void

    :cond_go
    invoke-virtual {v0, p1}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v1

    if-eqz v1, :cond_make

    return-void

    :cond_make
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "WiFiKill"

    const/4 v3, 0x2

    invoke-direct {v1, p1, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    return-void
.end method

.method invokeMethod(Ljava/lang/reflect/Method;[Ljava/lang/Object;)V
    .locals 3
    .param p1, "method"    # Ljava/lang/reflect/Method;
    .param p2, "args"    # [Ljava/lang/Object;

    # kept for binary compatibility; nothing calls the old reflection now
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 2
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 149
    const-string v0, "WiFiKill"

    const-string v1, "Service: onBind()"


    .line 150
    iget-object v0, p0, Lnet/ponury/wifikill/WFKService;->binder:Landroid/os/IBinder;

    return-object v0
.end method

.method public onCreate()V
    .locals 5

    .prologue
    .line 90
    const-string v1, "WiFiKill"

    const-string v2, "WFKService: onCreate()"


    .line 91
    new-instance v1, Lnet/ponury/wifikill/WFKAdapter;

    sget-object v2, Lnet/ponury/wifikill/wifikill;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "sort_method"

    const-string v4, "0"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v1, p0, v2}, Lnet/ponury/wifikill/WFKAdapter;-><init>(Landroid/content/Context;I)V

    iput-object v1, p0, Lnet/ponury/wifikill/WFKService;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    .line 92
    const/4 v1, 0x0

    iput v1, p0, Lnet/ponury/wifikill/WFKService;->dev_off:I

    iput v1, p0, Lnet/ponury/wifikill/WFKService;->dev_count:I

    .line 94
    const-string v1, "notification"

    invoke-virtual {p0, v1}, Lnet/ponury/wifikill/WFKService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    iput-object v1, p0, Lnet/ponury/wifikill/WFKService;->mNM:Landroid/app/NotificationManager;

    # The old code reflected on startForeground/stopForeground/setForeground
    # to support Android 1.x. All of that is available directly now, and
    # setForeground() has been gone since API 14, which used to make this
    # throw IllegalStateException on modern releases.
    const-string v1, "wifikill_service"

    invoke-direct {p0, v1}, Lnet/ponury/wifikill/WFKService;->ensure_channel(Ljava/lang/String;)V

    .line 111
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .prologue
    .line 115
    const-string v0, "WiFiKill"

    const-string v1, "WFKService: onDestroy()"


    .line 116
    const/16 v0, 0x539

    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/WFKService;->stopForegroundCompat(I)V

    .line 118
    const/4 v0, 0x0

    iput-boolean v0, p0, Lnet/ponury/wifikill/WFKService;->running:Z

    .line 119
    return-void
.end method

.method public onStart(Landroid/content/Intent;I)V
    .locals 0
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "startId"    # I

    .prologue
    .line 123
    invoke-virtual {p0, p1}, Lnet/ponury/wifikill/WFKService;->handleCommand(Landroid/content/Intent;)V

    .line 124
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 2
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "flags"    # I
    .param p3, "startId"    # I

    .prologue
    .line 128
    const-string v0, "WiFiKill"

    const-string v1, "WFKService: onStartCommand()"


    .line 129
    invoke-virtual {p0, p1}, Lnet/ponury/wifikill/WFKService;->handleCommand(Landroid/content/Intent;)V

    .line 130
    const/4 v0, 0x1

    return v0
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .locals 2
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 155
    const-string v0, "WiFiKill"

    const-string v1, "Service: onUnbind()"


    .line 156
    const/4 v0, 0x0

    sput-object v0, Lnet/ponury/wifikill/WFKService;->receiver:Landroid/os/ResultReceiver;

    .line 157
    const/4 v0, 0x0

    return v0
.end method

.method public run()V
    .locals 11

    .prologue
    const/4 v10, 0x0

    const/4 v9, 0x2

    const/4 v8, 0x1

    .line 311
    invoke-direct {p0, v8}, Lnet/ponury/wifikill/WFKService;->state_changed(I)V

    .line 313
    const/4 v5, 0x0

    iput-object v5, p0, Lnet/ponury/wifikill/WFKService;->error:Ljava/lang/String;

    .line 315
    :cond_0
    :goto_0
    iget-object v5, p0, Lnet/ponury/wifikill/WFKService;->exec:Lnet/ponury/wifikill/Executor;

    invoke-virtual {v5}, Lnet/ponury/wifikill/Executor;->readLine()Ljava/lang/String;

    move-result-object v4

    .line 316
    .local v4, "s":Ljava/lang/String;
    if-eqz v4, :cond_1

    const-string v5, "stopped"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 364
    :cond_1
    const-string v5, "WiFiKill"

    const-string v6, "WFKService: Thread exiting..."

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 365
    iget-object v5, p0, Lnet/ponury/wifikill/WFKService;->error:Ljava/lang/String;

    if-nez v5, :cond_2

    .line 366
    const-string v5, "Service Stopped"

    iput-object v5, p0, Lnet/ponury/wifikill/WFKService;->error:Ljava/lang/String;

    .line 367
    :cond_2
    invoke-direct {p0, v10}, Lnet/ponury/wifikill/WFKService;->state_changed(I)V

    .line 368
    return-void

    .line 319
    :cond_3
    const-string v5, "WiFiKill"

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Service read= ["

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "]"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6


    .line 320
    const-string v5, "*** PID:"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 321
    const-string v5, "PID:"

    invoke-virtual {v4, v5, v9}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    aget-object v5, v5, v8

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iput v5, p0, Lnet/ponury/wifikill/WFKService;->WFK_PID:I

    .line 323
    :cond_4
    const-string v5, "*** info="
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v5
    if-eqz v5, :check_found_line

    const-string v5, "info="
    invoke-virtual {v4, v5, v9}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;
    move-result-object v5
    aget-object v2, v5, v8
    const-string v5, "\\|"
    invoke-virtual {v2, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v1
    new-instance v0, Landroid/os/Bundle;
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V
    const-string v5, "IP"
    aget-object v6, v1, v8
    invoke-virtual {v0, v5, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    const-string v5, "friendly"
    aget-object v6, v1, v10
    invoke-virtual {v0, v5, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    const-string v5, "manufacturer"
    const/4 v6, 0x2
    aget-object v7, v1, v6
    invoke-virtual {v0, v5, v7}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    const-string v5, "model"
    const/4 v6, 0x3
    aget-object v7, v1, v6
    invoke-virtual {v0, v5, v7}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    sget-object v5, Lnet/ponury/wifikill/WFKService;->receiver:Landroid/os/ResultReceiver;
    if-eqz v5, :check_found_line
    const/16 v6, 0x9
    invoke-virtual {v5, v6, v0}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    :check_found_line
    const-string v5, "*** found="

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 324
    const-string v5, "found="

    invoke-virtual {v4, v5, v9}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    aget-object v2, v5, v8

    .line 325
    .local v2, "device":Ljava/lang/String;
    const-string v5, "\\|"

    invoke-virtual {v2, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 328
    .local v1, "d":[Ljava/lang/String;
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 329
    .local v0, "b":Landroid/os/Bundle;
    const-string v5, "IP"

    aget-object v6, v1, v10

    invoke-virtual {v0, v5, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 330
    const-string v5, "HW"

    aget-object v6, v1, v8

    invoke-virtual {v0, v5, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 331
    sget-object v5, Lnet/ponury/wifikill/WFKService;->receiver:Landroid/os/ResultReceiver;

    if-eqz v5, :cond_5

    .line 332
    sget-object v5, Lnet/ponury/wifikill/WFKService;->receiver:Landroid/os/ResultReceiver;

    const/16 v6, 0x8

    invoke-virtual {v5, v6, v0}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    .line 333
    :cond_5
    iget v5, p0, Lnet/ponury/wifikill/WFKService;->dev_count:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lnet/ponury/wifikill/WFKService;->dev_count:I

    .line 360
    .end local v0    # "b":Landroid/os/Bundle;
    .end local v1    # "d":[Ljava/lang/String;
    .end local v2    # "device":Ljava/lang/String;
    :cond_6
    :goto_1
    const-string v5, "ERROR : "

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 361
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Service Stopped ("

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, "ERROR : "

    invoke-virtual {v4, v6, v9}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v6

    aget-object v6, v6, v8

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ")"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lnet/ponury/wifikill/WFKService;->error:Ljava/lang/String;

    goto/16 :goto_0

    .line 335
    :cond_7
    const-string v5, "*** subnet scan initiating"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 336
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 337
    .restart local v0    # "b":Landroid/os/Bundle;
    const-string v5, "incomplete"

    invoke-virtual {v0, v5, v8}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 338
    sget-object v5, Lnet/ponury/wifikill/WFKService;->receiver:Landroid/os/ResultReceiver;

    if-eqz v5, :cond_6

    .line 339
    sget-object v5, Lnet/ponury/wifikill/WFKService;->receiver:Landroid/os/ResultReceiver;

    const/16 v6, 0x10

    invoke-virtual {v5, v6, v0}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    goto :goto_1

    .line 341
    .end local v0    # "b":Landroid/os/Bundle;
    :cond_8
    const-string v5, "*** subnet scan complete"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_9

    .line 342
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 343
    .restart local v0    # "b":Landroid/os/Bundle;
    const-string v5, "complete"

    invoke-virtual {v0, v5, v8}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 344
    sget-object v5, Lnet/ponury/wifikill/WFKService;->receiver:Landroid/os/ResultReceiver;

    if-eqz v5, :cond_6

    .line 345
    sget-object v5, Lnet/ponury/wifikill/WFKService;->receiver:Landroid/os/ResultReceiver;

    const/16 v6, 0x12

    invoke-virtual {v5, v6, v0}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    goto :goto_1

    .line 347
    .end local v0    # "b":Landroid/os/Bundle;
    :cond_9
    const-string v5, "*** subnet scan"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 348
    const-string v5, "scan "

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    aget-object v5, v5, v8

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 349
    .local v3, "p":I
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 350
    .restart local v0    # "b":Landroid/os/Bundle;
    const-string v5, "scan"

    invoke-virtual {v0, v5, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 351
    sget-object v5, Lnet/ponury/wifikill/WFKService;->receiver:Landroid/os/ResultReceiver;

    if-eqz v5, :cond_6

    .line 352
    sget-object v5, Lnet/ponury/wifikill/WFKService;->receiver:Landroid/os/ResultReceiver;

    const/16 v6, 0x11

    invoke-virtual {v5, v6, v0}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    goto/16 :goto_1

    .line 354
    .end local v0    # "b":Landroid/os/Bundle;
    .end local v3    # "p":I
    :cond_a
    const-string v5, "*** kill confirmed"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 355
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 356
    .restart local v0    # "b":Landroid/os/Bundle;
    const-string v5, "confirmed"

    const-string v6, "confirmed: "

    invoke-virtual {v4, v6, v9}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v6

    aget-object v6, v6, v8

    invoke-virtual {v0, v5, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 357
    sget-object v5, Lnet/ponury/wifikill/WFKService;->receiver:Landroid/os/ResultReceiver;

    if-eqz v5, :cond_6

    .line 358
    sget-object v5, Lnet/ponury/wifikill/WFKService;->receiver:Landroid/os/ResultReceiver;

    const/16 v6, 0x13

    invoke-virtual {v5, v6, v0}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    goto/16 :goto_1
.end method

.method run_wfk()Z
    .locals 4

    .prologue

    .line 298
    new-instance v0, Lnet/ponury/wifikill/Executor;

    invoke-direct {v0}, Lnet/ponury/wifikill/Executor;-><init>()V

    iput-object v0, p0, Lnet/ponury/wifikill/WFKService;->exec:Lnet/ponury/wifikill/Executor;

    .line 299
    iget-object v0, p0, Lnet/ponury/wifikill/WFKService;->exec:Lnet/ponury/wifikill/Executor;

    new-instance v1, Ljava/lang/StringBuilder;

    sget-object v2, Lnet/ponury/wifikill/wifikill;->data_dir:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "/wfk "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lnet/ponury/wifikill/WFKService;->WIFI_IP:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 300
    iget-object v2, p0, Lnet/ponury/wifikill/WFKService;->start_ip:Ljava/lang/String;

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " --start-ip "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lnet/ponury/wifikill/WFKService;->start_ip:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 301
    iget-object v2, p0, Lnet/ponury/wifikill/WFKService;->stop_ip:Ljava/lang/String;

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " --stop-ip "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lnet/ponury/wifikill/WFKService;->stop_ip:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_1
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 302
    iget-boolean v2, p0, Lnet/ponury/wifikill/WFKService;->verbose:Z

    if-eqz v2, :cond_2

    const-string v2, " -vvvvv"

    :goto_2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "; echo \"stopped\"; exit"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 299

    invoke-virtual {v0, v1}, Lnet/ponury/wifikill/Executor;->exec(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 303
    const/4 v0, 0x1

    .line 306
    :goto_3
    return v0

    .line 300
    :cond_0
    const-string v2, ""

    goto :goto_0

    .line 301
    :cond_1
    const-string v2, ""

    goto :goto_1

    .line 302
    :cond_2
    const-string v2, ""

    goto :goto_2

    .line 305
    :cond_3
    const-string v0, "binary crashed!"

    iput-object v0, p0, Lnet/ponury/wifikill/WFKService;->error:Ljava/lang/String;

    .line 306
    const/4 v0, 0x0

    goto :goto_3
.end method

.method public set_state(Ljava/lang/String;IZ)V
    .locals 3
    .param p1, "ip"    # Ljava/lang/String;
    .param p2, "position"    # I
    .param p3, "state"    # Z

    .prologue
    .line 371
    const-string v0, "WiFiKill"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "set_state("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1


    .line 373
    iget-object v0, p0, Lnet/ponury/wifikill/WFKService;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    invoke-virtual {v0, p2}, Lnet/ponury/wifikill/WFKAdapter;->getState(I)Z

    move-result v0

    if-ne v0, p3, :cond_0

    .line 374
    const-string v0, "WiFiKill"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "STATE FOR "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " is the same"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1


    .line 390
    :goto_0
    return-void

    .line 378
    :cond_0
    iget-object v0, p0, Lnet/ponury/wifikill/WFKService;->exec:Lnet/ponury/wifikill/Executor;

    if-nez v0, :cond_1

    .line 379
    const-string v0, "Service stopped unexpectedly"

    iput-object v0, p0, Lnet/ponury/wifikill/WFKService;->error:Ljava/lang/String;

    .line 380
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lnet/ponury/wifikill/WFKService;->state_changed(I)V

    .line 383
    :cond_1
    iget-object v0, p0, Lnet/ponury/wifikill/WFKService;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    invoke-virtual {v0, p2, p3}, Lnet/ponury/wifikill/WFKAdapter;->setState(IZ)V

    .line 385
    iget-object v0, p0, Lnet/ponury/wifikill/WFKService;->exec:Lnet/ponury/wifikill/Executor;

    new-instance v1, Ljava/lang/StringBuilder;

    if-eqz p3, :cond_2

    const-string v2, "1"

    :goto_1
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lnet/ponury/wifikill/Executor;->writeLine(Ljava/lang/String;)Z

    .line 386
    if-eqz p3, :cond_3

    .line 387
    iget v0, p0, Lnet/ponury/wifikill/WFKService;->dev_off:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lnet/ponury/wifikill/WFKService;->dev_off:I

    goto :goto_0

    .line 385
    :cond_2
    const-string v2, "0"

    goto :goto_1

    .line 389
    :cond_3
    iget v0, p0, Lnet/ponury/wifikill/WFKService;->dev_off:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iput v0, p0, Lnet/ponury/wifikill/WFKService;->dev_off:I

    goto :goto_0
.end method

.method startForegroundCompat(ILandroid/app/Notification;)V
    .locals 2
    .param p1, "id"    # I
    .param p2, "notification"    # Landroid/app/Notification;

    # Direct platform API; the reflection shim was only needed on API < 5.
    # Type must match android:foregroundServiceType="specialUse".
    const v0, 0x40000000

    invoke-virtual {p0, p1, p2, v0}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;I)V

    return-void
.end method

.method stopForegroundCompat(I)V
    .locals 1
    .param p1, "id"    # I

    # stopForeground(boolean) removed the notification; the modern
    # STICKY-less call is equivalent for our purpose.
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/app/Service;->stopForeground(I)V

    return-void
.end method

.method public stop_search()V
    .locals 2

    .prologue
    .line 393
    iget-object v0, p0, Lnet/ponury/wifikill/WFKService;->exec:Lnet/ponury/wifikill/Executor;

    const-string v1, "stop_search"

    invoke-virtual {v0, v1}, Lnet/ponury/wifikill/Executor;->writeLine(Ljava/lang/String;)Z

    .line 394
    return-void
.end method

.method public wfk_start(ZZLjava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "verbose"    # Z
    .param p2, "killall"    # Z
    .param p3, "start_ip"    # Ljava/lang/String;
    .param p4, "stop_ip"    # Ljava/lang/String;

    .prologue
    .line 212
    iput-boolean p1, p0, Lnet/ponury/wifikill/WFKService;->verbose:Z

    .line 213
    iput-boolean p2, p0, Lnet/ponury/wifikill/WFKService;->killall:Z

    .line 214
    iput-object p3, p0, Lnet/ponury/wifikill/WFKService;->start_ip:Ljava/lang/String;

    .line 215
    iput-object p4, p0, Lnet/ponury/wifikill/WFKService;->stop_ip:Ljava/lang/String;

    .line 217
    const/4 v0, 0x0

    iput-object v0, p0, Lnet/ponury/wifikill/WFKService;->error:Ljava/lang/String;


    .line 218
    new-instance v0, Lnet/ponury/wifikill/Executor;

    invoke-direct {v0}, Lnet/ponury/wifikill/Executor;-><init>()V

    const-string v1, "killall -9 wfk"

    invoke-virtual {v0, v1}, Lnet/ponury/wifikill/Executor;->exec_cmd(Ljava/lang/String;)I

    .line 220
    invoke-virtual {p0}, Lnet/ponury/wifikill/WFKService;->check_wifi()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;
    move-result-object v1

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lnet/ponury/wifikill/WFKService;->check_su()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;
    move-result-object v1

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lnet/ponury/wifikill/WFKService;->fill_iptables()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;
    move-result-object v1

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lnet/ponury/wifikill/WFKService;->run_wfk()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;
    move-result-object v1

    if-nez v0, :cond_1

    .line 221
    :cond_0
    iget-object v0, p0, Lnet/ponury/wifikill/WFKService;->error:Ljava/lang/String;
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    const-string v2, "WFKService gate failed, error="

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lnet/ponury/wifikill/WFKService;->state_changed(I)V

    .line 227
    :goto_0
    return-void

    .line 225
    :cond_1
    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lnet/ponury/wifikill/WFKService;->th:Ljava/lang/Thread;

    .line 226
    iget-object v0, p0, Lnet/ponury/wifikill/WFKService;->th:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_0
.end method

.method public wfk_stop()V
    .locals 6

    .prologue
    const/4 v5, 0x0
    const/4 v4, -0x1

    .line 181
    iput v5, p0, Lnet/ponury/wifikill/WFKService;->dev_off:I

    iput v5, p0, Lnet/ponury/wifikill/WFKService;->dev_count:I

    .line 183
    iget-object v1, p0, Lnet/ponury/wifikill/WFKService;->th:Ljava/lang/Thread;

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lnet/ponury/wifikill/WFKService;->running:Z

    if-nez v1, :cond_1

    :cond_0
    # Nothing running, but the iptables chain may still be hooked from a
    # previous session (e.g. the process was killed). Always clean up.
    invoke-direct {p0}, Lnet/ponury/wifikill/WFKService;->cleanup_session()V

    goto :goto_0

    :cond_1
    .line 186
    iget v1, p0, Lnet/ponury/wifikill/WFKService;->WFK_PID:I

    if-eq v1, v4, :cond_2

    # SIGINT first: the engine restores the ARP table and unhooks cleanly.
    # The old code sent SIGINT, slept 6s and then always SIGKILLed, which
    # could cut the restore short.
    new-instance v1, Lnet/ponury/wifikill/Executor;

    invoke-direct {v1}, Lnet/ponury/wifikill/Executor;-><init>()V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "kill -2 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lnet/ponury/wifikill/WFKService;->WFK_PID:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lnet/ponury/wifikill/Executor;->exec_cmd(Ljava/lang/String;)I

    # give it time to put the ARP tables back
    const-wide/16 v1, 0x9c4

    invoke-static {v1, v2}, Lnet/ponury/wifikill/wifikill;->sleep(J)V

    new-instance v1, Lnet/ponury/wifikill/Executor;

    invoke-direct {v1}, Lnet/ponury/wifikill/Executor;-><init>()V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "kill -9 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lnet/ponury/wifikill/WFKService;->WFK_PID:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lnet/ponury/wifikill/Executor;->exec_cmd(Ljava/lang/String;)I

    goto :goto_1

    .line 194
    :cond_2
    new-instance v1, Lnet/ponury/wifikill/Executor;

    invoke-direct {v1}, Lnet/ponury/wifikill/Executor;-><init>()V

    const-string v2, "killall -9 wfk"

    invoke-virtual {v1, v2}, Lnet/ponury/wifikill/Executor;->exec_cmd(Ljava/lang/String;)I

    .line 196
    :goto_1
    new-instance v1, Lnet/ponury/wifikill/Executor;

    invoke-direct {v1}, Lnet/ponury/wifikill/Executor;-><init>()V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "kill -9 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lnet/ponury/wifikill/WFKService;->exec:Lnet/ponury/wifikill/Executor;

    if-eqz v3, :cond_killdone

    iget v3, v3, Lnet/ponury/wifikill/Executor;->pid:I

    if-lez v3, :cond_killdone

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lnet/ponury/wifikill/Executor;->exec_cmd(Ljava/lang/String;)I

    :cond_killdone
    .line 198
    iget-object v1, p0, Lnet/ponury/wifikill/WFKService;->th:Ljava/lang/Thread;

    if-eqz v1, :cond_after_join

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    :try_start_0
    invoke-virtual {v1}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_after_join
    # remove the iptables hook and restore the FORWARD policy
    invoke-direct {p0}, Lnet/ponury/wifikill/WFKService;->cleanup_session()V

    .line 206
    iput v4, p0, Lnet/ponury/wifikill/WFKService;->WFK_PID:I

    .line 207
    const/4 v1, 0x0

    iput-object v1, p0, Lnet/ponury/wifikill/WFKService;->th:Ljava/lang/Thread;

    .line 208
    iput-boolean v5, p0, Lnet/ponury/wifikill/WFKService;->running:Z

    :goto_0
    return-void
.end method

.method private cleanup_session()V
    .locals 3

    # Undo every side effect fill_iptables() created, and leave the rest of
    # the device's firewall untouched.
    const-string v0, "iptables -w -D FORWARD -j wifikill_fwd 2>/dev/null; iptables -w -F wifikill_fwd 2>/dev/null; iptables -w -X wifikill_fwd 2>/dev/null; iptables -w -P FORWARD ACCEPT; killall -9 wfk 2>/dev/null; true"

    new-instance v1, Lnet/ponury/wifikill/Executor;

    invoke-direct {v1}, Lnet/ponury/wifikill/Executor;-><init>()V

    invoke-virtual {v1, v0}, Lnet/ponury/wifikill/Executor;->exec_cmd(Ljava/lang/String;)I

    return-void
.end method
