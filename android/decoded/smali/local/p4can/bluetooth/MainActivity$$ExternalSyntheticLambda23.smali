.class public final synthetic Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda23;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Llocal/p4can/bluetooth/MainActivity$JsonCb;


# instance fields
.field public final synthetic f$0:Llocal/p4can/bluetooth/MainActivity;

.field public final synthetic f$1:Llocal/p4can/bluetooth/MainActivity$BridgeReply;


# direct methods
.method public synthetic constructor <init>(Llocal/p4can/bluetooth/MainActivity;Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda23;->f$0:Llocal/p4can/bluetooth/MainActivity;

    iput-object p2, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda23;->f$1:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

    return-void
.end method


# virtual methods
.method public final on(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda23;->f$0:Llocal/p4can/bluetooth/MainActivity;

    iget-object v1, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda23;->f$1:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

    invoke-virtual {v0, v1, p1, p2}, Llocal/p4can/bluetooth/MainActivity;->lambda$downloadFirmware$10$local-p4can-bluetooth-MainActivity(Llocal/p4can/bluetooth/MainActivity$BridgeReply;Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method
