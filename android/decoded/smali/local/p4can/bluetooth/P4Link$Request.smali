.class final Llocal/p4can/bluetooth/P4Link$Request;
.super Ljava/lang/Object;
.source "P4Link.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/p4can/bluetooth/P4Link;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Request"
.end annotation


# instance fields
.field final apiId:I

.field code:Ljava/lang/Integer;

.field final csv:Z

.field final id:J

.field final kind:Llocal/p4can/bluetooth/P4Link$Kind;

.field final payload:Ljava/io/ByteArrayOutputStream;

.field remaining:I

.field final reply:Llocal/p4can/bluetooth/P4Link$Reply;


# direct methods
.method constructor <init>(JLlocal/p4can/bluetooth/P4Link$Kind;Llocal/p4can/bluetooth/P4Link$Reply;IZ)V
    .locals 1

    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 145
    iput v0, p0, Llocal/p4can/bluetooth/P4Link$Request;->remaining:I

    .line 146
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link$Request;->payload:Ljava/io/ByteArrayOutputStream;

    .line 149
    iput-wide p1, p0, Llocal/p4can/bluetooth/P4Link$Request;->id:J

    .line 150
    iput-object p3, p0, Llocal/p4can/bluetooth/P4Link$Request;->kind:Llocal/p4can/bluetooth/P4Link$Kind;

    .line 151
    iput-object p4, p0, Llocal/p4can/bluetooth/P4Link$Request;->reply:Llocal/p4can/bluetooth/P4Link$Reply;

    .line 152
    iput p5, p0, Llocal/p4can/bluetooth/P4Link$Request;->apiId:I

    .line 153
    iput-boolean p6, p0, Llocal/p4can/bluetooth/P4Link$Request;->csv:Z

    return-void
.end method
