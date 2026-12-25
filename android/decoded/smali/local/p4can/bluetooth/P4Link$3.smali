.class Llocal/p4can/bluetooth/P4Link$3;
.super Landroid/bluetooth/BluetoothGattCallback;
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

    .line 592
    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link$3;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-direct {p0}, Landroid/bluetooth/BluetoothGattCallback;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onCharacteristicChanged$5$local-p4can-bluetooth-P4Link$3(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;[B)V
    .locals 1

    .line 621
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$3;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {v0}, Llocal/p4can/bluetooth/P4Link;->access$900(Llocal/p4can/bluetooth/P4Link;)Landroid/bluetooth/BluetoothGatt;

    move-result-object v0

    if-ne p1, v0, :cond_2

    if-eqz p2, :cond_2

    invoke-static {}, Llocal/p4can/bluetooth/P4Link;->access$1000()Ljava/util/UUID;

    move-result-object p1

    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_1

    .line 622
    :cond_0
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link$3;->this$0:Llocal/p4can/bluetooth/P4Link;

    if-eqz p3, :cond_1

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    new-array p3, p2, [B

    :goto_0
    invoke-static {p1, p3}, Llocal/p4can/bluetooth/P4Link;->access$1100(Llocal/p4can/bluetooth/P4Link;[B)V

    :cond_2
    :goto_1
    return-void
.end method

.method synthetic lambda$onCharacteristicChanged$6$local-p4can-bluetooth-P4Link$3(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;[B)V
    .locals 1

    .line 631
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$3;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {v0}, Llocal/p4can/bluetooth/P4Link;->access$900(Llocal/p4can/bluetooth/P4Link;)Landroid/bluetooth/BluetoothGatt;

    move-result-object v0

    if-ne p1, v0, :cond_1

    if-eqz p2, :cond_1

    invoke-static {}, Llocal/p4can/bluetooth/P4Link;->access$1000()Ljava/util/UUID;

    move-result-object p1

    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 632
    :cond_0
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link$3;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {p1, p3}, Llocal/p4can/bluetooth/P4Link;->access$1100(Llocal/p4can/bluetooth/P4Link;[B)V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$onCharacteristicWrite$3$local-p4can-bluetooth-P4Link$3(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V
    .locals 1

    .line 606
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$3;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {v0, p1, p2, p3}, Llocal/p4can/bluetooth/P4Link;->access$1500(Llocal/p4can/bluetooth/P4Link;Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V

    return-void
.end method

.method synthetic lambda$onConnectionStateChange$0$local-p4can-bluetooth-P4Link$3(Landroid/bluetooth/BluetoothGatt;II)V
    .locals 1

    .line 594
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$3;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {v0, p1, p2, p3}, Llocal/p4can/bluetooth/P4Link;->access$1800(Llocal/p4can/bluetooth/P4Link;Landroid/bluetooth/BluetoothGatt;II)V

    return-void
.end method

.method synthetic lambda$onDescriptorWrite$2$local-p4can-bluetooth-P4Link$3(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattDescriptor;I)V
    .locals 1

    .line 602
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$3;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {v0, p1, p2, p3}, Llocal/p4can/bluetooth/P4Link;->access$1600(Llocal/p4can/bluetooth/P4Link;Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattDescriptor;I)V

    return-void
.end method

.method synthetic lambda$onMtuChanged$4$local-p4can-bluetooth-P4Link$3(Landroid/bluetooth/BluetoothGatt;I)V
    .locals 1

    .line 611
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$3;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {v0}, Llocal/p4can/bluetooth/P4Link;->access$900(Llocal/p4can/bluetooth/P4Link;)Landroid/bluetooth/BluetoothGatt;

    move-result-object v0

    if-eq p1, v0, :cond_0

    return-void

    :cond_0
    const/16 p1, 0x17

    if-lt p2, p1, :cond_1

    .line 612
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link$3;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {p1, p2}, Llocal/p4can/bluetooth/P4Link;->access$1202(Llocal/p4can/bluetooth/P4Link;I)I

    .line 613
    :cond_1
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link$3;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->access$1200(Llocal/p4can/bluetooth/P4Link;)I

    move-result p2

    add-int/lit8 p2, p2, -0x3

    const/16 v0, 0x14

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    const/16 v0, 0xbf

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {p1, p2}, Llocal/p4can/bluetooth/P4Link;->access$1302(Llocal/p4can/bluetooth/P4Link;I)I

    .line 614
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link$3;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->access$1400(Llocal/p4can/bluetooth/P4Link;)V

    return-void
.end method

.method synthetic lambda$onServicesDiscovered$1$local-p4can-bluetooth-P4Link$3(Landroid/bluetooth/BluetoothGatt;I)V
    .locals 1

    .line 598
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$3;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {v0, p1, p2}, Llocal/p4can/bluetooth/P4Link;->access$1700(Llocal/p4can/bluetooth/P4Link;Landroid/bluetooth/BluetoothGatt;I)V

    return-void
.end method

.method public onCharacteristicChanged(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;)V
    .locals 3

    .line 628
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    return-void

    :cond_0
    if-eqz p2, :cond_1

    .line 629
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getValue()[B

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getValue()[B

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    new-array v0, v0, [B

    .line 630
    :goto_0
    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link$3;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {v1}, Llocal/p4can/bluetooth/P4Link;->access$300(Llocal/p4can/bluetooth/P4Link;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, p1, p2, v0}, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda4;-><init>(Llocal/p4can/bluetooth/P4Link$3;Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;[B)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onCharacteristicChanged(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;[B)V
    .locals 2

    .line 620
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$3;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {v0}, Llocal/p4can/bluetooth/P4Link;->access$300(Llocal/p4can/bluetooth/P4Link;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2, p3}, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda2;-><init>(Llocal/p4can/bluetooth/P4Link$3;Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;[B)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onCharacteristicWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V
    .locals 2

    .line 606
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$3;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {v0}, Llocal/p4can/bluetooth/P4Link;->access$300(Llocal/p4can/bluetooth/P4Link;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1, p2, p3}, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda3;-><init>(Llocal/p4can/bluetooth/P4Link$3;Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onConnectionStateChange(Landroid/bluetooth/BluetoothGatt;II)V
    .locals 2

    .line 594
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$3;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {v0}, Llocal/p4can/bluetooth/P4Link;->access$300(Llocal/p4can/bluetooth/P4Link;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1, p2, p3}, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda6;-><init>(Llocal/p4can/bluetooth/P4Link$3;Landroid/bluetooth/BluetoothGatt;II)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onDescriptorWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattDescriptor;I)V
    .locals 2

    .line 602
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$3;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {v0}, Llocal/p4can/bluetooth/P4Link;->access$300(Llocal/p4can/bluetooth/P4Link;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2, p3}, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda1;-><init>(Llocal/p4can/bluetooth/P4Link$3;Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattDescriptor;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onMtuChanged(Landroid/bluetooth/BluetoothGatt;II)V
    .locals 1

    .line 610
    iget-object p3, p0, Llocal/p4can/bluetooth/P4Link$3;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {p3}, Llocal/p4can/bluetooth/P4Link;->access$300(Llocal/p4can/bluetooth/P4Link;)Landroid/os/Handler;

    move-result-object p3

    new-instance v0, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1, p2}, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda0;-><init>(Llocal/p4can/bluetooth/P4Link$3;Landroid/bluetooth/BluetoothGatt;I)V

    invoke-virtual {p3, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onServicesDiscovered(Landroid/bluetooth/BluetoothGatt;I)V
    .locals 2

    .line 598
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$3;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {v0}, Llocal/p4can/bluetooth/P4Link;->access$300(Llocal/p4can/bluetooth/P4Link;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1, p2}, Llocal/p4can/bluetooth/P4Link$3$$ExternalSyntheticLambda5;-><init>(Llocal/p4can/bluetooth/P4Link$3;Landroid/bluetooth/BluetoothGatt;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
