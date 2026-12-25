.class public final synthetic Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Llocal/p4can/bluetooth/P4Link;


# direct methods
.method public synthetic constructor <init>(Llocal/p4can/bluetooth/P4Link;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda19;->f$0:Llocal/p4can/bluetooth/P4Link;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda19;->f$0:Llocal/p4can/bluetooth/P4Link;

    invoke-virtual {v0}, Llocal/p4can/bluetooth/P4Link;->lambda$handleConnectionState$8$local-p4can-bluetooth-P4Link()V

    return-void
.end method
