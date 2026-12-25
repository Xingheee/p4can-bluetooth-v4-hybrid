.class public final synthetic Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Llocal/p4can/bluetooth/MainActivity;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Llocal/p4can/bluetooth/MainActivity$JsonCb;


# direct methods
.method public synthetic constructor <init>(Llocal/p4can/bluetooth/MainActivity;Lorg/json/JSONObject;Llocal/p4can/bluetooth/MainActivity$JsonCb;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda9;->f$0:Llocal/p4can/bluetooth/MainActivity;

    iput-object p2, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda9;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda9;->f$2:Llocal/p4can/bluetooth/MainActivity$JsonCb;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda9;->f$0:Llocal/p4can/bluetooth/MainActivity;

    iget-object v1, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda9;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda9;->f$2:Llocal/p4can/bluetooth/MainActivity$JsonCb;

    invoke-virtual {v0, v1, v2}, Llocal/p4can/bluetooth/MainActivity;->lambda$checkLatestFirmware$8$local-p4can-bluetooth-MainActivity(Lorg/json/JSONObject;Llocal/p4can/bluetooth/MainActivity$JsonCb;)V

    return-void
.end method
