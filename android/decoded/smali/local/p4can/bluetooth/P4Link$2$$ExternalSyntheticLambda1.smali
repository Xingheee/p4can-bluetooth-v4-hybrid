.class public final synthetic Llocal/p4can/bluetooth/P4Link$2$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Llocal/p4can/bluetooth/P4Link$2;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Llocal/p4can/bluetooth/P4Link$2;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link$2$$ExternalSyntheticLambda1;->f$0:Llocal/p4can/bluetooth/P4Link$2;

    iput p2, p0, Llocal/p4can/bluetooth/P4Link$2$$ExternalSyntheticLambda1;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$2$$ExternalSyntheticLambda1;->f$0:Llocal/p4can/bluetooth/P4Link$2;

    iget v1, p0, Llocal/p4can/bluetooth/P4Link$2$$ExternalSyntheticLambda1;->f$1:I

    invoke-virtual {v0, v1}, Llocal/p4can/bluetooth/P4Link$2;->lambda$onScanFailed$2$local-p4can-bluetooth-P4Link$2(I)V

    return-void
.end method
