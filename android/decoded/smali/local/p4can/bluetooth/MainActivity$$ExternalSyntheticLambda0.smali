.class public final synthetic Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Llocal/p4can/bluetooth/MainActivity;

.field public final synthetic f$1:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:[B

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Llocal/p4can/bluetooth/MainActivity;Llocal/p4can/bluetooth/MainActivity$BridgeReply;Ljava/lang/String;[BLjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda0;->f$0:Llocal/p4can/bluetooth/MainActivity;

    iput-object p2, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda0;->f$1:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

    iput-object p3, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iput-object p4, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda0;->f$3:[B

    iput-object p5, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda0;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda0;->f$0:Llocal/p4can/bluetooth/MainActivity;

    iget-object v1, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda0;->f$1:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

    iget-object v2, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iget-object v3, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda0;->f$3:[B

    iget-object v4, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda0;->f$4:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, v4}, Llocal/p4can/bluetooth/MainActivity;->lambda$fetchInterfaceUpdate$6$local-p4can-bluetooth-MainActivity(Llocal/p4can/bluetooth/MainActivity$BridgeReply;Ljava/lang/String;[BLjava/lang/String;)V

    return-void
.end method
