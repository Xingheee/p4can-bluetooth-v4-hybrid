.class final Llocal/p4can/bluetooth/P4Link$Candidate;
.super Ljava/lang/Object;
.source "P4Link.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/p4can/bluetooth/P4Link;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Candidate"
.end annotation


# instance fields
.field final device:Landroid/bluetooth/BluetoothDevice;

.field final rssi:I


# direct methods
.method constructor <init>(Landroid/bluetooth/BluetoothDevice;I)V
    .locals 0

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link$Candidate;->device:Landroid/bluetooth/BluetoothDevice;

    iput p2, p0, Llocal/p4can/bluetooth/P4Link$Candidate;->rssi:I

    return-void
.end method
