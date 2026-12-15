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

    if-nez v0, :cond_0

    .line 231
    const-string v0, "WiFi not connected!"

    iput-object v0, p0, Lnet/ponury/wifikill/WFKService;->error:Ljava/lang/String;

    .line 232
    const/4 v0, 0x0

    .line 235
    :goto_0
    return v0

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

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    const/4 v0, 0x1

    goto :goto_0
.end method

.method fill_iptables()Z
    .locals 10

    .prologue
    const/4 v9, 0x1

    .line 246
    iget-object v4, p0, Lnet/ponury/wifikill/WFKService;->WIFI_IP:Ljava/lang/String;

    if-nez v4, :cond_0

    .line 247
    const-string v4, "127.0.0.1"

    iput-object v4, p0, Lnet/ponury/wifikill/WFKService;->WIFI_IP:Ljava/lang/String;

    .line 248
    :cond_0
    const-string v0, "echo 0 > /proc/sys/net/ipv4/ip_forward"

    .line 249
    .local v0, "cmd":Ljava/lang/String;
    const-string v2, "Error executing: echo 0 > /proc/sys/net/ipv4/ip_forward"

    .line 250
    .local v2, "perror":Ljava/lang/String;
    sget-object v4, Lnet/ponury/wifikill/wifikill;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "redirect_to"

    const-string v6, "127.0.0.1"

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 252
    .local v3, "redirect_to":Ljava/lang/String;
    sget-object v4, Lnet/ponury/wifikill/wifikill;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "use_iptables"

    invoke-interface {v4, v5, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 253
    sget-object v4, Lnet/ponury/wifikill/wifikill;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "iptables_reject"

    const-string v6, "1"

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 254
    .local v1, "iptr":I
    const-string v4, "WiFiKill"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "reject = "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v6, Lnet/ponury/wifikill/wifikill;->prefs:Landroid/content/SharedPreferences;

    const-string v7, "iptables_reject"

    const-string v8, "6"

    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    packed-switch v1, :pswitch_data_0

    .line 283
    const-string v4, "WiFiKill"

    const-string v5, "Unknown iptables_reject type"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    :goto_0
    const-string v4, "WiFiKill"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "iptr = "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    .end local v1    # "iptr":I
    :cond_1
    new-instance v4, Lnet/ponury/wifikill/Executor;

    invoke-direct {v4}, Lnet/ponury/wifikill/Executor;-><init>()V

    invoke-virtual {v4, v0}, Lnet/ponury/wifikill/Executor;->exec_cmd(Ljava/lang/String;)I

    move-result v4

    if-eqz v4, :cond_2

    .line 289
    const-string v4, "WiFiKill"

    const-string v5, "killing method error"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "\nCheck killing methods in settings"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lnet/ponury/wifikill/WFKService;->error:Ljava/lang/String;

    .line 291
    const/4 v4, 0x0

    .line 294
    :goto_1
    return v4

    .line 259
    .restart local v1    # "iptr":I
    :pswitch_0
    const-string v0, "echo 1 > /proc/sys/net/ipv4/ip_forward && iptables -F && iptables -t nat -F && iptables -P FORWARD DROP"

    .line 262
    const-string v2, "DROP policy not available or no iptables support"

    .line 263
    goto :goto_0

    .line 266
    :pswitch_1
    const-string v0, "echo 1 > /proc/sys/net/ipv4/ip_forward && iptables -F && iptables -t nat -F && iptables -P FORWARD DROP && iptables -I FORWARD -p tcp -j REJECT --reject-with tcp-reset && iptables -I FORWARD -p udp --dport 53 -j ACCEPT"

    .line 271
    const-string v2, "REJECT target not available or no iptables support"

    .line 272
    goto :goto_0

    .line 275
    :pswitch_2
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "echo 1 > /proc/sys/net/ipv4/ip_forward && iptables -F && iptables -t nat -F && iptables -P FORWARD ACCEPT && iptables -t nat -I POSTROUTING -s 0/0 -j MASQUERADE && iptables -t nat -I PREROUTING -j DNAT -p tcp --to "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 279
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 275
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 280
    const-string v2, "NAT table or DNAT target not available or no iptables support"

    .line 281
    goto :goto_0

    .end local v1    # "iptr":I
    :cond_2
    move v4, v9

    .line 294
    goto :goto_1

    .line 256
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method handleCommand(Landroid/content/Intent;)V
    .locals 8
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    const/4 v7, 0x0

    .line 134
    const-string v3, "WiFiKill service running"

    .line 136
    .local v3, "text":Ljava/lang/CharSequence;
    new-instance v2, Landroid/app/Notification;

    const v4, 0x7f020003

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-direct {v2, v4, v3, v5, v6}, Landroid/app/Notification;-><init>(ILjava/lang/CharSequence;J)V

    .line 137
    .local v2, "notification":Landroid/app/Notification;
    new-instance v0, Landroid/content/Intent;

    const-class v4, Lnet/ponury/wifikill/wifikill;

    invoke-direct {v0, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 138
    .local v0, "I":Landroid/content/Intent;
    const-string v4, "android.intent.action.MAIN"

    invoke-virtual {v0, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 139
    const-string v4, "android.intent.category.LAUNCHER"

    invoke-virtual {v0, v4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 141
    invoke-static {p0, v7, v0, v7}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 143
    .local v1, "contentIntent":Landroid/app/PendingIntent;
    const-string v4, "WiFiKill"

    invoke-virtual {v2, p0, v4, v3, v1}, Landroid/app/Notification;->setLatestEventInfo(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 144
    const/16 v4, 0x539

    invoke-virtual {p0, v4, v2}, Lnet/ponury/wifikill/WFKService;->startForegroundCompat(ILandroid/app/Notification;)V

    .line 145
    return-void
.end method

.method invokeMethod(Ljava/lang/reflect/Method;[Ljava/lang/Object;)V
    .locals 3
    .param p1, "method"    # Ljava/lang/reflect/Method;
    .param p2, "args"    # [Ljava/lang/Object;

    .prologue
    .line 50
    :try_start_0
    iget-object v1, p0, Lnet/ponury/wifikill/WFKService;->mStartForeground:Ljava/lang/reflect/Method;

    iget-object v2, p0, Lnet/ponury/wifikill/WFKService;->mStartForegroundArgs:[Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1

    .line 56
    :goto_0
    return-void

    .line 51
    :catch_0
    move-exception v1

    move-object v0, v1

    .line 52
    .local v0, "e":Ljava/lang/reflect/InvocationTargetException;
    const-string v1, "WiFiKill"

    const-string v2, "Unable to invoke method"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    .line 53
    .end local v0    # "e":Ljava/lang/reflect/InvocationTargetException;
    :catch_1
    move-exception v1

    move-object v0, v1

    .line 54
    .local v0, "e":Ljava/lang/IllegalAccessException;
    const-string v1, "WiFiKill"

    const-string v2, "Unable to invoke method"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 2
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 149
    const-string v0, "WiFiKill"

    const-string v1, "Service: onBind()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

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

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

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

    .line 96
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "startForeground"

    .line 97
    sget-object v3, Lnet/ponury/wifikill/WFKService;->mStartForegroundSignature:[Ljava/lang/Class;

    .line 96
    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lnet/ponury/wifikill/WFKService;->mStartForeground:Ljava/lang/reflect/Method;

    .line 98
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "stopForeground"

    .line 99
    sget-object v3, Lnet/ponury/wifikill/WFKService;->mStopForegroundSignature:[Ljava/lang/Class;

    .line 98
    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lnet/ponury/wifikill/WFKService;->mStopForeground:Ljava/lang/reflect/Method;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    .line 105
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "setForeground"

    .line 106
    sget-object v3, Lnet/ponury/wifikill/WFKService;->mSetForegroundSignature:[Ljava/lang/Class;

    .line 105
    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lnet/ponury/wifikill/WFKService;->mSetForeground:Ljava/lang/reflect/Method;
    :try_end_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_1

    .line 111
    :goto_0
    return-void

    .line 100
    :catch_0
    move-exception v1

    move-object v0, v1

    .line 101
    .local v0, "e":Ljava/lang/NoSuchMethodException;
    const/4 v1, 0x0

    iput-object v1, p0, Lnet/ponury/wifikill/WFKService;->mStopForeground:Ljava/lang/reflect/Method;

    iput-object v1, p0, Lnet/ponury/wifikill/WFKService;->mStartForeground:Ljava/lang/reflect/Method;

    goto :goto_0

    .line 107
    .end local v0    # "e":Ljava/lang/NoSuchMethodException;
    :catch_1
    move-exception v1

    move-object v0, v1

    .line 108
    .restart local v0    # "e":Ljava/lang/NoSuchMethodException;
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 109
    const-string v2, "OS doesn\'t have Service.startForeground OR Service.setForeground!"

    .line 108
    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public onDestroy()V
    .locals 2

    .prologue
    .line 115
    const-string v0, "WiFiKill"

    const-string v1, "WFKService: onDestroy()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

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

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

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

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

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

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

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

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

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

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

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
    .locals 3
    .param p1, "id"    # I
    .param p2, "notification"    # Landroid/app/Notification;

    .prologue
    const/4 v2, 0x0

    .line 59
    iget-object v0, p0, Lnet/ponury/wifikill/WFKService;->mStartForeground:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    .line 60
    iget-object v0, p0, Lnet/ponury/wifikill/WFKService;->mStartForegroundArgs:[Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v2

    .line 61
    iget-object v0, p0, Lnet/ponury/wifikill/WFKService;->mStartForegroundArgs:[Ljava/lang/Object;

    const/4 v1, 0x1

    aput-object p2, v0, v1

    .line 62
    iget-object v0, p0, Lnet/ponury/wifikill/WFKService;->mStartForeground:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lnet/ponury/wifikill/WFKService;->mStartForegroundArgs:[Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lnet/ponury/wifikill/WFKService;->invokeMethod(Ljava/lang/reflect/Method;[Ljava/lang/Object;)V

    .line 68
    :goto_0
    return-void

    .line 65
    :cond_0
    iget-object v0, p0, Lnet/ponury/wifikill/WFKService;->mSetForegroundArgs:[Ljava/lang/Object;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v1, v0, v2

    .line 66
    iget-object v0, p0, Lnet/ponury/wifikill/WFKService;->mSetForeground:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lnet/ponury/wifikill/WFKService;->mSetForegroundArgs:[Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lnet/ponury/wifikill/WFKService;->invokeMethod(Ljava/lang/reflect/Method;[Ljava/lang/Object;)V

    .line 67
    iget-object v0, p0, Lnet/ponury/wifikill/WFKService;->mNM:Landroid/app/NotificationManager;

    invoke-virtual {v0, p1, p2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    goto :goto_0
.end method

.method stopForegroundCompat(I)V
    .locals 4
    .param p1, "id"    # I

    .prologue
    const/4 v3, 0x0

    .line 71
    iget-object v1, p0, Lnet/ponury/wifikill/WFKService;->mStopForeground:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_0

    .line 72
    iget-object v1, p0, Lnet/ponury/wifikill/WFKService;->mStopForegroundArgs:[Ljava/lang/Object;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v2, v1, v3

    .line 74
    :try_start_0
    iget-object v1, p0, Lnet/ponury/wifikill/WFKService;->mStopForeground:Ljava/lang/reflect/Method;

    iget-object v2, p0, Lnet/ponury/wifikill/WFKService;->mStopForegroundArgs:[Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1

    .line 86
    :goto_0
    return-void

    .line 75
    :catch_0
    move-exception v1

    move-object v0, v1

    .line 76
    .local v0, "e":Ljava/lang/reflect/InvocationTargetException;
    const-string v1, "ApiDemos"

    const-string v2, "Unable to invoke stopForeground"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    .line 77
    .end local v0    # "e":Ljava/lang/reflect/InvocationTargetException;
    :catch_1
    move-exception v1

    move-object v0, v1

    .line 78
    .local v0, "e":Ljava/lang/IllegalAccessException;
    const-string v1, "ApiDemos"

    const-string v2, "Unable to invoke stopForeground"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    .line 83
    .end local v0    # "e":Ljava/lang/IllegalAccessException;
    :cond_0
    iget-object v1, p0, Lnet/ponury/wifikill/WFKService;->mNM:Landroid/app/NotificationManager;

    invoke-virtual {v1, p1}, Landroid/app/NotificationManager;->cancel(I)V

    .line 84
    iget-object v1, p0, Lnet/ponury/wifikill/WFKService;->mSetForegroundArgs:[Ljava/lang/Object;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v2, v1, v3

    .line 85
    iget-object v1, p0, Lnet/ponury/wifikill/WFKService;->mSetForeground:Ljava/lang/reflect/Method;

    iget-object v2, p0, Lnet/ponury/wifikill/WFKService;->mSetForegroundArgs:[Ljava/lang/Object;

    invoke-virtual {p0, v1, v2}, Lnet/ponury/wifikill/WFKService;->invokeMethod(Ljava/lang/reflect/Method;[Ljava/lang/Object;)V

    goto :goto_0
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
    .locals 2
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

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lnet/ponury/wifikill/WFKService;->check_su()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lnet/ponury/wifikill/WFKService;->fill_iptables()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lnet/ponury/wifikill/WFKService;->run_wfk()Z

    move-result v0

    if-nez v0, :cond_1

    .line 221
    :cond_0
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

    .line 209
    :cond_0
    :goto_0
    return-void

    .line 186
    :cond_1
    iget v1, p0, Lnet/ponury/wifikill/WFKService;->WFK_PID:I

    if-eq v1, v4, :cond_2

    .line 187
    const-string v1, "WiFiKill"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Service: killing - sending INT to "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lnet/ponury/wifikill/WFKService;->WFK_PID:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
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

    .line 190
    const-wide/16 v1, 0x1770

    invoke-static {v1, v2}, Lnet/ponury/wifikill/wifikill;->sleep(J)V

    .line 191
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

    .line 196
    :goto_1
    new-instance v1, Lnet/ponury/wifikill/Executor;

    invoke-direct {v1}, Lnet/ponury/wifikill/Executor;-><init>()V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "kill -9 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lnet/ponury/wifikill/WFKService;->exec:Lnet/ponury/wifikill/Executor;

    iget v3, v3, Lnet/ponury/wifikill/Executor;->pid:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lnet/ponury/wifikill/Executor;->exec_cmd(Ljava/lang/String;)I

    .line 198
    iget-object v1, p0, Lnet/ponury/wifikill/WFKService;->th:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 200
    :try_start_0
    iget-object v1, p0, Lnet/ponury/wifikill/WFKService;->th:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 206
    :goto_2
    iput v4, p0, Lnet/ponury/wifikill/WFKService;->WFK_PID:I

    .line 207
    const/4 v1, 0x0

    iput-object v1, p0, Lnet/ponury/wifikill/WFKService;->th:Ljava/lang/Thread;

    .line 208
    iput-boolean v5, p0, Lnet/ponury/wifikill/WFKService;->running:Z

    goto :goto_0

    .line 194
    :cond_2
    new-instance v1, Lnet/ponury/wifikill/Executor;

    invoke-direct {v1}, Lnet/ponury/wifikill/Executor;-><init>()V

    const-string v2, "killall -9 wfk"

    invoke-virtual {v1, v2}, Lnet/ponury/wifikill/Executor;->exec_cmd(Ljava/lang/String;)I

    goto :goto_1

    .line 201
    :catch_0
    move-exception v1

    move-object v0, v1

    .line 202
    .local v0, "e":Ljava/lang/InterruptedException;
    const-string v1, "WiFiKill"

    const-string v2, "WFKService: failed to stop service WTF?!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_2
.end method
