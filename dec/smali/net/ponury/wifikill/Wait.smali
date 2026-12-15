.class public Lnet/ponury/wifikill/Wait;
.super Ljava/lang/Object;
.source "Wait.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/ponury/wifikill/Wait$wait_dialog;
    }
.end annotation


# instance fields
.field private C:Landroid/content/Context;

.field public wd:Lnet/ponury/wifikill/Wait$wait_dialog;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "a_C"    # Landroid/content/Context;

    .prologue
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    const/4 v0, 0x0

    iput-object v0, p0, Lnet/ponury/wifikill/Wait;->wd:Lnet/ponury/wifikill/Wait$wait_dialog;

    .line 12
    iput-object p1, p0, Lnet/ponury/wifikill/Wait;->C:Landroid/content/Context;

    .line 13
    return-void
.end method

.method static synthetic access$0(Lnet/ponury/wifikill/Wait;)Landroid/content/Context;
    .locals 1

    .prologue
    .line 8
    iget-object v0, p0, Lnet/ponury/wifikill/Wait;->C:Landroid/content/Context;

    return-object v0
.end method


# virtual methods
.method public show()V
    .locals 1

    .prologue
    .line 16
    new-instance v0, Lnet/ponury/wifikill/Wait$wait_dialog;

    invoke-direct {v0, p0}, Lnet/ponury/wifikill/Wait$wait_dialog;-><init>(Lnet/ponury/wifikill/Wait;)V

    iput-object v0, p0, Lnet/ponury/wifikill/Wait;->wd:Lnet/ponury/wifikill/Wait$wait_dialog;

    .line 17
    iget-object v0, p0, Lnet/ponury/wifikill/Wait;->wd:Lnet/ponury/wifikill/Wait$wait_dialog;

    invoke-virtual {v0}, Lnet/ponury/wifikill/Wait$wait_dialog;->show()V

    .line 18
    return-void
.end method
