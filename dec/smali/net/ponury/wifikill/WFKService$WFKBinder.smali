.class public Lnet/ponury/wifikill/WFKService$WFKBinder;
.super Landroid/os/Binder;
.source "WFKService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/ponury/wifikill/WFKService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "WFKBinder"
.end annotation


# instance fields
.field final synthetic this$0:Lnet/ponury/wifikill/WFKService;


# direct methods
.method public constructor <init>(Lnet/ponury/wifikill/WFKService;)V
    .locals 0

    .prologue
    .line 160
    iput-object p1, p0, Lnet/ponury/wifikill/WFKService$WFKBinder;->this$0:Lnet/ponury/wifikill/WFKService;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


# virtual methods
.method getWFKService(Landroid/os/ResultReceiver;)Lnet/ponury/wifikill/WFKService;
    .locals 1
    .param p1, "receiver"    # Landroid/os/ResultReceiver;

    .prologue
    .line 162
    invoke-static {p1}, Lnet/ponury/wifikill/WFKService;->access$1(Landroid/os/ResultReceiver;)V

    .line 163
    iget-object v0, p0, Lnet/ponury/wifikill/WFKService$WFKBinder;->this$0:Lnet/ponury/wifikill/WFKService;

    return-object v0
.end method
