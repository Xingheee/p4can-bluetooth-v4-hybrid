.class Llocal/p4can/bluetooth/MainActivity$1;
.super Landroid/webkit/WebChromeClient;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/p4can/bluetooth/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Llocal/p4can/bluetooth/MainActivity;


# direct methods
.method constructor <init>(Llocal/p4can/bluetooth/MainActivity;)V
    .locals 0

    .line 329
    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity$1;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method

.method static synthetic lambda$onJsAlert$3([ZLandroid/webkit/JsResult;Landroid/content/DialogInterface;I)V
    .locals 0

    const/4 p2, 0x0

    .line 354
    aget-boolean p3, p0, p2

    if-nez p3, :cond_0

    const/4 p3, 0x1

    aput-boolean p3, p0, p2

    invoke-virtual {p1}, Landroid/webkit/JsResult;->confirm()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$onJsConfirm$0([ZLandroid/webkit/JsResult;Landroid/content/DialogInterface;I)V
    .locals 0

    const/4 p2, 0x0

    .line 336
    aget-boolean p3, p0, p2

    if-nez p3, :cond_0

    const/4 p3, 0x1

    aput-boolean p3, p0, p2

    invoke-virtual {p1}, Landroid/webkit/JsResult;->confirm()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$onJsConfirm$1([ZLandroid/webkit/JsResult;Landroid/content/DialogInterface;I)V
    .locals 0

    const/4 p2, 0x0

    .line 337
    aget-boolean p3, p0, p2

    if-nez p3, :cond_0

    const/4 p3, 0x1

    aput-boolean p3, p0, p2

    invoke-virtual {p1}, Landroid/webkit/JsResult;->cancel()V

    :cond_0
    return-void
.end method


# virtual methods
.method synthetic lambda$onJsAlert$4$local-p4can-bluetooth-MainActivity$1([ZLandroid/webkit/JsResult;Landroid/content/DialogInterface;)V
    .locals 3

    .line 358
    iget-object p3, p0, Llocal/p4can/bluetooth/MainActivity$1;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-static {p3}, Llocal/p4can/bluetooth/MainActivity;->access$400(Llocal/p4can/bluetooth/MainActivity;)I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {p3, v0}, Llocal/p4can/bluetooth/MainActivity;->access$402(Llocal/p4can/bluetooth/MainActivity;I)I

    .line 359
    aget-boolean p3, p1, v2

    if-nez p3, :cond_0

    aput-boolean v1, p1, v2

    invoke-virtual {p2}, Landroid/webkit/JsResult;->cancel()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onJsConfirm$2$local-p4can-bluetooth-MainActivity$1([ZLandroid/webkit/JsResult;Landroid/content/DialogInterface;)V
    .locals 3

    .line 341
    iget-object p3, p0, Llocal/p4can/bluetooth/MainActivity$1;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-static {p3}, Llocal/p4can/bluetooth/MainActivity;->access$400(Llocal/p4can/bluetooth/MainActivity;)I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {p3, v0}, Llocal/p4can/bluetooth/MainActivity;->access$402(Llocal/p4can/bluetooth/MainActivity;I)I

    .line 342
    aget-boolean p3, p1, v2

    if-nez p3, :cond_0

    aput-boolean v1, p1, v2

    invoke-virtual {p2}, Landroid/webkit/JsResult;->cancel()V

    :cond_0
    return-void
.end method

.method public onJsAlert(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/JsResult;)Z
    .locals 3

    .line 349
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity$1;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-virtual {p1}, Llocal/p4can/bluetooth/MainActivity;->isFinishing()Z

    move-result p1

    const/4 p2, 0x1

    if-nez p1, :cond_1

    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity$1;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->access$300(Llocal/p4can/bluetooth/MainActivity;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    new-array p1, p2, [Z

    const/4 v0, 0x0

    aput-boolean v0, p1, v0

    .line 351
    iget-object v1, p0, Llocal/p4can/bluetooth/MainActivity$1;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-static {v1}, Llocal/p4can/bluetooth/MainActivity;->access$408(Llocal/p4can/bluetooth/MainActivity;)I

    .line 352
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Llocal/p4can/bluetooth/MainActivity$1;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 353
    invoke-virtual {v1, p3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    new-instance v1, Llocal/p4can/bluetooth/MainActivity$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1, p4}, Llocal/p4can/bluetooth/MainActivity$1$$ExternalSyntheticLambda0;-><init>([ZLandroid/webkit/JsResult;)V

    const-string v2, "\u597d"

    .line 354
    invoke-virtual {p3, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    .line 355
    invoke-virtual {p3, v0}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    .line 356
    invoke-virtual {p3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p3

    .line 357
    new-instance v0, Llocal/p4can/bluetooth/MainActivity$1$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1, p4}, Llocal/p4can/bluetooth/MainActivity$1$$ExternalSyntheticLambda1;-><init>(Llocal/p4can/bluetooth/MainActivity$1;[ZLandroid/webkit/JsResult;)V

    invoke-virtual {p3, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 361
    invoke-virtual {p3}, Landroid/app/AlertDialog;->show()V

    return p2

    .line 349
    :cond_1
    :goto_0
    invoke-virtual {p4}, Landroid/webkit/JsResult;->cancel()V

    return p2
.end method

.method public onJsConfirm(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/JsResult;)Z
    .locals 3

    .line 331
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity$1;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->access$200(Llocal/p4can/bluetooth/MainActivity;)Z

    move-result p1

    const/4 p2, 0x1

    if-nez p1, :cond_1

    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity$1;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-virtual {p1}, Llocal/p4can/bluetooth/MainActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity$1;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->access$300(Llocal/p4can/bluetooth/MainActivity;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    new-array p1, p2, [Z

    const/4 v0, 0x0

    aput-boolean v0, p1, v0

    .line 333
    iget-object v1, p0, Llocal/p4can/bluetooth/MainActivity$1;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-static {v1}, Llocal/p4can/bluetooth/MainActivity;->access$408(Llocal/p4can/bluetooth/MainActivity;)I

    .line 334
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Llocal/p4can/bluetooth/MainActivity$1;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 335
    invoke-virtual {v1, p3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    new-instance v1, Llocal/p4can/bluetooth/MainActivity$1$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1, p4}, Llocal/p4can/bluetooth/MainActivity$1$$ExternalSyntheticLambda2;-><init>([ZLandroid/webkit/JsResult;)V

    const-string v2, "\u786e\u8ba4"

    .line 336
    invoke-virtual {p3, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    new-instance v1, Llocal/p4can/bluetooth/MainActivity$1$$ExternalSyntheticLambda3;

    invoke-direct {v1, p1, p4}, Llocal/p4can/bluetooth/MainActivity$1$$ExternalSyntheticLambda3;-><init>([ZLandroid/webkit/JsResult;)V

    const-string v2, "\u53d6\u6d88"

    .line 337
    invoke-virtual {p3, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    .line 338
    invoke-virtual {p3, v0}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    .line 339
    invoke-virtual {p3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p3

    .line 340
    new-instance v0, Llocal/p4can/bluetooth/MainActivity$1$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1, p4}, Llocal/p4can/bluetooth/MainActivity$1$$ExternalSyntheticLambda4;-><init>(Llocal/p4can/bluetooth/MainActivity$1;[ZLandroid/webkit/JsResult;)V

    invoke-virtual {p3, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 344
    invoke-virtual {p3}, Landroid/app/AlertDialog;->show()V

    return p2

    .line 331
    :cond_1
    :goto_0
    invoke-virtual {p4}, Landroid/webkit/JsResult;->cancel()V

    return p2
.end method
