.class Lnet/ponury/wifikill/Set_HW_Name$1;
.super Ljava/lang/Object;
.source "Set_HW_Name.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/ponury/wifikill/Set_HW_Name;->onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/ponury/wifikill/Set_HW_Name;

.field private final synthetic val$pos:I


# direct methods
.method constructor <init>(Lnet/ponury/wifikill/Set_HW_Name;I)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lnet/ponury/wifikill/Set_HW_Name$1;->this$0:Lnet/ponury/wifikill/Set_HW_Name;

    iput p2, p0, Lnet/ponury/wifikill/Set_HW_Name$1;->val$pos:I

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 9
    .param p1, "v"    # Landroid/view/View;

    .prologue
    const/4 v8, 0x0

    .line 55
    iget-object v5, p0, Lnet/ponury/wifikill/Set_HW_Name$1;->this$0:Lnet/ponury/wifikill/Set_HW_Name;

    invoke-static {v5}, Lnet/ponury/wifikill/Set_HW_Name;->access$1(Lnet/ponury/wifikill/Set_HW_Name;)Landroid/widget/EditText;

    move-result-object v5

    invoke-virtual {v5}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v5

    invoke-interface {v5}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v4

    .line 56
    .local v4, "s":Ljava/lang/String;
    new-instance v2, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    sget-object v6, Lnet/ponury/wifikill/wifikill;->data_dir:Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, "/unames/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lnet/ponury/wifikill/Set_HW_Name$1;->this$0:Lnet/ponury/wifikill/Set_HW_Name;

    invoke-static {v6}, Lnet/ponury/wifikill/Set_HW_Name;->access$2(Lnet/ponury/wifikill/Set_HW_Name;)Lnet/ponury/wifikill/WFKAdapter;

    move-result-object v6

    iget v7, p0, Lnet/ponury/wifikill/Set_HW_Name$1;->val$pos:I

    invoke-virtual {v6, v7}, Lnet/ponury/wifikill/WFKAdapter;->getHW(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 57
    .local v2, "f":Ljava/io/File;
    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 58
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 59
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 61
    :cond_0
    iget-object v5, p0, Lnet/ponury/wifikill/Set_HW_Name$1;->this$0:Lnet/ponury/wifikill/Set_HW_Name;

    invoke-static {v5}, Lnet/ponury/wifikill/Set_HW_Name;->access$3(Lnet/ponury/wifikill/Set_HW_Name;)Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;

    move-result-object v5

    invoke-virtual {v5}, Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;->dismiss()V

    .line 97
    :goto_0
    return-void

    .line 65
    :cond_1
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_3

    .line 66
    new-instance v0, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    sget-object v6, Lnet/ponury/wifikill/wifikill;->data_dir:Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, "/unames"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 67
    .local v0, "d":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_2

    .line 68
    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    .line 71
    :cond_2
    :try_start_0
    invoke-virtual {v2}, Ljava/io/File;->createNewFile()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 82
    .end local v0    # "d":Ljava/io/File;
    :cond_3
    :try_start_1
    new-instance v3, Ljava/io/FileWriter;

    invoke-direct {v3, v2}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    .line 83
    .local v3, "fw":Ljava/io/FileWriter;
    invoke-virtual {v3, v4}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    .line 84
    invoke-virtual {v3}, Ljava/io/FileWriter;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 92
    iget-object v5, p0, Lnet/ponury/wifikill/Set_HW_Name$1;->this$0:Lnet/ponury/wifikill/Set_HW_Name;

    invoke-static {v5}, Lnet/ponury/wifikill/Set_HW_Name;->access$2(Lnet/ponury/wifikill/Set_HW_Name;)Lnet/ponury/wifikill/WFKAdapter;

    move-result-object v5

    monitor-enter v5

    .line 93
    :try_start_2
    iget-object v6, p0, Lnet/ponury/wifikill/Set_HW_Name$1;->this$0:Lnet/ponury/wifikill/Set_HW_Name;

    invoke-static {v6}, Lnet/ponury/wifikill/Set_HW_Name;->access$2(Lnet/ponury/wifikill/Set_HW_Name;)Lnet/ponury/wifikill/WFKAdapter;

    move-result-object v6

    iget v7, p0, Lnet/ponury/wifikill/Set_HW_Name$1;->val$pos:I

    invoke-virtual {v6, v7, v4}, Lnet/ponury/wifikill/WFKAdapter;->setName(ILjava/lang/String;)V

    .line 92
    monitor-exit v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 95
    iget-object v5, p0, Lnet/ponury/wifikill/Set_HW_Name$1;->this$0:Lnet/ponury/wifikill/Set_HW_Name;

    invoke-static {v5}, Lnet/ponury/wifikill/Set_HW_Name;->access$2(Lnet/ponury/wifikill/Set_HW_Name;)Lnet/ponury/wifikill/WFKAdapter;

    move-result-object v5

    invoke-virtual {v5}, Lnet/ponury/wifikill/WFKAdapter;->notifyDataSetChanged()V

    .line 96
    iget-object v5, p0, Lnet/ponury/wifikill/Set_HW_Name$1;->this$0:Lnet/ponury/wifikill/Set_HW_Name;

    invoke-static {v5}, Lnet/ponury/wifikill/Set_HW_Name;->access$3(Lnet/ponury/wifikill/Set_HW_Name;)Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;

    move-result-object v5

    invoke-virtual {v5}, Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;->dismiss()V

    goto :goto_0

    .line 72
    .end local v3    # "fw":Ljava/io/FileWriter;
    .restart local v0    # "d":Ljava/io/File;
    :catch_0
    move-exception v1

    .line 73
    .local v1, "e":Ljava/io/IOException;
    iget-object v5, p0, Lnet/ponury/wifikill/Set_HW_Name$1;->this$0:Lnet/ponury/wifikill/Set_HW_Name;

    invoke-static {v5}, Lnet/ponury/wifikill/Set_HW_Name;->access$0(Lnet/ponury/wifikill/Set_HW_Name;)Landroid/content/Context;

    move-result-object v5

    const-string v6, "Unable to create unames dir"

    invoke-static {v5, v6, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v5

    invoke-virtual {v5}, Landroid/widget/Toast;->show()V

    .line 74
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 75
    iget-object v5, p0, Lnet/ponury/wifikill/Set_HW_Name$1;->this$0:Lnet/ponury/wifikill/Set_HW_Name;

    invoke-static {v5}, Lnet/ponury/wifikill/Set_HW_Name;->access$3(Lnet/ponury/wifikill/Set_HW_Name;)Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;

    move-result-object v5

    invoke-virtual {v5}, Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;->dismiss()V

    goto :goto_0

    .line 85
    .end local v0    # "d":Ljava/io/File;
    .end local v1    # "e":Ljava/io/IOException;
    :catch_1
    move-exception v5

    move-object v1, v5

    .line 86
    .restart local v1    # "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 87
    iget-object v5, p0, Lnet/ponury/wifikill/Set_HW_Name$1;->this$0:Lnet/ponury/wifikill/Set_HW_Name;

    invoke-static {v5}, Lnet/ponury/wifikill/Set_HW_Name;->access$0(Lnet/ponury/wifikill/Set_HW_Name;)Landroid/content/Context;

    move-result-object v5

    const-string v6, "Unable to write to hw file"

    invoke-static {v5, v6, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v5

    invoke-virtual {v5}, Landroid/widget/Toast;->show()V

    .line 88
    iget-object v5, p0, Lnet/ponury/wifikill/Set_HW_Name$1;->this$0:Lnet/ponury/wifikill/Set_HW_Name;

    invoke-static {v5}, Lnet/ponury/wifikill/Set_HW_Name;->access$3(Lnet/ponury/wifikill/Set_HW_Name;)Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;

    move-result-object v5

    invoke-virtual {v5}, Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;->dismiss()V

    goto/16 :goto_0

    .line 92
    .end local v1    # "e":Ljava/io/IOException;
    .restart local v3    # "fw":Ljava/io/FileWriter;
    :catchall_0
    move-exception v6

    :try_start_3
    monitor-exit v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v6
.end method
