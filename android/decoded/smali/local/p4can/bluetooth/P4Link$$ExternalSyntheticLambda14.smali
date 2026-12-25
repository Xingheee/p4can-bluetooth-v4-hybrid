.class public final synthetic Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Llocal/p4can/bluetooth/P4Link;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Llocal/p4can/bluetooth/P4Link$Reply;


# direct methods
.method public synthetic constructor <init>(Llocal/p4can/bluetooth/P4Link;Ljava/lang/String;Llocal/p4can/bluetooth/P4Link$Reply;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda14;->f$0:Llocal/p4can/bluetooth/P4Link;

    iput-object p2, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda14;->f$1:Ljava/lang/String;

    iput-object p3, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda14;->f$2:Llocal/p4can/bluetooth/P4Link$Reply;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda14;->f$0:Llocal/p4can/bluetooth/P4Link;

    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda14;->f$1:Ljava/lang/String;

    iget-object v2, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda14;->f$2:Llocal/p4can/bluetooth/P4Link$Reply;

    invoke-virtual {v0, v1, v2}, Llocal/p4can/bluetooth/P4Link;->lambda$route$3$local-p4can-bluetooth-P4Link(Ljava/lang/String;Llocal/p4can/bluetooth/P4Link$Reply;)V

    return-void
.end method
