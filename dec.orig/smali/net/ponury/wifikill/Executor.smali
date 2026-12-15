.class public Lnet/ponury/wifikill/Executor;
.super Ljava/lang/Object;
.source "Executor.java"


# instance fields
.field public pid:I

.field private proc:Ljava/lang/Process;

.field private stdi:Ljava/io/DataOutputStream;

.field private stdo:Ljava/io/BufferedReader;

.field private su_path:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object v0, p0, Lnet/ponury/wifikill/Executor;->proc:Ljava/lang/Process;

    .line 14
    iput-object v0, p0, Lnet/ponury/wifikill/Executor;->stdo:Ljava/io/BufferedReader;

    .line 15
    iput-object v0, p0, Lnet/ponury/wifikill/Executor;->stdi:Ljava/io/DataOutputStream;

    .line 16
    const-string v0, "su"

    iput-object v0, p0, Lnet/ponury/wifikill/Executor;->su_path:Ljava/lang/String;

    .line 17
    const/4 v0, -0x1

    iput v0, p0, Lnet/ponury/wifikill/Executor;->pid:I

    .line 12
    return-void
.end method

.method private find_su()Z
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 20
    new-instance v0, Ljava/io/File;

    const-string v1, "/system/xbin/su"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 21
    const-string v0, "/system/xbin/su"

    iput-object v0, p0, Lnet/ponury/wifikill/Executor;->su_path:Ljava/lang/String;

    move v0, v2

    .line 28
    :goto_0
    return v0

    .line 24
    :cond_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/system/bin/su"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 25
    const-string v0, "/system/bin/su"

    iput-object v0, p0, Lnet/ponury/wifikill/Executor;->su_path:Ljava/lang/String;

    move v0, v2

    .line 26
    goto :goto_0

    .line 28
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static getPID(Ljava/lang/Process;)I
    .locals 3
    .param p0, "process"    # Ljava/lang/Process;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 39
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 40
    .local v0, "cl":Ljava/lang/Class;, "Ljava/lang/Class<+Ljava/lang/Process;>;"
    const-string v2, "id"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 41
    .local v1, "field":Ljava/lang/reflect/Field;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 43
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v2

    return v2
.end method

.method private start()Z
    .locals 4

    .prologue
    .line 60
    iget-object v1, p0, Lnet/ponury/wifikill/Executor;->su_path:Ljava/lang/String;

    if-nez v1, :cond_0

    invoke-direct {p0}, Lnet/ponury/wifikill/Executor;->find_su()Z

    move-result v1

    if-nez v1, :cond_0

    .line 61
    const/4 v1, 0x0

    .line 76
    :goto_0
    return v1

    .line 64
    :cond_0
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    iget-object v2, p0, Lnet/ponury/wifikill/Executor;->su_path:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v1

    iput-object v1, p0, Lnet/ponury/wifikill/Executor;->proc:Ljava/lang/Process;

    .line 66
    new-instance v1, Ljava/io/DataOutputStream;

    iget-object v2, p0, Lnet/ponury/wifikill/Executor;->proc:Ljava/lang/Process;

    invoke-virtual {v2}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object v1, p0, Lnet/ponury/wifikill/Executor;->stdi:Ljava/io/DataOutputStream;

    .line 67
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    iget-object v3, p0, Lnet/ponury/wifikill/Executor;->proc:Ljava/lang/Process;

    invoke-virtual {v3}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    iput-object v1, p0, Lnet/ponury/wifikill/Executor;->stdo:Ljava/io/BufferedReader;

    .line 69
    iget-object v1, p0, Lnet/ponury/wifikill/Executor;->proc:Ljava/lang/Process;

    invoke-static {v1}, Lnet/ponury/wifikill/Executor;->getPID(Ljava/lang/Process;)I

    move-result v1

    iput v1, p0, Lnet/ponury/wifikill/Executor;->pid:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 76
    :goto_1
    const/4 v1, 0x1

    goto :goto_0

    .line 70
    :catch_0
    move-exception v1

    move-object v0, v1

    .line 71
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1

    .line 72
    .end local v0    # "e":Ljava/io/IOException;
    :catch_1
    move-exception v1

    move-object v0, v1

    .line 73
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1
.end method


