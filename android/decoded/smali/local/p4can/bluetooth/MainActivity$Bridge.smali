.class final Llocal/p4can/bluetooth/MainActivity$Bridge;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/p4can/bluetooth/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Bridge"
.end annotation


# instance fields
.field final synthetic this$0:Llocal/p4can/bluetooth/MainActivity;


# direct methods
.method private constructor <init>(Llocal/p4can/bluetooth/MainActivity;)V
    .locals 0

    .line 491
    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity$Bridge;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Llocal/p4can/bluetooth/MainActivity;Llocal/p4can/bluetooth/MainActivity$1;)V
    .locals 0

    .line 491
    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/MainActivity$Bridge;-><init>(Llocal/p4can/bluetooth/MainActivity;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$postMessage$0$local-p4can-bluetooth-MainActivity$Bridge(ILjava/lang/String;)V
    .locals 1

    .line 495
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity$Bridge;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-static {v0, p1, p2}, Llocal/p4can/bluetooth/MainActivity;->access$1600(Llocal/p4can/bluetooth/MainActivity;ILjava/lang/String;)V

    return-void
.end method

.method public postMessage(DLjava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    double-to-int p1, p1

    .line 495
    iget-object p2, p0, Llocal/p4can/bluetooth/MainActivity$Bridge;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-static {p2}, Llocal/p4can/bluetooth/MainActivity;->access$1500(Llocal/p4can/bluetooth/MainActivity;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Llocal/p4can/bluetooth/MainActivity$Bridge$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1, p3}, Llocal/p4can/bluetooth/MainActivity$Bridge$$ExternalSyntheticLambda0;-><init>(Llocal/p4can/bluetooth/MainActivity$Bridge;ILjava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
