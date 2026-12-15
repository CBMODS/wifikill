.class public Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;
.super Landroid/app/Dialog;
.source "Set_HW_Name.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/ponury/wifikill/Set_HW_Name;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "set_name_dialog"
.end annotation


# instance fields
.field final synthetic this$0:Lnet/ponury/wifikill/Set_HW_Name;


# direct methods
.method public constructor <init>(Lnet/ponury/wifikill/Set_HW_Name;)V
    .locals 1

    .prologue
    .line 116
    iput-object p1, p0, Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;->this$0:Lnet/ponury/wifikill/Set_HW_Name;

    .line 113
    invoke-static {p1}, Lnet/ponury/wifikill/Set_HW_Name;->access$0(Lnet/ponury/wifikill/Set_HW_Name;)Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 114
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;->requestWindowFeature(I)Z

    .line 115
    const v0, 0x7f030003

    invoke-virtual {p0, v0}, Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;->setContentView(I)V

    return-void
.end method
