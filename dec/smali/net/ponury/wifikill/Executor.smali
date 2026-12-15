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

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lnet/ponury/wifikill/Executor;->proc:Ljava/lang/Process;

    iput-object v0, p0, Lnet/ponury/wifikill/Executor;->stdo:Ljava/io/BufferedReader;

    iput-object v0, p0, Lnet/ponury/wifikill/Executor;->stdi:Ljava/io/DataOutputStream;

    const/4 v0, -0x1

    iput v0, p0, Lnet/ponury/wifikill/Executor;->pid:I

    # resolved lazily: try "su", then the usual absolute paths
    invoke-direct {p0}, Lnet/ponury/wifikill/Executor;->find_su()Z

    return-void
.end method

.method private find_su()Z
    .locals 8

    const-string v0, "su"

    # 1. plain "su" on PATH
    invoke-direct {p0, v0}, Lnet/ponury/wifikill/Executor;->which(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_path

    iput-object v1, p0, Lnet/ponury/wifikill/Executor;->su_path:Ljava/lang/String;

    const/4 v0, 0x1

    return v0

    :cond_path
    # 2. well-known locations across root implementations
    const/4 v2, 0x6

    new-array v3, v2, [Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "/system/bin/su"

    aput-object v5, v3, v4

    const/4 v4, 0x1

    const-string v5, "/system/xbin/su"

    aput-object v5, v3, v4

    const/4 v4, 0x2

    const-string v5, "/sbin/su"

    aput-object v5, v3, v4

    const/4 v4, 0x3

    const-string v5, "/su/bin/su"

    aput-object v5, v3, v4

    const/4 v4, 0x4

    const-string v5, "/debug_ramdisk/su"

    aput-object v5, v3, v4

    const/4 v4, 0x5

    # KernelSU / Apatch live here
    const-string v5, "/data/adb/ksu/bin/su"

    aput-object v5, v3, v4

    const/4 v2, 0x0

    :goto_loop
    array-length v4, v3

    if-lt v2, v4, :cond_try

    const/4 v0, 0x0

    return v0

    :cond_try
    aget-object v5, v3, v2

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_next

    iput-object v5, p0, Lnet/ponury/wifikill/Executor;->su_path:Ljava/lang/String;

    const/4 v0, 0x1

    return v0

    :cond_next
    add-int/lit8 v2, v2, 0x1

    goto :goto_loop
.end method

.method private which(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p1, "name"    # Ljava/lang/String;

    # look the binary up in $PATH without spawning a shell
    const-string v0, "PATH"

    invoke-static {v0}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_split

    const/4 v1, 0x0

    return-object v1

    :cond_split
    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    array-length v3, v1

    if-lt v2, v3, :cond_next_dir

    const/4 v3, 0x0

    return-object v3

    :cond_next_dir
    aget-object v3, v1, v2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_check

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_check
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->canExecute()Z

    move-result v4

    if-eqz v4, :cond_skip

    return-object v3

    :cond_skip
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method private static getPID(Ljava/lang/Process;)I
    .locals 4
    .param p0, "process"    # Ljava/lang/Process;

    # Android 9+ exposes Process.pid(); older releases only had the
    # hidden "id" field, whose reflective access is blocked anyway.
    :try_start
    invoke-virtual {p0}, Ljava/lang/Process;->pid()J

    move-result-wide v0

    long-to-int v2, v0
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch_any

    return v2

    :catch_any
    const/4 v2, -0x1

    return v2
.end method

.method private start()Z
    .locals 6

    iget-object v0, p0, Lnet/ponury/wifikill/Executor;->su_path:Ljava/lang/String;

    if-nez v0, :cond_go

    invoke-direct {p0}, Lnet/ponury/wifikill/Executor;->find_su()Z

    move-result v0

    if-nez v0, :cond_go

    const/4 v0, 0x0

    return v0

    :cond_go
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    iget-object v1, p0, Lnet/ponury/wifikill/Executor;->su_path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v0

    iput-object v0, p0, Lnet/ponury/wifikill/Executor;->proc:Ljava/lang/Process;

    new-instance v1, Ljava/io/DataOutputStream;

    invoke-virtual {v0}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object v1, p0, Lnet/ponury/wifikill/Executor;->stdi:Ljava/io/DataOutputStream;

    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    iput-object v1, p0, Lnet/ponury/wifikill/Executor;->stdo:Ljava/io/BufferedReader;

    invoke-static {v0}, Lnet/ponury/wifikill/Executor;->getPID(Ljava/lang/Process;)I

    move-result v0

    iput v0, p0, Lnet/ponury/wifikill/Executor;->pid:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public check_su()Z
    .locals 4

    const-string v0, "id"

    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/Executor;->exec_cmd(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1

    const-string v2, "Executor.check_su id exit="

    if-eqz v0, :cond_ok

    const/4 v1, 0x0

    return v1

    :cond_ok
    const/4 v1, 0x1

    return v1
.end method

.method public destroy()Z
    .locals 2

    iget-object v0, p0, Lnet/ponury/wifikill/Executor;->proc:Ljava/lang/Process;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lnet/ponury/wifikill/Executor;->proc:Ljava/lang/Process;

    const/4 v0, 0x1

    return v0
.end method

.method public exec(Ljava/lang/String;)Z
    .locals 4
    .param p1, "s"    # Ljava/lang/String;

    iget-object v0, p0, Lnet/ponury/wifikill/Executor;->proc:Ljava/lang/Process;

    if-nez v0, :cond_have

    invoke-direct {p0}, Lnet/ponury/wifikill/Executor;->start()Z

    move-result v0

    if-nez v0, :cond_have

    const/4 v0, 0x0

    return v0

    :cond_have
    :try_start_0
    iget-object v0, p0, Lnet/ponury/wifikill/Executor;->stdi:Ljava/io/DataOutputStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    iget-object v0, p0, Lnet/ponury/wifikill/Executor;->stdi:Ljava/io/DataOutputStream;

    invoke-virtual {v0}, Ljava/io/DataOutputStream;->flush()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    return v0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method public exec_cmd(Ljava/lang/String;)I
    .locals 6
    .param p1, "s"    # Ljava/lang/String;

    # One-shot command: run it, capture its stdout into stdo (some callers
    # such as check_binary() read the version line afterwards), then return
    # the exit status. The old implementation was a shared su session, which
    # broke as soon as a caller did waitFor() on it.
    const/4 v0, 0x0
    :try_start_0
    invoke-direct {p0}, Lnet/ponury/wifikill/Executor;->su_path()Ljava/lang/String;
    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    const-string v3, "Executor.su_path="

    if-nez v0, :cond_go

    const/16 v0, -0x539
    return v0

    :cond_go
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;
    move-result-object v1

    const/4 v2, 0x3
    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0
    aput-object v0, v2, v3

    const/4 v3, 0x1
    const-string v4, "-c"
    aput-object v4, v2, v3

    const/4 v3, 0x2
    aput-object p1, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;
    move-result-object v1

    # swap in a reader over this process' stdout so readLine() works
    new-instance v2, Ljava/io/BufferedReader;
    new-instance v3, Ljava/io/InputStreamReader;
    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;
    move-result-object v4
    invoke-direct {v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V
    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    iput-object v2, p0, Lnet/ponury/wifikill/Executor;->stdo:Ljava/io/BufferedReader;

    invoke-virtual {v1}, Ljava/lang/Process;->waitFor()I
    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v2

    :catch_0
    move-exception v1

    const/4 v2, 0x0
    iput-object v2, p0, Lnet/ponury/wifikill/Executor;->stdo:Ljava/io/BufferedReader;

    const/16 v1, -0x539
    return v1
.end method

.method private su_path()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lnet/ponury/wifikill/Executor;->su_path:Ljava/lang/String;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lnet/ponury/wifikill/Executor;->find_su()Z

    iget-object v0, p0, Lnet/ponury/wifikill/Executor;->su_path:Ljava/lang/String;

    :cond_0
    return-object v0
.end method

.method public readLine()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lnet/ponury/wifikill/Executor;->stdo:Ljava/io/BufferedReader;

    if-nez v0, :cond_go

    const/4 v0, 0x0
    return-object v0

    :cond_go
    :try_start_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0
    return-object v0

    :catch_0
    const/4 v0, 0x0
    return-object v0
.end method

.method public writeLine(Ljava/lang/String;)Z
    .locals 3
    .param p1, "s"    # Ljava/lang/String;

    :try_start_0
    iget-object v0, p0, Lnet/ponury/wifikill/Executor;->stdi:Ljava/io/DataOutputStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    iget-object v0, p0, Lnet/ponury/wifikill/Executor;->stdi:Ljava/io/DataOutputStream;

    invoke-virtual {v0}, Ljava/io/DataOutputStream;->flush()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    return v0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method
