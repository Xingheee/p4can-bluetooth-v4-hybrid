.class public final synthetic Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Llocal/p4can/bluetooth/P4Link$Reply;


# instance fields
.field public final synthetic f$0:Llocal/p4can/bluetooth/P4Link;

.field public final synthetic f$1:Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;

.field public final synthetic f$2:Llocal/p4can/bluetooth/P4Link$Reply;


# direct methods
.method public synthetic constructor <init>(Llocal/p4can/bluetooth/P4Link;Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;Llocal/p4can/bluetooth/P4Link$Reply;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda21;->f$0:Llocal/p4can/bluetooth/P4Link;

    iput-object p2, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda21;->f$1:Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;

    iput-object p3, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda21;->f$2:Llocal/p4can/bluetooth/P4Link$Reply;

    return-void
.end method


# virtual methods
.method public final reply(Lorg/json/JSONObject;)V
    .locals 3

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda21;->f$0:Llocal/p4can/bluetooth/P4Link;

    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda21;->f$1:Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;

    iget-object v2, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda21;->f$2:Llocal/p4can/bluetooth/P4Link$Reply;

    invoke-virtual {v0, v1, v2, p1}, Llocal/p4can/bluetooth/P4Link;->lambda$beginUpdate$17$local-p4can-bluetooth-P4Link(Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;Llocal/p4can/bluetooth/P4Link$Reply;Lorg/json/JSONObject;)V

    return-void
.end method
