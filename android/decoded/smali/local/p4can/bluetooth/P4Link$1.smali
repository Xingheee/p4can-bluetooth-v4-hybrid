.class Llocal/p4can/bluetooth/P4Link$1;
.super Landroid/content/BroadcastReceiver;
.source "P4Link.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/p4can/bluetooth/P4Link;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Llocal/p4can/bluetooth/P4Link;


# direct methods
.method constructor <init>(Llocal/p4can/bluetooth/P4Link;)V
    .locals 0

    .line 181
    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link$1;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    const-string p1, "android.bluetooth.adapter.action.STATE_CHANGED"

    .line 183
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string p1, "android.bluetooth.adapter.extra.STATE"

    const/high16 v0, -0x80000000

    .line 184
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const/16 p2, 0xc

    if-ne p1, p2, :cond_1

    .line 186
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link$1;->this$0:Llocal/p4can/bluetooth/P4Link;

    const-string p2, ""

    invoke-static {p1, p2}, Llocal/p4can/bluetooth/P4Link;->access$002(Llocal/p4can/bluetooth/P4Link;Ljava/lang/String;)Ljava/lang/String;

    .line 187
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link$1;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-virtual {p1}, Llocal/p4can/bluetooth/P4Link;->onHostResume()V

    goto :goto_0

    :cond_1
    const/16 p2, 0xd

    if-eq p1, p2, :cond_2

    const/16 p2, 0xa

    if-ne p1, p2, :cond_3

    .line 189
    :cond_2
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link$1;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->access$100(Llocal/p4can/bluetooth/P4Link;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Llocal/p4can/bluetooth/P4Link;->access$200(Llocal/p4can/bluetooth/P4Link;Ljava/lang/String;Z)V

    :cond_3
    :goto_0
    return-void
.end method
