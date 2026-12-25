.class final Llocal/p4can/bluetooth/MainActivity$PendingUpdate;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/p4can/bluetooth/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PendingUpdate"
.end annotation


# instance fields
.field final envelope:[B

.field final update:Llocal/p4can/bluetooth/PageVerify$Update;


# direct methods
.method constructor <init>(Llocal/p4can/bluetooth/PageVerify$Update;[B)V
    .locals 0

    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 166
    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity$PendingUpdate;->update:Llocal/p4can/bluetooth/PageVerify$Update;

    .line 167
    iput-object p2, p0, Llocal/p4can/bluetooth/MainActivity$PendingUpdate;->envelope:[B

    return-void
.end method
