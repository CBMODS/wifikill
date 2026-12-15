.class public Lnet/ponury/wifikill/Set_HW_Name;
.super Ljava/lang/Object;
.source "Set_HW_Name.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/widget/AdapterView$OnItemLongClickListener;"
    }
.end annotation


# instance fields
.field private C:Landroid/content/Context;

.field private adapter:Lnet/ponury/wifikill/WFKAdapter;

.field private b_cancel:Landroid/widget/Button;

.field private b_save:Landroid/widget/Button;

.field private et_name:Landroid/widget/EditText;

.field private snd:Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;

.field private tv_hw:Landroid/widget/TextView;

.field private tv_ip:Landroid/widget/TextView;

.field private tv_vendor:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lnet/ponury/wifikill/WFKAdapter;)V
    .locals 1
    .param p1, "C"    # Landroid/content/Context;
    .param p2, "adapter"    # Lnet/ponury/wifikill/WFKAdapter;

    .prologue
    const/4 v0, 0x0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object v0, p0, Lnet/ponury/wifikill/Set_HW_Name;->tv_ip:Landroid/widget/TextView;

    .line 23
    iput-object v0, p0, Lnet/ponury/wifikill/Set_HW_Name;->tv_hw:Landroid/widget/TextView;

    .line 24
    iput-object v0, p0, Lnet/ponury/wifikill/Set_HW_Name;->tv_vendor:Landroid/widget/TextView;

    .line 25
    iput-object v0, p0, Lnet/ponury/wifikill/Set_HW_Name;->et_name:Landroid/widget/EditText;

    .line 26
    iput-object v0, p0, Lnet/ponury/wifikill/Set_HW_Name;->b_save:Landroid/widget/Button;

    .line 27
    iput-object v0, p0, Lnet/ponury/wifikill/Set_HW_Name;->b_cancel:Landroid/widget/Button;

    .line 28
    iput-object v0, p0, Lnet/ponury/wifikill/Set_HW_Name;->snd:Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;

    .line 31
    iput-object p1, p0, Lnet/ponury/wifikill/Set_HW_Name;->C:Landroid/content/Context;

    .line 32
    iput-object p2, p0, Lnet/ponury/wifikill/Set_HW_Name;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    .line 33
    return-void
.end method

.method static synthetic access$0(Lnet/ponury/wifikill/Set_HW_Name;)Landroid/content/Context;
    .locals 1

    .prologue
    .line 20
    iget-object v0, p0, Lnet/ponury/wifikill/Set_HW_Name;->C:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$1(Lnet/ponury/wifikill/Set_HW_Name;)Landroid/widget/EditText;
    .locals 1

    .prologue
    .line 25
    iget-object v0, p0, Lnet/ponury/wifikill/Set_HW_Name;->et_name:Landroid/widget/EditText;

    return-object v0
.end method

.method static synthetic access$2(Lnet/ponury/wifikill/Set_HW_Name;)Lnet/ponury/wifikill/WFKAdapter;
    .locals 1

    .prologue
    .line 21
    iget-object v0, p0, Lnet/ponury/wifikill/Set_HW_Name;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    return-object v0
.end method

.method static synthetic access$3(Lnet/ponury/wifikill/Set_HW_Name;)Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;
    .locals 1

    .prologue
    .line 28
    iget-object v0, p0, Lnet/ponury/wifikill/Set_HW_Name;->snd:Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;

    return-object v0
.end method


