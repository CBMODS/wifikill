.class public Lnet/ponury/wifikill/m2v_loader;
.super Landroid/os/AsyncTask;
.source "m2v_loader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/ponury/wifikill/m2v_loader$load_dialog;
    }
.end annotation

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

.field private count:I

.field private elems:I

.field private ld:Lnet/ponury/wifikill/m2v_loader$load_dialog;

.field private tv:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "a_C"    # Landroid/content/Context;

    .prologue
    const/4 v0, 0x0

    .line 21
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 16
    iput-object v0, p0, Lnet/ponury/wifikill/m2v_loader;->ld:Lnet/ponury/wifikill/m2v_loader$load_dialog;

    .line 17
    iput-object v0, p0, Lnet/ponury/wifikill/m2v_loader;->tv:Landroid/widget/TextView;

    .line 18
    const/16 v0, 0x3c8f

    iput v0, p0, Lnet/ponury/wifikill/m2v_loader;->elems:I

    .line 19
    const/4 v0, 0x0

    iput v0, p0, Lnet/ponury/wifikill/m2v_loader;->count:I

    .line 22
    iput-object p1, p0, Lnet/ponury/wifikill/m2v_loader;->C:Landroid/content/Context;

    .line 23
    return-void
.end method

.method static synthetic access$3(Lnet/ponury/wifikill/m2v_loader;)Landroid/content/Context;
    .locals 1

    .prologue
    .line 15
    iget-object v0, p0, Lnet/ponury/wifikill/m2v_loader;->C:Landroid/content/Context;

    return-object v0
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lnet/ponury/wifikill/m2v_loader;->doInBackground([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/String;)Ljava/lang/String;
    .locals 9
    .param p1, "arg0"    # [Ljava/lang/String;

    .prologue
    const/4 v8, 0x0

    .line 45
    :try_start_0
    iget-object v5, p0, Lnet/ponury/wifikill/m2v_loader;->C:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    const-string v6, "m2v.txt"

    invoke-virtual {v5, v6}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    .line 46
    .local v2, "is":Ljava/io/InputStream;
    new-instance v0, Ljava/io/DataInputStream;

    invoke-direct {v0, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 49
    .local v0, "dis":Ljava/io/DataInputStream;
    :goto_0
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readLine()Ljava/lang/String;

    move-result-object v3

    .local v3, "line":Ljava/lang/String;
    if-nez v3, :cond_0

    .line 59
    .end local v0    # "dis":Ljava/io/DataInputStream;
    .end local v2    # "is":Ljava/io/InputStream;
    .end local v3    # "line":Ljava/lang/String;
    :goto_1
    return-object v8

    .line 50
    .restart local v0    # "dis":Ljava/io/DataInputStream;
    .restart local v2    # "is":Ljava/io/InputStream;
    .restart local v3    # "line":Ljava/lang/String;
    :cond_0
    const-string v5, " "

    const/4 v6, 0x2

    invoke-virtual {v3, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    .line 51
    .local v4, "v":[Ljava/lang/String;
    sget-object v5, Lnet/ponury/wifikill/wifikill;->m2v:Ljava/util/HashMap;

    const/4 v6, 0x0

    aget-object v6, v4, v6

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    aget-object v7, v4, v7

    invoke-virtual {v5, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/String;

    const/4 v6, 0x0

    const/4 v7, 0x0

    aput-object v7, v5, v6

    const/4 v6, 0x1

    const/4 v7, 0x0

    aput-object v7, v5, v6

    invoke-virtual {p0, v5}, Lnet/ponury/wifikill/m2v_loader;->publishProgress([Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 54
    .end local v0    # "dis":Ljava/io/DataInputStream;
    .end local v2    # "is":Ljava/io/InputStream;
    .end local v3    # "line":Ljava/lang/String;
    .end local v4    # "v":[Ljava/lang/String;
    :catch_0
    move-exception v5

    move-object v1, v5

    .line 55
    .local v1, "e":Ljava/io/IOException;
    const-string v5, "WiFiKill"

    const-string v6, "Unable to open m2v.txt assets"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lnet/ponury/wifikill/m2v_loader;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .locals 2
    .param p1, "result"    # Ljava/lang/String;

    .prologue
    .line 70
    const-string v0, "WiFiKill"

    const-string v1, "m2v onPostExecute"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    iget-object v0, p0, Lnet/ponury/wifikill/m2v_loader;->ld:Lnet/ponury/wifikill/m2v_loader$load_dialog;

    invoke-virtual {v0}, Lnet/ponury/wifikill/m2v_loader$load_dialog;->dismiss()V

    .line 72
    return-void
.end method

.method protected bridge varargs synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lnet/ponury/wifikill/m2v_loader;->onProgressUpdate([Ljava/lang/String;)V

    return-void
.end method

.method protected varargs onProgressUpdate([Ljava/lang/String;)V
    .locals 3
    .param p1, "args"    # [Ljava/lang/String;

    .prologue
    .line 64
    iget v1, p0, Lnet/ponury/wifikill/m2v_loader;->count:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lnet/ponury/wifikill/m2v_loader;->count:I

    mul-int/lit8 v1, v1, 0x64

    iget v2, p0, Lnet/ponury/wifikill/m2v_loader;->elems:I

    div-int v0, v1, v2

    .line 65
    .local v0, "p":I
    iget-object v1, p0, Lnet/ponury/wifikill/m2v_loader;->tv:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 66
    return-void
.end method

.method public show()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 26
    new-instance v0, Lnet/ponury/wifikill/m2v_loader$load_dialog;

    invoke-direct {v0, p0}, Lnet/ponury/wifikill/m2v_loader$load_dialog;-><init>(Lnet/ponury/wifikill/m2v_loader;)V

    iput-object v0, p0, Lnet/ponury/wifikill/m2v_loader;->ld:Lnet/ponury/wifikill/m2v_loader$load_dialog;

    .line 28
    iget-object v0, p0, Lnet/ponury/wifikill/m2v_loader;->ld:Lnet/ponury/wifikill/m2v_loader$load_dialog;

    const v1, 0x7f060002

    invoke-virtual {v0, v1}, Lnet/ponury/wifikill/m2v_loader$load_dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/ponury/wifikill/m2v_loader;->tv:Landroid/widget/TextView;

    .line 29
    iget-object v0, p0, Lnet/ponury/wifikill/m2v_loader;->ld:Lnet/ponury/wifikill/m2v_loader$load_dialog;

    invoke-virtual {v0}, Lnet/ponury/wifikill/m2v_loader$load_dialog;->show()V

    .line 30
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object v2, v0, v1

    const/4 v1, 0x1

    aput-object v2, v0, v1

    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/m2v_loader;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 31
    return-void
.end method
