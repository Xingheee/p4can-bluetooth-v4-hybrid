.class Llocal/p4can/bluetooth/P4Link$2;
.super Landroid/bluetooth/le/ScanCallback;
.source "P4Link.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/p4can/bluetooth/P4Link;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Llocal/p4can/bluetooth/P4Link;


# direct methods
.method constructor <init>(Llocal/p4can/bluetooth/P4Link;)V
    .locals 0

    .line 445
    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link$2;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-direct {p0}, Landroid/bluetooth/le/ScanCallback;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onBatchScanResults$1$local-p4can-bluetooth-P4Link$2(Ljava/util/List;)V
    .locals 2

    .line 450
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/le/ScanResult;

    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link$2;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {v1, v0}, Llocal/p4can/bluetooth/P4Link;->access$800(Llocal/p4can/bluetooth/P4Link;Landroid/bluetooth/le/ScanResult;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method synthetic lambda$onScanFailed$2$local-p4can-bluetooth-P4Link$2(I)V
    .locals 5

    .line 454
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$2;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {v0}, Llocal/p4can/bluetooth/P4Link;->access$400(Llocal/p4can/bluetooth/P4Link;)I

    move-result v0

    const-string v1, "\uff09"

    const-string v2, "\u626b\u63cf\u5931\u8d25\uff08\u9519\u8bef "

    const/4 v3, 0x1

    if-ne v0, v3, :cond_0

    .line 455
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$2;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {v0}, Llocal/p4can/bluetooth/P4Link;->access$500(Llocal/p4can/bluetooth/P4Link;)Llocal/p4can/bluetooth/P4Link$Reply;

    move-result-object v0

    .line 456
    iget-object v3, p0, Llocal/p4can/bluetooth/P4Link$2;->this$0:Llocal/p4can/bluetooth/P4Link;

    const/4 v4, 0x0

    invoke-static {v3, v4}, Llocal/p4can/bluetooth/P4Link;->access$502(Llocal/p4can/bluetooth/P4Link;Llocal/p4can/bluetooth/P4Link$Reply;)Llocal/p4can/bluetooth/P4Link$Reply;

    .line 457
    iget-object v3, p0, Llocal/p4can/bluetooth/P4Link$2;->this$0:Llocal/p4can/bluetooth/P4Link;

    const/4 v4, 0x0

    invoke-static {v3, v4}, Llocal/p4can/bluetooth/P4Link;->access$402(Llocal/p4can/bluetooth/P4Link;I)I

    .line 458
    iget-object v3, p0, Llocal/p4can/bluetooth/P4Link$2;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {v3}, Llocal/p4can/bluetooth/P4Link;->access$600(Llocal/p4can/bluetooth/P4Link;)V

    if-eqz v0, :cond_1

    .line 459
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->access$700(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {v0, p1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    goto :goto_0

    .line 460
    :cond_0
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$2;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {v0}, Llocal/p4can/bluetooth/P4Link;->access$400(Llocal/p4can/bluetooth/P4Link;)I

    move-result v0

    const/4 v4, 0x2

    if-ne v0, v4, :cond_1

    .line 461
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$2;->this$0:Llocal/p4can/bluetooth/P4Link;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v3}, Llocal/p4can/bluetooth/P4Link;->access$200(Llocal/p4can/bluetooth/P4Link;Ljava/lang/String;Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$onScanResult$0$local-p4can-bluetooth-P4Link$2(Landroid/bluetooth/le/ScanResult;)V
    .locals 1

    .line 447
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$2;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {v0, p1}, Llocal/p4can/bluetooth/P4Link;->access$800(Llocal/p4can/bluetooth/P4Link;Landroid/bluetooth/le/ScanResult;)V

    return-void
.end method

.method public onBatchScanResults(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/bluetooth/le/ScanResult;",
            ">;)V"
        }
    .end annotation

    .line 450
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$2;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {v0}, Llocal/p4can/bluetooth/P4Link;->access$300(Llocal/p4can/bluetooth/P4Link;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Llocal/p4can/bluetooth/P4Link$2$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Llocal/p4can/bluetooth/P4Link$2$$ExternalSyntheticLambda2;-><init>(Llocal/p4can/bluetooth/P4Link$2;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onScanFailed(I)V
    .locals 2

    .line 453
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link$2;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {v0}, Llocal/p4can/bluetooth/P4Link;->access$300(Llocal/p4can/bluetooth/P4Link;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Llocal/p4can/bluetooth/P4Link$2$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Llocal/p4can/bluetooth/P4Link$2$$ExternalSyntheticLambda1;-><init>(Llocal/p4can/bluetooth/P4Link$2;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onScanResult(ILandroid/bluetooth/le/ScanResult;)V
    .locals 1

    .line 447
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link$2;->this$0:Llocal/p4can/bluetooth/P4Link;

    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->access$300(Llocal/p4can/bluetooth/P4Link;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Llocal/p4can/bluetooth/P4Link$2$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2}, Llocal/p4can/bluetooth/P4Link$2$$ExternalSyntheticLambda0;-><init>(Llocal/p4can/bluetooth/P4Link$2;Landroid/bluetooth/le/ScanResult;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
