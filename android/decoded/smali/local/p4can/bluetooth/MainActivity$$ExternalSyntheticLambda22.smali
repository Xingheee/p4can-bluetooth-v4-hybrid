.class public final synthetic Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Llocal/p4can/bluetooth/P4Link$Reply;


# instance fields
.field public final synthetic f$0:Llocal/p4can/bluetooth/MainActivity$ReplyImpl;


# direct methods
.method public synthetic constructor <init>(Llocal/p4can/bluetooth/MainActivity$ReplyImpl;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda22;->f$0:Llocal/p4can/bluetooth/MainActivity$ReplyImpl;

    return-void
.end method


# virtual methods
.method public final reply(Lorg/json/JSONObject;)V
    .locals 1

    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda22;->f$0:Llocal/p4can/bluetooth/MainActivity$ReplyImpl;

    invoke-virtual {v0, p1}, Llocal/p4can/bluetooth/MainActivity$ReplyImpl;->resolve(Lorg/json/JSONObject;)V

    return-void
.end method
