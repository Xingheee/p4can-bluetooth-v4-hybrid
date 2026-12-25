.class public final synthetic Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Llocal/p4can/bluetooth/P4Link;

.field public final synthetic f$1:Landroid/bluetooth/BluetoothGatt;


# direct methods
.method public synthetic constructor <init>(Llocal/p4can/bluetooth/P4Link;Landroid/bluetooth/BluetoothGatt;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda18;->f$0:Llocal/p4can/bluetooth/P4Link;

    iput-object p2, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda18;->f$1:Landroid/bluetooth/BluetoothGatt;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda18;->f$0:Llocal/p4can/bluetooth/P4Link;

    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda18;->f$1:Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {v0, v1}, Llocal/p4can/bluetooth/P4Link;->lambda$handleConnectionState$7$local-p4can-bluetooth-P4Link(Landroid/bluetooth/BluetoothGatt;)V

    return-void
.end method