# virtual methods
.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 3
    .param p2, "arg1"    # Landroid/view/View;
    .param p3, "pos"    # I
    .param p4, "arg3"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)Z"
        }
    .end annotation

    .prologue
    .line 37
    .local p1, "arg0":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    new-instance v1, Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;

    invoke-direct {v1, p0}, Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;-><init>(Lnet/ponury/wifikill/Set_HW_Name;)V

    iput-object v1, p0, Lnet/ponury/wifikill/Set_HW_Name;->snd:Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;

    .line 39
    iget-object v1, p0, Lnet/ponury/wifikill/Set_HW_Name;->snd:Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;

    const v2, 0x7f060024

    invoke-virtual {v1, v2}, Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lnet/ponury/wifikill/Set_HW_Name;->b_save:Landroid/widget/Button;

    .line 40
    iget-object v1, p0, Lnet/ponury/wifikill/Set_HW_Name;->snd:Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;

    const v2, 0x7f06001e

    invoke-virtual {v1, v2}, Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lnet/ponury/wifikill/Set_HW_Name;->b_cancel:Landroid/widget/Button;

    .line 41
    iget-object v1, p0, Lnet/ponury/wifikill/Set_HW_Name;->snd:Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;

    const v2, 0x7f060020

    invoke-virtual {v1, v2}, Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lnet/ponury/wifikill/Set_HW_Name;->tv_ip:Landroid/widget/TextView;

    .line 42
    iget-object v1, p0, Lnet/ponury/wifikill/Set_HW_Name;->snd:Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;

    const v2, 0x7f060021

    invoke-virtual {v1, v2}, Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lnet/ponury/wifikill/Set_HW_Name;->tv_hw:Landroid/widget/TextView;

    .line 43
    iget-object v1, p0, Lnet/ponury/wifikill/Set_HW_Name;->snd:Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;

    const v2, 0x7f060022

    invoke-virtual {v1, v2}, Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lnet/ponury/wifikill/Set_HW_Name;->tv_vendor:Landroid/widget/TextView;

    .line 44
    iget-object v1, p0, Lnet/ponury/wifikill/Set_HW_Name;->snd:Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;

    const v2, 0x7f060023

    invoke-virtual {v1, v2}, Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lnet/ponury/wifikill/Set_HW_Name;->et_name:Landroid/widget/EditText;

    .line 46
    iget-object v1, p0, Lnet/ponury/wifikill/Set_HW_Name;->tv_ip:Landroid/widget/TextView;

    iget-object v2, p0, Lnet/ponury/wifikill/Set_HW_Name;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    invoke-virtual {v2, p3}, Lnet/ponury/wifikill/WFKAdapter;->getIP(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 47
    iget-object v1, p0, Lnet/ponury/wifikill/Set_HW_Name;->tv_hw:Landroid/widget/TextView;

    iget-object v2, p0, Lnet/ponury/wifikill/Set_HW_Name;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    invoke-virtual {v2, p3}, Lnet/ponury/wifikill/WFKAdapter;->getHW(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 48
    iget-object v1, p0, Lnet/ponury/wifikill/Set_HW_Name;->tv_vendor:Landroid/widget/TextView;

    iget-object v2, p0, Lnet/ponury/wifikill/Set_HW_Name;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    invoke-virtual {v2, p3}, Lnet/ponury/wifikill/WFKAdapter;->getVendor(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 49
    iget-object v1, p0, Lnet/ponury/wifikill/Set_HW_Name;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    invoke-virtual {v1, p3}, Lnet/ponury/wifikill/WFKAdapter;->getName(I)Ljava/lang/String;

    move-result-object v0

    .line 50
    .local v0, "name":Ljava/lang/String;
    iget-object v1, p0, Lnet/ponury/wifikill/Set_HW_Name;->et_name:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 52
    iget-object v1, p0, Lnet/ponury/wifikill/Set_HW_Name;->b_save:Landroid/widget/Button;

    new-instance v2, Lnet/ponury/wifikill/Set_HW_Name$1;

    invoke-direct {v2, p0, p3}, Lnet/ponury/wifikill/Set_HW_Name$1;-><init>(Lnet/ponury/wifikill/Set_HW_Name;I)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    iget-object v1, p0, Lnet/ponury/wifikill/Set_HW_Name;->b_cancel:Landroid/widget/Button;

    new-instance v2, Lnet/ponury/wifikill/Set_HW_Name$2;

    invoke-direct {v2, p0}, Lnet/ponury/wifikill/Set_HW_Name$2;-><init>(Lnet/ponury/wifikill/Set_HW_Name;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 107
    iget-object v1, p0, Lnet/ponury/wifikill/Set_HW_Name;->snd:Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;

    invoke-virtual {v1}, Lnet/ponury/wifikill/Set_HW_Name$set_name_dialog;->show()V

    .line 108
    const/4 v1, 0x0

    return v1
.end method
