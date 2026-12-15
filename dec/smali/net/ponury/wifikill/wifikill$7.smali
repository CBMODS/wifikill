.class Lnet/ponury/wifikill/wifikill$7;
.super Ljava/lang/Object;
.source "wifikill.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/ponury/wifikill/wifikill;->setup_gui()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/ponury/wifikill/wifikill;


# direct methods
.method constructor <init>(Lnet/ponury/wifikill/wifikill;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lnet/ponury/wifikill/wifikill$7;->this$0:Lnet/ponury/wifikill/wifikill;

    .line 546
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 549
    iget-object v0, p0, Lnet/ponury/wifikill/wifikill$7;->this$0:Lnet/ponury/wifikill/wifikill;

    invoke-static {v0}, Lnet/ponury/wifikill/wifikill;->access$19(Lnet/ponury/wifikill/wifikill;)V

    .line 550
    return-void
.end method
