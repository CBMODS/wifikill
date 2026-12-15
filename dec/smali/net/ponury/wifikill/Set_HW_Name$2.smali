.class Lnet/ponury/wifikill/Set_HW_Name$2;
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


# direct methods
.method constructor <init>(Lnet/ponury/wifikill/Set_HW_Name;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lnet/ponury/wifikill/Set_HW_Name$2;->this$0:Lnet/ponury/wifikill/Set_HW_Name;

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "arg0"    # Landroid/view/View;

    .prologue
    .line 103
    iget-object v0, p0, Lnet/ponury/wifikill/Set_HW_Name$2;->this$0:Lnet/ponury/wifikill/Set_HW_Name;

    invoke-static {v0}, Lnet/ponury/wifikill/Set_HW_Name;->access$3(Lnet/ponury/wifikill/Set_HW_Name;)Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;

    move-result-object v0

    invoke-virtual {v0}, Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;->dismiss()V

    .line 104
    return-void
.end method
