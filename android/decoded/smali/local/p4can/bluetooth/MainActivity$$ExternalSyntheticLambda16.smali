.class public final synthetic Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Llocal/p4can/bluetooth/MainActivity;

.field public final synthetic f$1:Llocal/p4can/bluetooth/MainActivity$PendingUpdate;


# direct methods
.method public synthetic constructor <init>(Llocal/p4can/bluetooth/MainActivity;Llocal/p4can/bluetooth/MainActivity$PendingUpdate;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda16;->f$0:Llocal/p4can/bluetooth/MainActivity;

    iput-object p2, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda16;->f$1:Llocal/p4can/bluetooth/MainActivity$PendingUpdate;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda16;->f$0:Llocal/p4can/bluetooth/MainActivity;

    iget-object v1, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda16;->f$1:Llocal/p4can/bluetooth/MainActivity$PendingUpdate;

    invoke-virtual {v0, v1}, Llocal/p4can/bluetooth/MainActivity;->lambda$handleInterfaceUpdate$4$local-p4can-bluetooth-MainActivity(Llocal/p4can/bluetooth/MainActivity$PendingUpdate;)V

    return-void
.end method
