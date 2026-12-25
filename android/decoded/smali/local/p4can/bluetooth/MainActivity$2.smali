.class Llocal/p4can/bluetooth/MainActivity$2;
.super Landroid/webkit/WebViewClient;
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

    .line 366
    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity$2;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onRenderProcessGone$0$local-p4can-bluetooth-MainActivity$2()V
    .locals 2

    .line 405
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity$2;->this$0:Llocal/p4can/bluetooth/MainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Llocal/p4can/bluetooth/MainActivity;->access$1102(Llocal/p4can/bluetooth/MainActivity;Z)Z

    .line 406
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity$2;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-static {v0}, Llocal/p4can/bluetooth/MainActivity;->access$1200(Llocal/p4can/bluetooth/MainActivity;)V

    return-void
.end method

.method public onRenderProcessGone(Landroid/webkit/WebView;Landroid/webkit/RenderProcessGoneDetail;)Z
    .locals 7

    .line 395
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity$2;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->access$300(Llocal/p4can/bluetooth/MainActivity;)Z

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_0

    return p2

    .line 396
    :cond_0
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity$2;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->access$700(Llocal/p4can/bluetooth/MainActivity;)V

    .line 397
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity$2;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->access$800(Llocal/p4can/bluetooth/MainActivity;)Llocal/p4can/bluetooth/MainActivity$PendingUpdate;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 398
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity$2;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->access$900(Llocal/p4can/bluetooth/MainActivity;)V

    goto :goto_1

    .line 399
    :cond_1
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity$2;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->access$1000(Llocal/p4can/bluetooth/MainActivity;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "confirmed"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity$2;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->access$1000(Llocal/p4can/bluetooth/MainActivity;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "staged"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    .line 410
    :cond_2
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity$2;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->access$1200(Llocal/p4can/bluetooth/MainActivity;)V

    goto :goto_1

    .line 400
    :cond_3
    :goto_0
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity$2;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->access$1100(Llocal/p4can/bluetooth/MainActivity;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 401
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity$2;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-static {p1, p2}, Llocal/p4can/bluetooth/MainActivity;->access$1102(Llocal/p4can/bluetooth/MainActivity;Z)Z

    .line 402
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity$2;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->access$1200(Llocal/p4can/bluetooth/MainActivity;)V

    goto :goto_1

    .line 404
    :cond_4
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity$2;->this$0:Llocal/p4can/bluetooth/MainActivity;

    const-string v1, "\u754c\u9762\u52a0\u8f7d\u5931\u8d25"

    const-string v2, "\u5df2\u5b89\u88c5\u7684\u754c\u9762\u4ecd\u4fdd\u5b58\u5728\u672c\u673a\u3002"

    const-string v3, "\u91cd\u65b0\u52a0\u8f7d"

    new-instance v4, Llocal/p4can/bluetooth/MainActivity$2$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0}, Llocal/p4can/bluetooth/MainActivity$2$$ExternalSyntheticLambda0;-><init>(Llocal/p4can/bluetooth/MainActivity$2;)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, Llocal/p4can/bluetooth/MainActivity;->access$1300(Llocal/p4can/bluetooth/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;)V

    :goto_1
    return p2
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .locals 17

    .line 368
    invoke-interface/range {p2 .. p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_3

    const-string v1, "p4.local"

    .line 369
    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 370
    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v1, "/"

    .line 371
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "/index.html"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move-object/from16 v0, p0

    goto :goto_1

    :cond_1
    :goto_0
    move-object/from16 v0, p0

    .line 372
    iget-object v1, v0, Llocal/p4can/bluetooth/MainActivity$2;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-static {v1}, Llocal/p4can/bluetooth/MainActivity;->access$500(Llocal/p4can/bluetooth/MainActivity;)[B

    move-result-object v1

    if-eqz v1, :cond_2

    .line 374
    new-instance v9, Landroid/webkit/WebResourceResponse;

    const-string v3, "text/html"

    const-string v4, "utf-8"

    const/16 v5, 0xc8

    const-string v6, "OK"

    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    new-instance v8, Ljava/io/ByteArrayInputStream;

    invoke-direct {v8, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object v2, v9

    invoke-direct/range {v2 .. v8}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V

    return-object v9

    .line 378
    :cond_2
    :goto_1
    new-instance v1, Landroid/webkit/WebResourceResponse;

    const-string v11, "text/plain"

    const-string v12, "utf-8"

    const/16 v13, 0x194

    const-string v14, "Not Found"

    new-instance v15, Ljava/util/HashMap;

    invoke-direct {v15}, Ljava/util/HashMap;-><init>()V

    new-instance v2, Ljava/io/ByteArrayInputStream;

    const/4 v3, 0x0

    new-array v3, v3, [B

    invoke-direct {v2, v3}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object v10, v1

    move-object/from16 v16, v2

    invoke-direct/range {v10 .. v16}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V

    return-object v1

    :cond_3
    move-object/from16 v0, p0

    const/4 v1, 0x0

    return-object v1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 2

    .line 385
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    const/4 p2, 0x1

    if-nez p1, :cond_0

    return p2

    :cond_0
    const-string v0, "p4.local"

    .line 387
    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p1, 0x0

    return p1

    :cond_1
    const-string v0, "https://github.com/baicyber/P4can-No-Reboot"

    .line 388
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 389
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity$2;->this$0:Llocal/p4can/bluetooth/MainActivity;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Llocal/p4can/bluetooth/MainActivity;->access$600(Llocal/p4can/bluetooth/MainActivity;Ljava/lang/String;)Z

    :cond_2
    return p2
.end method