# virtual methods
.method public check_su()Z
    .locals 3

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 47
    const-string v0, "id"

    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/Executor;->exec_cmd(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    move v0, v2

    .line 56
    :goto_0
    return v0

    .line 50
    :cond_0
    invoke-direct {p0}, Lnet/ponury/wifikill/Executor;->find_su()Z

    move-result v0

    if-nez v0, :cond_1

    move v0, v1

    .line 51
    goto :goto_0

    .line 53
    :cond_1
    const-string v0, "id"

    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/Executor;->exec_cmd(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_2

    move v0, v2

    .line 54
    goto :goto_0

    :cond_2
    move v0, v1

    .line 56
    goto :goto_0
.end method

.method public destroy()Z
    .locals 1

    .prologue
    .line 32
    iget-object v0, p0, Lnet/ponury/wifikill/Executor;->proc:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 34
    const/4 v0, 0x0

    iput-object v0, p0, Lnet/ponury/wifikill/Executor;->proc:Ljava/lang/Process;

    .line 35
    const/4 v0, 0x1

    return v0
.end method

.method public exec(Ljava/lang/String;)Z
    .locals 5
    .param p1, "s"    # Ljava/lang/String;

    .prologue
    const/4 v4, 0x0

    .line 80
    iget-object v1, p0, Lnet/ponury/wifikill/Executor;->proc:Ljava/lang/Process;

    if-nez v1, :cond_0

    invoke-direct {p0}, Lnet/ponury/wifikill/Executor;->start()Z

    move-result v1

    if-nez v1, :cond_0

    move v1, v4

    .line 91
    :goto_0
    return v1

    .line 83
    :cond_0
    const-string v1, "WiFiKill"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, p0, Lnet/ponury/wifikill/Executor;->pid:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": executing: [ "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    :try_start_0
    iget-object v1, p0, Lnet/ponury/wifikill/Executor;->stdi:Ljava/io/DataOutputStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 86
    iget-object v1, p0, Lnet/ponury/wifikill/Executor;->stdi:Ljava/io/DataOutputStream;

    invoke-virtual {v1}, Ljava/io/DataOutputStream;->flush()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 91
    const/4 v1, 0x1

    goto :goto_0

    .line 87
    :catch_0
    move-exception v1

    move-object v0, v1

    .local v0, "e":Ljava/lang/Exception;
    move v1, v4

    .line 88
    goto :goto_0
.end method

.method public exec_cmd(Ljava/lang/String;)I
    .locals 4
    .param p1, "s"    # Ljava/lang/String;

    .prologue
    .line 95
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "; exit $?"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lnet/ponury/wifikill/Executor;->exec(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 96
    const/16 v2, -0x539

    .line 105
    :goto_0
    return v2

    .line 99
    :cond_0
    :try_start_0
    iget-object v2, p0, Lnet/ponury/wifikill/Executor;->proc:Ljava/lang/Process;

    invoke-virtual {v2}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v1

    .line 104
    .local v1, "ret":I
    :goto_1
    invoke-virtual {p0}, Lnet/ponury/wifikill/Executor;->destroy()Z

    move v2, v1

    .line 105
    goto :goto_0

    .line 100
    .end local v1    # "ret":I
    :catch_0
    move-exception v2

    move-object v0, v2

    .line 101
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 102
    const/16 v1, -0x539

    .restart local v1    # "ret":I
    goto :goto_1
.end method

.method public readLine()Ljava/lang/String;
    .locals 2

    .prologue
    .line 110
    :try_start_0
    iget-object v1, p0, Lnet/ponury/wifikill/Executor;->stdo:Ljava/io/BufferedReader;

    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 112
    :goto_0
    return-object v1

    .line 111
    :catch_0
    move-exception v1

    move-object v0, v1

    .line 112
    .local v0, "e":Ljava/io/IOException;
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public writeLine(Ljava/lang/String;)Z
    .locals 4
    .param p1, "s"    # Ljava/lang/String;

    .prologue
    .line 118
    :try_start_0
    iget-object v1, p0, Lnet/ponury/wifikill/Executor;->stdi:Ljava/io/DataOutputStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 119
    const/4 v1, 0x1

    .line 121
    :goto_0
    return v1

    .line 120
    :catch_0
    move-exception v1

    move-object v0, v1

    .line 121
    .local v0, "e":Ljava/io/IOException;
    const/4 v1, 0x0

    goto :goto_0
.end method
