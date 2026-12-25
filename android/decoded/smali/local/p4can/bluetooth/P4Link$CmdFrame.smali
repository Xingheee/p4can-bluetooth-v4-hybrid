.class final Llocal/p4can/bluetooth/P4Link$CmdFrame;
.super Ljava/lang/Object;
.source "P4Link.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/p4can/bluetooth/P4Link;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CmdFrame"
.end annotation


# instance fields
.field final data:[B

.field final done:Llocal/p4can/bluetooth/P4Link$FrameDone;

.field final owner:J


# direct methods
.method constructor <init>([BJLlocal/p4can/bluetooth/P4Link$FrameDone;)V
    .locals 0

    .line 161
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 162
    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link$CmdFrame;->data:[B

    .line 163
    iput-wide p2, p0, Llocal/p4can/bluetooth/P4Link$CmdFrame;->owner:J

    .line 164
    iput-object p4, p0, Llocal/p4can/bluetooth/P4Link$CmdFrame;->done:Llocal/p4can/bluetooth/P4Link$FrameDone;

    return-void
.end method
