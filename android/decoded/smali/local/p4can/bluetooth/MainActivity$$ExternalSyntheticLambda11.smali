.class public final synthetic Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Llocal/p4can/bluetooth/MainActivity;

.field public final synthetic f$1:Ljava/net/URL;


# direct methods
.method public synthetic constructor <init>(Llocal/p4can/bluetooth/MainActivity;Ljava/net/URL;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda11;->f$0:Llocal/p4can/bluetooth/MainActivity;

    iput-object p2, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda11;->f$1:Ljava/net/URL;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda11;->f$0:Llocal/p4can/bluetooth/MainActivity;

    iget-object v1, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda11;->f$1:Ljava/net/URL;

    invoke-virtual {v0, v1}, Llocal/p4can/bluetooth/MainActivity;->lambda$startFirmwareDownload$12$local-p4can-bluetooth-MainActivity(Ljava/net/URL;)V

    return-void
.end method
