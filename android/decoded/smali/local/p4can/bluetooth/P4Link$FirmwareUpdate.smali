.class final Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;
.super Ljava/lang/Object;
.source "P4Link.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/p4can/bluetooth/P4Link;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FirmwareUpdate"
.end annotation


# instance fields
.field chunk:I

.field cursor:I

.field final data:[B

.field lastProgress:J

.field paused:Z

.field primeAttempts:I

.field primed:Z

.field waitingForStatus:Z

.field written:I


# direct methods
.method constructor <init>([B)V
    .locals 2

    .line 178
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 170
    iput v0, p0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->cursor:I

    .line 171
    iput v0, p0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->written:I

    .line 173
    iput v0, p0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->primeAttempts:I

    .line 174
    iput-boolean v0, p0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->waitingForStatus:Z

    .line 175
    iput-boolean v0, p0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->primed:Z

    .line 176
    iput-boolean v0, p0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->paused:Z

    .line 177
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->lastProgress:J

    .line 178
    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->data:[B

    return-void
.end method
