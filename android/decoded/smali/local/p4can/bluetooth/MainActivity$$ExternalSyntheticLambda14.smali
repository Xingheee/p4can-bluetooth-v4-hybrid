.class public final synthetic Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Llocal/p4can/bluetooth/MainActivity;

.field public final synthetic f$1:[B

.field public final synthetic f$2:Llocal/p4can/bluetooth/MainActivity$BridgeReply;


# direct methods
.method public synthetic constructor <init>(Llocal/p4can/bluetooth/MainActivity;[BLlocal/p4can/bluetooth/MainActivity$BridgeReply;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda14;->f$0:Llocal/p4can/bluetooth/MainActivity;

    iput-object p2, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda14;->f$1:[B

    iput-object p3, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda14;->f$2:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda14;->f$0:Llocal/p4can/bluetooth/MainActivity;

    iget-object v1, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda14;->f$1:[B

    iget-object v2, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda14;->f$2:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

    invoke-virtual {v0, v1, v2}, Llocal/p4can/bluetooth/MainActivity;->lambda$finishFirmwareDownload$14$local-p4can-bluetooth-MainActivity([BLlocal/p4can/bluetooth/MainActivity$BridgeReply;)V

    return-void
.end method
