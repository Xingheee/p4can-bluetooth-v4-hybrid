.class public final synthetic Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Llocal/p4can/bluetooth/MainActivity$JsonCb;


# instance fields
.field public final synthetic f$0:Llocal/p4can/bluetooth/MainActivity$ReplyImpl;


# direct methods
.method public synthetic constructor <init>(Llocal/p4can/bluetooth/MainActivity$ReplyImpl;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda21;->f$0:Llocal/p4can/bluetooth/MainActivity$ReplyImpl;

    return-void
.end method


# virtual methods
.method public final on(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda21;->f$0:Llocal/p4can/bluetooth/MainActivity$ReplyImpl;

    invoke-static {v0, p1, p2}, Llocal/p4can/bluetooth/MainActivity;->lambda$handleBridge$0(Llocal/p4can/bluetooth/MainActivity$ReplyImpl;Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method
