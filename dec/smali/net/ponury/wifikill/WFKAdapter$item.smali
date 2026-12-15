.class Lnet/ponury/wifikill/WFKAdapter$item;
.super Ljava/lang/Object;
.source "WFKAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/ponury/wifikill/WFKAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "item"
.end annotation


# instance fields
.field public hw:Ljava/lang/String;

.field public ip:Ljava/lang/String;

.field public killed:Z

.field public name:Ljava/lang/String;

.field public state:Z

.field final synthetic this$0:Lnet/ponury/wifikill/WFKAdapter;

.field public vendor:Ljava/lang/String;

.field public friendly:Ljava/lang/String;

.field public manufacturer:Ljava/lang/String;

.field public model:Ljava/lang/String;


# direct methods
.method private constructor <init>(Lnet/ponury/wifikill/WFKAdapter;)V
    .locals 0

    .prologue
    .line 261
    iput-object p1, p0, Lnet/ponury/wifikill/WFKAdapter$item;->this$0:Lnet/ponury/wifikill/WFKAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lnet/ponury/wifikill/WFKAdapter;Lnet/ponury/wifikill/WFKAdapter$item;)V
    .locals 0

    .prologue
    .line 261
    invoke-direct {p0, p1}, Lnet/ponury/wifikill/WFKAdapter$item;-><init>(Lnet/ponury/wifikill/WFKAdapter;)V

    return-void
.end method
