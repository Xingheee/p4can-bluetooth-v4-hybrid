.class public final synthetic Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Llocal/p4can/bluetooth/P4Link;

.field public final synthetic f$1:J

.field public final synthetic f$2:Llocal/p4can/bluetooth/P4Link$CmdFrame;


# direct methods
.method public synthetic constructor <init>(Llocal/p4can/bluetooth/P4Link;JLlocal/p4can/bluetooth/P4Link$CmdFrame;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda24;->f$0:Llocal/p4can/bluetooth/P4Link;

    iput-wide p2, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda24;->f$1:J

    iput-object p4, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda24;->f$2:Llocal/p4can/bluetooth/P4Link$CmdFrame;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda24;->f$0:Llocal/p4can/bluetooth/P4Link;

    iget-wide v1, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda24;->f$1:J

    iget-object v3, p0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda24;->f$2:Llocal/p4can/bluetooth/P4Link$CmdFrame;

    invoke-virtual {v0, v1, v2, v3}, Llocal/p4can/bluetooth/P4Link;->lambda$handleCmdWrite$11$local-p4can-bluetooth-P4Link(JLlocal/p4can/bluetooth/P4Link$CmdFrame;)V

    return-void
.end method
