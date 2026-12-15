.class public Lnet/ponury/wifikill/WFKSearch;
.super Ljava/lang/Object;
.source "WFKSearch.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/ponury/wifikill/WFKSearch$search_dialog;
    }
.end annotation


# instance fields
.field private C:Landroid/content/Context;

.field private adapter:Lnet/ponury/wifikill/WFKAdapter;

.field private b_cancel:Landroid/widget/Button;

.field private b_search:Landroid/widget/Button;

.field private dev_list:Landroid/widget/ListView;

.field private sd:Lnet/ponury/wifikill/WFKSearch$search_dialog;

.field private searchbox:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lnet/ponury/wifikill/WFKAdapter;Landroid/widget/ListView;)V
    .locals 1
    .param p1, "a_C"    # Landroid/content/Context;
    .param p2, "a"    # Lnet/ponury/wifikill/WFKAdapter;
    .param p3, "dev_list"    # Landroid/widget/ListView;

    .prologue
    const/4 v0, 0x0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object v0, p0, Lnet/ponury/wifikill/WFKSearch;->sd:Lnet/ponury/wifikill/WFKSearch$search_dialog;

    .line 16
    iput-object v0, p0, Lnet/ponury/wifikill/WFKSearch;->searchbox:Landroid/widget/TextView;

    .line 17
    iput-object v0, p0, Lnet/ponury/wifikill/WFKSearch;->b_search:Landroid/widget/Button;

    .line 18
    iput-object v0, p0, Lnet/ponury/wifikill/WFKSearch;->b_cancel:Landroid/widget/Button;

    .line 19
    iput-object v0, p0, Lnet/ponury/wifikill/WFKSearch;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    .line 20
    iput-object v0, p0, Lnet/ponury/wifikill/WFKSearch;->dev_list:Landroid/widget/ListView;

    .line 23
    iput-object p1, p0, Lnet/ponury/wifikill/WFKSearch;->C:Landroid/content/Context;

    .line 24
    iput-object p2, p0, Lnet/ponury/wifikill/WFKSearch;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    .line 25
    iput-object p3, p0, Lnet/ponury/wifikill/WFKSearch;->dev_list:Landroid/widget/ListView;

    .line 26
    return-void
.end method

.method static synthetic access$0(Lnet/ponury/wifikill/WFKSearch;)Landroid/content/Context;
    .locals 1

    .prologue
    .line 14
    iget-object v0, p0, Lnet/ponury/wifikill/WFKSearch;->C:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$1(Lnet/ponury/wifikill/WFKSearch;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 16
    iget-object v0, p0, Lnet/ponury/wifikill/WFKSearch;->searchbox:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$2(Lnet/ponury/wifikill/WFKSearch;)Lnet/ponury/wifikill/WFKSearch$search_dialog;
    .locals 1

    .prologue
    .line 15
    iget-object v0, p0, Lnet/ponury/wifikill/WFKSearch;->sd:Lnet/ponury/wifikill/WFKSearch$search_dialog;

    return-object v0
.end method

.method static synthetic access$3(Lnet/ponury/wifikill/WFKSearch;)Lnet/ponury/wifikill/WFKAdapter;
    .locals 1

    .prologue
    .line 19
    iget-object v0, p0, Lnet/ponury/wifikill/WFKSearch;->adapter:Lnet/ponury/wifikill/WFKAdapter;

    return-object v0
.end method

.method static synthetic access$4(Lnet/ponury/wifikill/WFKSearch;)Landroid/widget/ListView;
    .locals 1

    .prologue
    .line 20
    iget-object v0, p0, Lnet/ponury/wifikill/WFKSearch;->dev_list:Landroid/widget/ListView;

    return-object v0
.end method


# virtual methods
.method public show()V
    .locals 2

    .prologue
    .line 29
    new-instance v0, Lnet/ponury/wifikill/WFKSearch$search_dialog;

    invoke-direct {v0, p0}, Lnet/ponury/wifikill/WFKSearch$search_dialog;-><init>(Lnet/ponury/wifikill/WFKSearch;)V

    iput-object v0, p0, Lnet/ponury/wifikill/WFKSearch;->sd:Lnet/ponury/wifikill/WFKSearch$search_dialog;

    .line 31
    iget-object v0, p0, Lnet/ponury/wifikill/WFKSearch;->sd:Lnet/ponury/wifikill/WFKSearch$search_dialog;

    const v1, 0x7f06001a

    invoke-virtual {v0, v1}, Lnet/ponury/wifikill/WFKSearch$search_dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/ponury/wifikill/WFKSearch;->searchbox:Landroid/widget/TextView;

    .line 32
    iget-object v0, p0, Lnet/ponury/wifikill/WFKSearch;->sd:Lnet/ponury/wifikill/WFKSearch$search_dialog;

    const v1, 0x7f06001d

    invoke-virtual {v0, v1}, Lnet/ponury/wifikill/WFKSearch$search_dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lnet/ponury/wifikill/WFKSearch;->b_search:Landroid/widget/Button;

    .line 33
    iget-object v0, p0, Lnet/ponury/wifikill/WFKSearch;->sd:Lnet/ponury/wifikill/WFKSearch$search_dialog;

    const v1, 0x7f06001e

    invoke-virtual {v0, v1}, Lnet/ponury/wifikill/WFKSearch$search_dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lnet/ponury/wifikill/WFKSearch;->b_cancel:Landroid/widget/Button;

    .line 35
    iget-object v0, p0, Lnet/ponury/wifikill/WFKSearch;->b_search:Landroid/widget/Button;

    new-instance v1, Lnet/ponury/wifikill/WFKSearch$1;

    invoke-direct {v1, p0}, Lnet/ponury/wifikill/WFKSearch$1;-><init>(Lnet/ponury/wifikill/WFKSearch;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 53
    iget-object v0, p0, Lnet/ponury/wifikill/WFKSearch;->b_cancel:Landroid/widget/Button;

    new-instance v1, Lnet/ponury/wifikill/WFKSearch$2;

    invoke-direct {v1, p0}, Lnet/ponury/wifikill/WFKSearch$2;-><init>(Lnet/ponury/wifikill/WFKSearch;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 59
    iget-object v0, p0, Lnet/ponury/wifikill/WFKSearch;->sd:Lnet/ponury/wifikill/WFKSearch$search_dialog;

    invoke-virtual {v0}, Lnet/ponury/wifikill/WFKSearch$search_dialog;->show()V

    .line 60
    return-void
.end method
