.class public final synthetic Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Llocal/p4can/bluetooth/MainActivity;


# direct methods
.method public synthetic constructor <init>(Llocal/p4can/bluetooth/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda18;->f$0:Llocal/p4can/bluetooth/MainActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda18;->f$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-virtual {v0}, Llocal/p4can/bluetooth/MainActivity;->lambda$onRequestPermissionsResult$20$local-p4can-bluetooth-MainActivity()V

    return-void
.end method
