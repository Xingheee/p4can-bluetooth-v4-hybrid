.class public final synthetic Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Llocal/p4can/bluetooth/P4Link$3;

.field public final synthetic f$1:Landroid/bluetooth/BluetoothGatt;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Llocal/p4can/bluetooth/P4Link$3;Landroid/bluetooth/BluetoothGatt;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda5;->f$0:Llocal/p4can/bluetooth/P4Link$3;

    iput-object p2, p0, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda5;->f$1:Landroid/bluetooth/BluetoothGatt;

    iput p3, p0, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda5;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda5;->f$0:Llocal/p4can/bluetooth/P4Link$3;

    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda5;->f$1:Landroid/bluetooth/BluetoothGatt;

    iget v2, p0, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda5;->f$2:I

    invoke-virtual {v0, v1, v2}, Llocal/p4can/bluetooth/P4Link$3;->lambda$onServicesDiscovered$1$local-p4can-bluetooth-P4Link$3(Landroid/bluetooth/BluetoothGatt;I)V

    return-void
.end method
