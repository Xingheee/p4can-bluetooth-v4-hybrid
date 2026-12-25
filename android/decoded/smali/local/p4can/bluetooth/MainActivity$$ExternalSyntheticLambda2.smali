.class public final synthetic Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Llocal/p4can/bluetooth/P4Link$Reply;


# instance fields
.field public final synthetic f$0:Llocal/p4can/bluetooth/MainActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

.field public final synthetic f$3:[B


# direct methods
.method public synthetic constructor <init>(Llocal/p4can/bluetooth/MainActivity;Ljava/lang/String;Llocal/p4can/bluetooth/MainActivity$BridgeReply;[B)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda2;->f$0:Llocal/p4can/bluetooth/MainActivity;

    iput-object p2, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iput-object p3, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda2;->f$2:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

    iput-object p4, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda2;->f$3:[B

    return-void
.end method


# virtual methods
.method public final reply(Lorg/json/JSONObject;)V
    .locals 4

    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda2;->f$0:Llocal/p4can/bluetooth/MainActivity;

    iget-object v1, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iget-object v2, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda2;->f$2:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

    iget-object v3, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda2;->f$3:[B

    invoke-virtual {v0, v1, v2, v3, p1}, Llocal/p4can/bluetooth/MainActivity;->lambda$beginMatchedFirmwareUpdate$19$local-p4can-bluetooth-MainActivity(Ljava/lang/String;Llocal/p4can/bluetooth/MainActivity$BridgeReply;[BLorg/json/JSONObject;)V

    return-void
.end method
