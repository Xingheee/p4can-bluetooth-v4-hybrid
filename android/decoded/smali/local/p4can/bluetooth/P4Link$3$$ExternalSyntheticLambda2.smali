.class public final synthetic Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Llocal/p4can/bluetooth/P4Link$3;

.field public final synthetic f$1:Landroid/bluetooth/BluetoothGatt;

.field public final synthetic f$2:Landroid/bluetooth/BluetoothGattCharacteristic;

.field public final synthetic f$3:[B


# direct methods
.method public synthetic constructor <init>(Llocal/p4can/bluetooth/P4Link$3;Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;[B)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda2;->f$0:Llocal/p4can/bluetooth/P4Link$3;

    iput-object p2, p0, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda2;->f$1:Landroid/bluetooth/BluetoothGatt;

    iput-object p3, p0, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda2;->f$2:Landroid/bluetooth/BluetoothGattCharacteristic;

    iput-object p4, p0, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda2;->f$3:[B

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda2;->f$0:Llocal/p4can/bluetooth/P4Link$3;

    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda2;->f$1:Landroid/bluetooth/BluetoothGatt;

    iget-object v2, p0, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda2;->f$2:Landroid/bluetooth/BluetoothGattCharacteristic;

    iget-object v3, p0, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda2;->f$3:[B

    invoke-virtual {v0, v1, v2, v3}, Llocal/p4can/bluetooth/P4Link$3;->lambda$onCharacteristicChanged$5$local-p4can-bluetooth-P4Link$3(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;[B)V

    return-void
.end method
