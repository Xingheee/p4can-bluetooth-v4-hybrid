.class public final synthetic Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Llocal/p4can/bluetooth/P4Link$FrameDone;


# instance fields
.field public final synthetic f$0:Llocal/p4can/bluetooth/P4Link;

.field public final synthetic f$1:Llocal/p4can/bluetooth/P4Link$Request;


# direct methods
.method public synthetic constructor <init>(Llocal/p4can/bluetooth/P4Link;Llocal/p4can/bluetooth/P4Link$Request;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda7;->f$0:Llocal/p4can/bluetooth/P4Link;

    iput-object p2, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda7;->f$1:Llocal/p4can/bluetooth/P4Link$Request;

    return-void
.end method


# virtual methods
.method public final onResult(I)V
    .locals 2

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda7;->f$0:Llocal/p4can/bluetooth/P4Link;

    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda7;->f$1:Llocal/p4can/bluetooth/P4Link$Request;

    invoke-virtual {v0, v1, p1}, Llocal/p4can/bluetooth/P4Link;->lambda$start$12$local-p4can-bluetooth-P4Link(Llocal/p4can/bluetooth/P4Link$Request;I)V

    return-void
.end method
