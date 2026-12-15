.class public Lnet/ponury/wifikill/Up2DateChecker;
.super Landroid/os/AsyncTask;
.source "Up2DateChecker.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field private C:Landroid/content/Context;

.field private msg:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4
    .param p1, "a_C"    # Landroid/content/Context;

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 22
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 20
    iput-object v2, p0, Lnet/ponury/wifikill/Up2DateChecker;->msg:Ljava/lang/String;

    .line 23
    iput-object p1, p0, Lnet/ponury/wifikill/Up2DateChecker;->C:Landroid/content/Context;

    # The update endpoint (wifikill.ponury.net) died around 2013. Querying it
    # only stalls on DNS/TCP and pops a pointless toast, so it is disabled.
    return-void

    .line 24
    iget-object v0, p0, Lnet/ponury/wifikill/Up2DateChecker;->C:Landroid/content/Context;

    const-string v1, "Checking for updates"

    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 25
    const-string v0, "WiFiKill"

    const-string v1, "Checking for updates"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    aput-object v2, v0, v3

    const/4 v1, 0x1

    aput-object v2, v0, v1

    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/Up2DateChecker;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 27
    return-void
.end method

.method static synthetic access$2(Lnet/ponury/wifikill/Up2DateChecker;)Landroid/content/Context;
    .locals 1

    .prologue
    .line 19
    iget-object v0, p0, Lnet/ponury/wifikill/Up2DateChecker;->C:Landroid/content/Context;

    return-object v0
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lnet/ponury/wifikill/Up2DateChecker;->doInBackground([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/String;)Ljava/lang/String;
    .locals 10
    .param p1, "arg0"    # [Ljava/lang/String;

    .prologue
    .line 33
    :try_start_0
    iget-object v7, p0, Lnet/ponury/wifikill/Up2DateChecker;->C:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    iget-object v8, p0, Lnet/ponury/wifikill/Up2DateChecker;->C:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    invoke-virtual {v7, v8, v9}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v4

    .line 34
    .local v4, "pinfo":Landroid/content/pm/PackageInfo;
    iget-object v6, v4, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 36
    .local v6, "versionName":Ljava/lang/String;
    const-string v7, "WiFiKill"

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Current version="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_1

    .line 39
    :try_start_1
    new-instance v5, Ljava/net/URL;

    const-string v7, "http://wifikill.ponury.net/current.php"

    invoke-direct {v5, v7}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 40
    .local v5, "url":Ljava/net/URL;
    invoke-virtual {v5}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    .line 41
    .local v1, "conn":Ljava/net/URLConnection;
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v7, Ljava/io/InputStreamReader;

    invoke-virtual {v1}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 42
    .local v0, "br":Ljava/io/BufferedReader;
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    .line 44
    .local v3, "line":Ljava/lang/String;
    const-string v7, "FaceNiff"

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "READ = ["

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "]"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 46
    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_0

    .line 47
    const-string v7, "WiFiKill"

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "New update found "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " => "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object v7, v3

    .line 59
    .end local v0    # "br":Ljava/io/BufferedReader;
    .end local v1    # "conn":Ljava/net/URLConnection;
    .end local v3    # "line":Ljava/lang/String;
    .end local v4    # "pinfo":Landroid/content/pm/PackageInfo;
    .end local v5    # "url":Ljava/net/URL;
    .end local v6    # "versionName":Ljava/lang/String;
    :goto_0
    return-object v7

    .line 50
    .restart local v0    # "br":Ljava/io/BufferedReader;
    .restart local v1    # "conn":Ljava/net/URLConnection;
    .restart local v3    # "line":Ljava/lang/String;
    .restart local v4    # "pinfo":Landroid/content/pm/PackageInfo;
    .restart local v5    # "url":Ljava/net/URL;
    .restart local v6    # "versionName":Ljava/lang/String;
    :cond_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    .line 59
    .end local v0    # "br":Ljava/io/BufferedReader;
    .end local v1    # "conn":Ljava/net/URLConnection;
    .end local v3    # "line":Ljava/lang/String;
    .end local v4    # "pinfo":Landroid/content/pm/PackageInfo;
    .end local v5    # "url":Ljava/net/URL;
    .end local v6    # "versionName":Ljava/lang/String;
    :goto_1
    const/4 v7, 0x0

    goto :goto_0

    .line 51
    .restart local v4    # "pinfo":Landroid/content/pm/PackageInfo;
    .restart local v6    # "versionName":Ljava/lang/String;
    :catch_0
    move-exception v7

    move-object v2, v7

    .line 52
    .local v2, "e":Ljava/lang/Exception;
    :try_start_2
    const-string v7, "WiFiKill"

    const-string v8, "Unable to fetch version information"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    const-string v7, "Unable to fetch version information"

    iput-object v7, p0, Lnet/ponury/wifikill/Up2DateChecker;->msg:Ljava/lang/String;
    :try_end_2
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    .line 55
    .end local v2    # "e":Ljava/lang/Exception;
    .end local v4    # "pinfo":Landroid/content/pm/PackageInfo;
    .end local v6    # "versionName":Ljava/lang/String;
    :catch_1
    move-exception v7

    move-object v2, v7

    .line 56
    .local v2, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    const-string v7, "WiFiKill"

    const-string v8, "Unable to get version information"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    const-string v7, "Unable to get version information"

    iput-object v7, p0, Lnet/ponury/wifikill/Up2DateChecker;->msg:Ljava/lang/String;

    goto :goto_1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lnet/ponury/wifikill/Up2DateChecker;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .locals 7
    .param p1, "s"    # Ljava/lang/String;

    .prologue
    .line 64
    iget-object v0, p0, Lnet/ponury/wifikill/Up2DateChecker;->msg:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 65
    iget-object v0, p0, Lnet/ponury/wifikill/Up2DateChecker;->C:Landroid/content/Context;

    const-string v1, "Unable to fetch version information"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 67
    :cond_0
    if-nez p1, :cond_1

    .line 81
    :goto_0
    return-void

    .line 70
    :cond_1
    new-instance v0, Lnet/ponury/wifikill/WFKAlert;

    iget-object v1, p0, Lnet/ponury/wifikill/Up2DateChecker;->C:Landroid/content/Context;

    const-string v2, "Update"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "New version of WiFiKill is available: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n\nPress \"Go To Website\" or Back button to dismiss"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "Go To Website"

    new-instance v5, Lnet/ponury/wifikill/Up2DateChecker$1;

    invoke-direct {v5, p0}, Lnet/ponury/wifikill/Up2DateChecker$1;-><init>(Lnet/ponury/wifikill/Up2DateChecker;)V

    .line 80
    const/4 v6, 0x0

    .line 70
    invoke-direct/range {v0 .. v6}, Lnet/ponury/wifikill/WFKAlert;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnDismissListener;)V

    goto :goto_0
.end method
