.class final Llocal/p4can/bluetooth/MainActivity$ReplyImpl;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Llocal/p4can/bluetooth/MainActivity$BridgeReply;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/p4can/bluetooth/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ReplyImpl"
.end annotation


# instance fields
.field private done:Z

.field private final id:I

.field final synthetic this$0:Llocal/p4can/bluetooth/MainActivity;


# direct methods
.method constructor <init>(Llocal/p4can/bluetooth/MainActivity;I)V
    .locals 0

    .line 149
    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity$ReplyImpl;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 148
    iput-boolean p1, p0, Llocal/p4can/bluetooth/MainActivity$ReplyImpl;->done:Z

    .line 149
    iput p2, p0, Llocal/p4can/bluetooth/MainActivity$ReplyImpl;->id:I

    return-void
.end method


# virtual methods
.method public reject(Ljava/lang/String;)V
    .locals 2

    .line 156
    iget-boolean v0, p0, Llocal/p4can/bluetooth/MainActivity$ReplyImpl;->done:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 157
    iput-boolean v0, p0, Llocal/p4can/bluetooth/MainActivity$ReplyImpl;->done:Z

    .line 158
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity$ReplyImpl;->this$0:Llocal/p4can/bluetooth/MainActivity;

    iget v1, p0, Llocal/p4can/bluetooth/MainActivity$ReplyImpl;->id:I

    invoke-static {v0, v1, p1}, Llocal/p4can/bluetooth/MainActivity;->access$100(Llocal/p4can/bluetooth/MainActivity;ILjava/lang/String;)V

    return-void
.end method

.method public resolve(Lorg/json/JSONObject;)V
    .locals 2

    .line 151
    iget-boolean v0, p0, Llocal/p4can/bluetooth/MainActivity$ReplyImpl;->done:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 152
    iput-boolean v0, p0, Llocal/p4can/bluetooth/MainActivity$ReplyImpl;->done:Z

    .line 153
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity$ReplyImpl;->this$0:Llocal/p4can/bluetooth/MainActivity;

    iget v1, p0, Llocal/p4can/bluetooth/MainActivity$ReplyImpl;->id:I

    invoke-static {v0, v1, p1}, Llocal/p4can/bluetooth/MainActivity;->access$000(Llocal/p4can/bluetooth/MainActivity;ILorg/json/JSONObject;)V

    return-void
.end method
