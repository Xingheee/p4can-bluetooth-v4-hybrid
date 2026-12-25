.class public Llocal/p4can/bluetooth/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Llocal/p4can/bluetooth/MainActivity$PendingUpdate;,
        Llocal/p4can/bluetooth/MainActivity$Bridge;,
        Llocal/p4can/bluetooth/MainActivity$ReplyImpl;,
        Llocal/p4can/bluetooth/MainActivity$BridgeReply;,
        Llocal/p4can/bluetooth/MainActivity$JsonCb;
    }
.end annotation


# static fields
.field private static final BRIDGE_SHIM:Ljava/lang/String; = "(function(){var seq=0,pending={};window.__p4Resolve=function(id,err,data){var p=pending[id];if(!p)return;delete pending[id];if(err){p.reject(new Error(err));}else{try{p.resolve(JSON.parse(data));}catch(e){p.reject(new Error(\'\u65e0\u6548\u7684\u54cd\u5e94\'));}}};window.webkit=window.webkit||{};window.webkit.messageHandlers=window.webkit.messageHandlers||{};window.webkit.messageHandlers.p4={postMessage:function(message){return new Promise(function(resolve,reject){var id=++seq;pending[id]={resolve:resolve,reject:reject};try{window.__p4Native.postMessage(id,JSON.stringify(message||{}));}catch(e){delete pending[id];reject(e);}});}};})();"

.field private static final BUTTON_ACTIONS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final CLUSTER_STYLES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final CQ_COMPAT_SHIM:Ljava/lang/String; = "(function(){var okCq=false,okInset=false;try{okCq=!!(window.CSS&&CSS.supports&&CSS.supports(\'width\',\'1cqw\'));}catch(e){}try{okInset=!!(window.CSS&&CSS.supports&&CSS.supports(\'inset\',\'0\'));}catch(e){}if(okCq&&okInset)return;function expandInset(t){return t.replace(/inset:([^;}]+)/g,function(m,vals){var a=vals.trim().split(\' \').filter(function(x){return !!x;});if(!a.length)return m;var tp=a[0],rt=a.length>1?a[1]:a[0],bt=a.length>2?a[2]:a[0],lf=a.length>3?a[3]:(a.length>1?a[1]:a[0]);return \'top:\'+tp+\';right:\'+rt+\';bottom:\'+bt+\';left:\'+lf+\';\';});}var done=new WeakSet();function fix(st){if(!st||done.has(st))return;var t=st.textContent||\'\';var needCq=!okCq&&(t.indexOf(\'cqw\')>=0||t.indexOf(\'cqh\')>=0||t.indexOf(\'@container\')>=0);var needInset=!okInset&&t.indexOf(\'inset:\')>=0;if(!needCq&&!needInset)return;done.add(st);if(needCq)t=t.replace(/cqw/g,\'vw\').replace(/cqh/g,\'vh\').replace(/@container/g,\'@media\');if(needInset)t=expandInset(t);st.textContent=t;}function fixAll(root){if(!root||!root.querySelectorAll)return;var ss=root.querySelectorAll(\'style\');for(var i=0;i<ss.length;i++)fix(ss[i]);}try{new MutationObserver(function(ms){for(var i=0;i<ms.length;i++){var n=ms[i].target;if(n&&n.nodeType===1&&n.tagName===\'STYLE\')fix(n);var add=ms[i].addedNodes;for(var j=0;j<add.length;j++){var a=add[j];if(a&&a.nodeType===1){if(a.tagName===\'STYLE\')fix(a);fixAll(a);}}}}).observe(document,{childList:true,subtree:true,characterData:true});}catch(e){}fixAll(document);function watchShadow(sr){if(!sr||sr.__p4CqWatch)return;sr.__p4CqWatch=1;fixAll(sr);try{new MutationObserver(function(){fixAll(sr);}).observe(sr,{childList:true,subtree:true,characterData:true});}catch(e){}}var orig=Element.prototype.attachShadow;Element.prototype.attachShadow=function(){var sr=orig.apply(this,arguments);watchShadow(sr);return sr;};try{var els=document.querySelectorAll(\'*\');for(var i=0;i<els.length;i++)if(els[i].shadowRoot)watchShadow(els[i].shadowRoot);}catch(e){}})();"

.field private static final FIRMWARE_CHECK_INTERVAL:J = 0x5dcL

.field private static final FIRMWARE_LATEST_URL:Ljava/lang/String; = "https://api.github.com/repos/baicyber/P4can-No-Reboot/releases/latest"

.field private static final KEY_APPEARANCE:Ljava/lang/String; = "appearanceMode"

.field private static final KEY_BUTTON_MAPPINGS:Ljava/lang/String; = "virtualButtonMappings"

.field private static final KEY_CLUSTER_LAYOUT:Ljava/lang/String; = "clusterLayout"

.field private static final KEY_CLUSTER_STYLE:Ljava/lang/String; = "clusterStyle"

.field private static final KEY_FIRMWARE_CACHE:Ljava/lang/String; = "latestFirmwareRelease"

.field private static final KEY_IGNORED_VERSION:Ljava/lang/String; = "ignoredInterfaceVersion"

.field private static final KEY_INTERFACE_COMPACT:Ljava/lang/String; = "interfaceCompactLink"

.field private static final KEY_INTERFACE_TITLE:Ljava/lang/String; = "interfaceLogTitle"

.field private static final KEY_INTERFACE_VERSION:Ljava/lang/String; = "interfaceVersion"

.field private static final OTA_TARGETS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final PAGE_HOST:Ljava/lang/String; = "p4.local"

.field private static final PAGE_URL:Ljava/lang/String; = "https://p4.local/index.html"

.field private static final PREFS:Ljava/lang/String; = "p4can"

.field private static final REQ_IMPORT_INTERFACE:I = 0x7d3

.field private static final REQ_PERMS:I = 0x3e9

.field private static final REQ_PICK_FIRMWARE:I = 0x7d2

.field private static final UI_UPDATE_URL:Ljava/lang/String; = "https://github.com/baicyber/P4can-No-Reboot/releases/latest/download/p4-ui-update.json"


# instance fields
.field private appearance:Ljava/lang/String;

.field private builtinHtml:[B

.field private final chromeClient:Landroid/webkit/WebChromeClient;

.field private clusterAwake:Z

.field private confirmedInterfaceFile:Ljava/io/File;

.field private currentPageTag:Ljava/lang/String;

.field private didRetryConfirmed:Z

.field private downloadName:Ljava/lang/String;

.field private volatile downloadReceived:J

.field private downloadReply:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

.field private volatile downloadTotal:J

.field private downloading:Z

.field private filePickerReply:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

.field private finishingDestroy:Z

.field private firmwareCheckPending:Z

.field private interfaceImportReply:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

.field private interfaceShell:I

.field private interfaceTimeout:Ljava/lang/Runnable;

.field private link:Llocal/p4can/bluetooth/P4Link;

.field private main:Landroid/os/Handler;

.field private modalCount:I

.field private pendingUpdate:Llocal/p4can/bluetooth/MainActivity$PendingUpdate;

.field private prefs:Landroid/content/SharedPreferences;

.field private root:Landroid/widget/FrameLayout;

.field private volatile servedHtml:[B

.field private stagedInterfaceFile:Ljava/io/File;

.field private storedInterfaceFile:Ljava/io/File;

.field private trial:Llocal/p4can/bluetooth/MainActivity$PendingUpdate;

.field private web:Landroid/webkit/WebView;

.field private final webClient:Landroid/webkit/WebViewClient;


# direct methods
.method public static synthetic $r8$lambda$vK3vlbOeXntG6OEVUtDuD-p9eDo(Llocal/p4can/bluetooth/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->recoverInterfacePage()V

    return-void
.end method

.method public static synthetic $r8$lambda$we-8RZ0l-SXXWuKxygJYFAqshV4(Llocal/p4can/bluetooth/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->applyKeepScreen()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 10

    .line 84
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "rev3-16m"

    const-string v2, "rev3-32m"

    const-string v3, "rev1-16m"

    const-string v4, "rev1-32m"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 85
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Llocal/p4can/bluetooth/MainActivity;->OTA_TARGETS:Ljava/util/Set;

    .line 86
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "tunnel"

    const-string v2, "burst"

    const-string v3, "ring"

    const-string v4, "minimal"

    const-string v5, "track"

    const-string v6, "plaid"

    const-string v7, "hyper"

    const-string v8, "pulse"

    const-string v9, "rift"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v1

    .line 87
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Llocal/p4can/bluetooth/MainActivity;->CLUSTER_STYLES:Ljava/util/Set;

    .line 88
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "none"

    const-string v2, "refresh"

    const-string v3, "ambient"

    const-string v4, "preheat"

    const-string v5, "preheat-on"

    const-string v6, "preheat-off"

    const-string v7, "left"

    const-string v8, "right"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v1

    .line 89
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Llocal/p4can/bluetooth/MainActivity;->BUTTON_ACTIONS:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 63
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const-string v0, "system"

    .line 179
    iput-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->appearance:Ljava/lang/String;

    const/4 v0, 0x0

    .line 180
    iput v0, p0, Llocal/p4can/bluetooth/MainActivity;->interfaceShell:I

    .line 181
    iput v0, p0, Llocal/p4can/bluetooth/MainActivity;->modalCount:I

    .line 182
    iput-boolean v0, p0, Llocal/p4can/bluetooth/MainActivity;->clusterAwake:Z

    .line 183
    iput-boolean v0, p0, Llocal/p4can/bluetooth/MainActivity;->finishingDestroy:Z

    .line 191
    iput-boolean v0, p0, Llocal/p4can/bluetooth/MainActivity;->didRetryConfirmed:Z

    const-string v1, "builtin"

    .line 193
    iput-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->currentPageTag:Ljava/lang/String;

    .line 196
    iput-boolean v0, p0, Llocal/p4can/bluetooth/MainActivity;->firmwareCheckPending:Z

    .line 197
    iput-boolean v0, p0, Llocal/p4can/bluetooth/MainActivity;->downloading:Z

    const-wide/16 v0, 0x0

    .line 198
    iput-wide v0, p0, Llocal/p4can/bluetooth/MainActivity;->downloadReceived:J

    .line 199
    iput-wide v0, p0, Llocal/p4can/bluetooth/MainActivity;->downloadTotal:J

    const-string v0, ""

    .line 200
    iput-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->downloadName:Ljava/lang/String;

    .line 329
    new-instance v0, Llocal/p4can/bluetooth/MainActivity$1;

    invoke-direct {v0, p0}, Llocal/p4can/bluetooth/MainActivity$1;-><init>(Llocal/p4can/bluetooth/MainActivity;)V

    iput-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->chromeClient:Landroid/webkit/WebChromeClient;

    .line 366
    new-instance v0, Llocal/p4can/bluetooth/MainActivity$2;

    invoke-direct {v0, p0}, Llocal/p4can/bluetooth/MainActivity$2;-><init>(Llocal/p4can/bluetooth/MainActivity;)V

    iput-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->webClient:Landroid/webkit/WebViewClient;

    return-void
.end method

.method static synthetic access$000(Llocal/p4can/bluetooth/MainActivity;ILorg/json/JSONObject;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2}, Llocal/p4can/bluetooth/MainActivity;->resolveJs(ILorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$100(Llocal/p4can/bluetooth/MainActivity;ILjava/lang/String;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2}, Llocal/p4can/bluetooth/MainActivity;->rejectJs(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$1000(Llocal/p4can/bluetooth/MainActivity;)Ljava/lang/String;
    .locals 0

    .line 63
    iget-object p0, p0, Llocal/p4can/bluetooth/MainActivity;->currentPageTag:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1100(Llocal/p4can/bluetooth/MainActivity;)Z
    .locals 0

    .line 63
    iget-boolean p0, p0, Llocal/p4can/bluetooth/MainActivity;->didRetryConfirmed:Z

    return p0
.end method

.method static synthetic access$1102(Llocal/p4can/bluetooth/MainActivity;Z)Z
    .locals 0

    .line 63
    iput-boolean p1, p0, Llocal/p4can/bluetooth/MainActivity;->didRetryConfirmed:Z

    return p1
.end method

.method static synthetic access$1200(Llocal/p4can/bluetooth/MainActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->loadConfirmedInterfacePage()V

    return-void
.end method

.method static synthetic access$1300(Llocal/p4can/bluetooth/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0

    .line 63
    invoke-direct/range {p0 .. p6}, Llocal/p4can/bluetooth/MainActivity;->showAlertDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$1500(Llocal/p4can/bluetooth/MainActivity;)Landroid/os/Handler;
    .locals 0

    .line 63
    iget-object p0, p0, Llocal/p4can/bluetooth/MainActivity;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1600(Llocal/p4can/bluetooth/MainActivity;ILjava/lang/String;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2}, Llocal/p4can/bluetooth/MainActivity;->handleBridge(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Llocal/p4can/bluetooth/MainActivity;)Z
    .locals 0

    .line 63
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->modalVisible()Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(Llocal/p4can/bluetooth/MainActivity;)Z
    .locals 0

    .line 63
    iget-boolean p0, p0, Llocal/p4can/bluetooth/MainActivity;->finishingDestroy:Z

    return p0
.end method

.method static synthetic access$400(Llocal/p4can/bluetooth/MainActivity;)I
    .locals 0

    .line 63
    iget p0, p0, Llocal/p4can/bluetooth/MainActivity;->modalCount:I

    return p0
.end method

.method static synthetic access$402(Llocal/p4can/bluetooth/MainActivity;I)I
    .locals 0

    .line 63
    iput p1, p0, Llocal/p4can/bluetooth/MainActivity;->modalCount:I

    return p1
.end method

.method static synthetic access$408(Llocal/p4can/bluetooth/MainActivity;)I
    .locals 2

    .line 63
    iget v0, p0, Llocal/p4can/bluetooth/MainActivity;->modalCount:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Llocal/p4can/bluetooth/MainActivity;->modalCount:I

    return v0
.end method

.method static synthetic access$500(Llocal/p4can/bluetooth/MainActivity;)[B
    .locals 0

    .line 63
    iget-object p0, p0, Llocal/p4can/bluetooth/MainActivity;->servedHtml:[B

    return-object p0
.end method

.method static synthetic access$600(Llocal/p4can/bluetooth/MainActivity;Ljava/lang/String;)Z
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/MainActivity;->openExternal(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$700(Llocal/p4can/bluetooth/MainActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->rebuildWebView()V

    return-void
.end method

.method static synthetic access$800(Llocal/p4can/bluetooth/MainActivity;)Llocal/p4can/bluetooth/MainActivity$PendingUpdate;
    .locals 0

    .line 63
    iget-object p0, p0, Llocal/p4can/bluetooth/MainActivity;->trial:Llocal/p4can/bluetooth/MainActivity$PendingUpdate;

    return-object p0
.end method

.method static synthetic access$900(Llocal/p4can/bluetooth/MainActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->recoverInterfacePage()V

    return-void
.end method

.method private applyChrome()V
    .locals 3

    .line 304
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->bgColor()I

    move-result v0

    .line 305
    iget-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v1, :cond_0

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 306
    :cond_0
    iget-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->root:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_1

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 308
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Llocal/p4can/bluetooth/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 309
    invoke-virtual {v1, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 310
    invoke-virtual {v1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 311
    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 312
    invoke-virtual {v0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v1

    .line 314
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->effectiveDark()Z

    move-result v2

    if-nez v2, :cond_2

    or-int/lit16 v1, v1, 0x2010

    goto :goto_0

    :cond_2
    and-int/lit16 v1, v1, -0x2011

    .line 316
    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private applyKeepScreen()V
    .locals 2

    .line 321
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_2

    .line 322
    iget-boolean v0, p0, Llocal/p4can/bluetooth/MainActivity;->clusterAwake:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->link:Llocal/p4can/bluetooth/P4Link;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Llocal/p4can/bluetooth/P4Link;->otaActive()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 323
    :goto_1
    iget-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->setKeepScreenOn(Z)V

    :cond_2
    return-void
.end method

.method private beginMatchedFirmwareUpdate([BLlocal/p4can/bluetooth/MainActivity$BridgeReply;)V
    .locals 3

    .line 1411
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->link:Llocal/p4can/bluetooth/P4Link;

    invoke-virtual {v0}, Llocal/p4can/bluetooth/P4Link;->otaPeerIdentifier()Ljava/lang/String;

    move-result-object v0

    .line 1412
    iget-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->link:Llocal/p4can/bluetooth/P4Link;

    new-instance v2, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0, p2, p1}, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda2;-><init>(Llocal/p4can/bluetooth/MainActivity;Ljava/lang/String;Llocal/p4can/bluetooth/MainActivity$BridgeReply;[B)V

    const-string p1, "/b/api/system/ota-identity"

    const-string p2, "GET"

    const-string v0, ""

    invoke-virtual {v1, p1, p2, v0, v2}, Llocal/p4can/bluetooth/P4Link;->route(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Llocal/p4can/bluetooth/P4Link$Reply;)V

    return-void
.end method

.method private bgColor()I
    .locals 1

    .line 300
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->effectiveDark()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, -0xf5f2ee

    goto :goto_0

    :cond_0
    const v0, -0xb0705

    :goto_0
    return v0
.end method

.method private buildWebView()V
    .locals 5

    .line 417
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 418
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    const/4 v2, 0x1

    .line 419
    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 420
    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    const/4 v3, 0x0

    .line 421
    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 422
    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    .line 423
    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    .line 424
    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    .line 425
    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setDisplayZoomControls(Z)V

    const/16 v4, 0x64

    .line 426
    invoke-virtual {v1, v4}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    .line 427
    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setSaveFormData(Z)V

    .line 428
    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    .line 429
    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    .line 431
    :try_start_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x21

    if-lt v2, v4, :cond_0

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setAlgorithmicDarkeningAllowed(Z)V

    goto :goto_0

    .line 432
    :cond_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1d

    if-lt v2, v4, :cond_1

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setForceDark(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 434
    :catch_0
    :cond_1
    :goto_0
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->bgColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 435
    invoke-virtual {v0, v3}, Landroid/webkit/WebView;->setVerticalScrollBarEnabled(Z)V

    .line 436
    invoke-virtual {v0, v3}, Landroid/webkit/WebView;->setHorizontalScrollBarEnabled(Z)V

    const/4 v1, 0x2

    .line 437
    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setOverScrollMode(I)V

    .line 438
    new-instance v1, Llocal/p4can/bluetooth/MainActivity$Bridge;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Llocal/p4can/bluetooth/MainActivity$Bridge;-><init>(Llocal/p4can/bluetooth/MainActivity;Llocal/p4can/bluetooth/MainActivity$1;)V

    const-string v2, "__p4Native"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 439
    iget-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->webClient:Landroid/webkit/WebViewClient;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 440
    iget-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->chromeClient:Landroid/webkit/WebChromeClient;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 441
    iput-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->web:Landroid/webkit/WebView;

    .line 442
    iget-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 443
    iget-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->root:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private cachedFirmwarePayload(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 11

    const-string v0, "otaSize"

    const-string v1, "otaName"

    const-string v2, "ota"

    const/4 v3, 0x0

    if-nez p1, :cond_0

    return-object v3

    :cond_0
    const-string v4, "tag"

    const-string v5, ""

    .line 1137
    invoke-virtual {p1, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "url"

    .line 1138
    invoke-virtual {p1, v7, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1139
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_2

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_1

    goto :goto_0

    .line 1140
    :cond_1
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v9, "ok"

    const/4 v10, 0x1

    .line 1142
    invoke-virtual {v3, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1143
    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1144
    invoke-virtual {v3, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "cached"

    .line 1145
    invoke-virtual {v3, v4, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1146
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 1147
    invoke-virtual {p1, v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1148
    invoke-virtual {p1, v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 v1, 0x0

    .line 1149
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {v3, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    :goto_0
    return-object v3
.end method

.method private cancelInterfaceTimeout()V
    .locals 2

    .line 893
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->interfaceTimeout:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 894
    iget-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->main:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 895
    iput-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->interfaceTimeout:Ljava/lang/Runnable;

    :cond_0
    return-void
.end method

.method private static cancelledObj()Lorg/json/JSONObject;
    .locals 3

    .line 1515
    invoke-static {}, Llocal/p4can/bluetooth/MainActivity;->ok()Lorg/json/JSONObject;

    move-result-object v0

    :try_start_0
    const-string v1, "cancelled"

    const/4 v2, 0x1

    .line 1516
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object v0
.end method

.method private checkLatestFirmware(ZLlocal/p4can/bluetooth/MainActivity$JsonCb;)V
    .locals 7

    .line 1156
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->firmwareCacheObject()Lorg/json/JSONObject;

    move-result-object v0

    .line 1157
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    long-to-double v1, v1

    const-wide v3, 0x408f400000000000L    # 1000.0

    div-double/2addr v1, v3

    const-wide/16 v3, 0x0

    if-eqz v0, :cond_0

    const-string v5, "fetchedAt"

    .line 1158
    invoke-virtual {v0, v5, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    goto :goto_0

    :cond_0
    move-wide v5, v3

    :goto_0
    sub-double/2addr v1, v5

    const/4 v5, 0x0

    if-nez p1, :cond_1

    cmpl-double p1, v1, v3

    if-ltz p1, :cond_1

    const-wide v3, 0x4097700000000000L    # 1500.0

    cmpg-double p1, v1, v3

    if-gez p1, :cond_1

    if-eqz v0, :cond_1

    .line 1161
    invoke-direct {p0, v0}, Llocal/p4can/bluetooth/MainActivity;->cachedFirmwarePayload(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_1

    const-string v1, "ota"

    .line 1162
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1163
    invoke-interface {p2, p1, v5}, Llocal/p4can/bluetooth/MainActivity$JsonCb;->on(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void

    .line 1167
    :cond_1
    iget-boolean p1, p0, Llocal/p4can/bluetooth/MainActivity;->firmwareCheckPending:Z

    if-eqz p1, :cond_3

    .line 1168
    invoke-direct {p0, v0}, Llocal/p4can/bluetooth/MainActivity;->cachedFirmwarePayload(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 1169
    invoke-interface {p2, p1, v5}, Llocal/p4can/bluetooth/MainActivity$JsonCb;->on(Lorg/json/JSONObject;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    const-string p1, "\u6b63\u5728\u68c0\u67e5\u56fa\u4ef6\u7248\u672c"

    .line 1170
    invoke-interface {p2, v5, p1}, Llocal/p4can/bluetooth/MainActivity$JsonCb;->on(Lorg/json/JSONObject;Ljava/lang/String;)V

    :goto_1
    return-void

    :cond_3
    const/4 p1, 0x1

    .line 1173
    iput-boolean p1, p0, Llocal/p4can/bluetooth/MainActivity;->firmwareCheckPending:Z

    .line 1174
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda19;

    invoke-direct {v0, p0, p2}, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda19;-><init>(Llocal/p4can/bluetooth/MainActivity;Llocal/p4can/bluetooth/MainActivity$JsonCb;)V

    const-string p2, "p4-firmware-check"

    invoke-direct {p1, v0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1241
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private chooseFirmware(Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V
    .locals 2

    .line 1341
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->link:Llocal/p4can/bluetooth/P4Link;

    invoke-virtual {v0}, Llocal/p4can/bluetooth/P4Link;->canUpdate()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->filePickerReply:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

    if-nez v0, :cond_1

    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->modalVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1345
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.OPENABLE"

    .line 1346
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "*/*"

    .line 1347
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1348
    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->filePickerReply:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

    const/16 v1, 0x7d2

    .line 1350
    :try_start_0
    invoke-virtual {p0, v0, v1}, Llocal/p4can/bluetooth/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 1352
    iput-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->filePickerReply:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

    const-string v0, "\u65e0\u6cd5\u6253\u5f00\u6587\u4ef6\u9009\u62e9\u5668"

    .line 1353
    invoke-static {v0}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {p1, v0}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    :goto_0
    return-void

    :cond_1
    :goto_1
    const-string v0, "\u8bf7\u8fde\u63a5\u652f\u6301\u84dd\u7259 OTA \u7684 P4\uff0c\u7b49\u5f85\u5f53\u524d\u64cd\u4f5c\u7ed3\u675f"

    .line 1342
    invoke-static {v0}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {p1, v0}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void
.end method

.method private chooseInterfacePackage(Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V
    .locals 2

    .line 1027
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->interfaceImportReply:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

    if-nez v0, :cond_1

    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->filePickerReply:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

    if-nez v0, :cond_1

    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->modalVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1031
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.OPENABLE"

    .line 1032
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "*/*"

    .line 1033
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1034
    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->interfaceImportReply:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

    const/16 v1, 0x7d3

    .line 1036
    :try_start_0
    invoke-virtual {p0, v0, v1}, Llocal/p4can/bluetooth/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 1038
    iput-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->interfaceImportReply:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

    const-string v0, "\u65e0\u6cd5\u6253\u5f00\u6587\u4ef6\u9009\u62e9\u5668"

    .line 1039
    invoke-static {v0}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {p1, v0}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    :goto_0
    return-void

    :cond_1
    :goto_1
    const-string v0, "\u8bf7\u7b49\u5f85\u5f53\u524d\u6587\u4ef6\u9009\u62e9\u7ed3\u675f"

    .line 1028
    invoke-static {v0}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {p1, v0}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void
.end method

.method private cleanupExports()V
    .locals 3

    .line 277
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Llocal/p4can/bluetooth/MainActivity;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "exports"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 278
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {v0}, Llocal/p4can/bluetooth/MainActivity;->deleteRecursive(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method private confirmInterfacePage()Z
    .locals 5

    const/4 v0, 0x0

    .line 935
    iput-boolean v0, p0, Llocal/p4can/bluetooth/MainActivity;->didRetryConfirmed:Z

    .line 936
    iget-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->trial:Llocal/p4can/bluetooth/MainActivity$PendingUpdate;

    const/4 v2, 0x1

    if-nez v1, :cond_0

    return v2

    .line 938
    :cond_0
    iget-object v3, p0, Llocal/p4can/bluetooth/MainActivity;->storedInterfaceFile:Ljava/io/File;

    if-nez v3, :cond_1

    return v0

    .line 939
    :cond_1
    iget-object v4, v1, Llocal/p4can/bluetooth/MainActivity$PendingUpdate;->envelope:[B

    invoke-static {v3, v4}, Llocal/p4can/bluetooth/MainActivity;->writeAtomic(Ljava/io/File;[B)Z

    move-result v3

    if-nez v3, :cond_2

    return v0

    .line 940
    :cond_2
    iget-object v0, v1, Llocal/p4can/bluetooth/MainActivity$PendingUpdate;->update:Llocal/p4can/bluetooth/PageVerify$Update;

    invoke-direct {p0, v0}, Llocal/p4can/bluetooth/MainActivity;->rememberInterface(Llocal/p4can/bluetooth/PageVerify$Update;)V

    .line 941
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->cancelInterfaceTimeout()V

    const/4 v0, 0x0

    .line 942
    iput-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->trial:Llocal/p4can/bluetooth/MainActivity$PendingUpdate;

    return v2
.end method

.method private static containsBytes([B[B)Z
    .locals 6

    .line 1430
    array-length v0, p1

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 1431
    :cond_0
    array-length v0, p0

    array-length v2, p1

    const/4 v3, 0x0

    if-ge v0, v2, :cond_1

    return v3

    :cond_1
    move v0, v3

    .line 1433
    :goto_0
    array-length v2, p0

    array-length v4, p1

    sub-int/2addr v2, v4

    if-gt v0, v2, :cond_4

    move v2, v3

    .line 1434
    :goto_1
    array-length v4, p1

    if-ge v2, v4, :cond_3

    add-int v4, v0, v2

    .line 1435
    aget-byte v4, p0, v4

    aget-byte v5, p1, v2

    if-eq v4, v5, :cond_2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    return v1

    :cond_4
    return v3
.end method

.method private currentInterface()Lorg/json/JSONObject;
    .locals 6

    .line 875
    invoke-static {}, Llocal/p4can/bluetooth/MainActivity;->ok()Lorg/json/JSONObject;

    move-result-object v0

    :try_start_0
    const-string v1, "version"

    .line 877
    iget-object v2, p0, Llocal/p4can/bluetooth/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "interfaceVersion"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "logTitle"

    .line 878
    iget-object v2, p0, Llocal/p4can/bluetooth/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "interfaceLogTitle"

    const-string v5, "\u65e5\u5fd7"

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "compactLink"

    .line 879
    iget-object v2, p0, Llocal/p4can/bluetooth/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "interfaceCompactLink"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object v0
.end method

.method private static deleteRecursive(Ljava/io/File;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    .line 284
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 285
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-static {v3}, Llocal/p4can/bluetooth/MainActivity;->deleteRecursive(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 287
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-void
.end method

.method private downloadFirmware(Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V
    .locals 1

    .line 1245
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->link:Llocal/p4can/bluetooth/P4Link;

    invoke-virtual {v0}, Llocal/p4can/bluetooth/P4Link;->canUpdate()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Llocal/p4can/bluetooth/MainActivity;->downloading:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->filePickerReply:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

    if-nez v0, :cond_1

    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->modalVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1249
    :cond_0
    new-instance v0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda23;

    invoke-direct {v0, p0, p1}, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda23;-><init>(Llocal/p4can/bluetooth/MainActivity;Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V

    const/4 p1, 0x0

    invoke-direct {p0, p1, v0}, Llocal/p4can/bluetooth/MainActivity;->checkLatestFirmware(ZLlocal/p4can/bluetooth/MainActivity$JsonCb;)V

    return-void

    :cond_1
    :goto_0
    const-string v0, "\u8bf7\u8fde\u63a5\u652f\u6301\u84dd\u7259 OTA \u7684 P4\uff0c\u7b49\u5f85\u5f53\u524d\u64cd\u4f5c\u7ed3\u675f"

    .line 1246
    invoke-static {v0}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {p1, v0}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void
.end method

.method private effectiveDark()Z
    .locals 4

    const-string v0, "light"

    .line 293
    iget-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->appearance:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const-string v0, "dark"

    .line 294
    iget-object v2, p0, Llocal/p4can/bluetooth/MainActivity;->appearance:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    return v2

    .line 295
    :cond_1
    invoke-virtual {p0}, Llocal/p4can/bluetooth/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v3, 0x20

    if-ne v0, v3, :cond_2

    move v1, v2

    :cond_2
    return v1
.end method

.method private static errObj(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 3

    .line 1506
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "ok"

    const/4 v2, 0x0

    .line 1508
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "error"

    .line 1509
    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object v0
.end method

.method private static escapeJs(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "\u2028"

    const-string v1, "\\u2028"

    .line 510
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u2029"

    const-string v1, "\\u2029"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private fetchInterfaceUpdate(Ljava/lang/String;Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V
    .locals 2

    .line 1081
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p2, p1}, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda8;-><init>(Llocal/p4can/bluetooth/MainActivity;Llocal/p4can/bluetooth/MainActivity$BridgeReply;Ljava/lang/String;)V

    const-string p1, "p4-ui-update-check"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1124
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private finishFirmwareDownload([BLjava/lang/String;)V
    .locals 9

    .line 1320
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->downloadReply:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

    const/4 v1, 0x0

    .line 1321
    iput-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->downloadReply:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

    const/4 v1, 0x0

    .line 1322
    iput-boolean v1, p0, Llocal/p4can/bluetooth/MainActivity;->downloading:Z

    if-eqz p2, :cond_1

    if-eqz v0, :cond_0

    .line 1324
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "\u4e0b\u8f7d\u5931\u8d25\uff1a"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {v0, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    :cond_0
    return-void

    :cond_1
    if-eqz p1, :cond_4

    .line 1327
    array-length p2, p1

    const/16 v2, 0x400

    if-lt p2, v2, :cond_4

    array-length p2, p1

    const/high16 v2, 0x800000

    if-gt p2, v2, :cond_4

    aget-byte p2, p1, v1

    and-int/lit16 p2, p2, 0xff

    const/16 v1, 0xe9

    if-eq p2, v1, :cond_2

    goto :goto_0

    .line 1333
    :cond_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->downloadName:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\u786e\u8ba4\u56fa\u4ef6\u578b\u53f7\u6b63\u786e\u3002\u5347\u7ea7\u671f\u95f4\u8bf7\u4fdd\u6301\u4f9b\u7535\u5e76\u7559\u5728 App \u5185\u3002"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    if-nez v0, :cond_3

    return-void

    :cond_3
    const-string v3, "\u5347\u7ea7 P4-CAN"

    const-string v5, "\u5f00\u59cb\u5347\u7ea7"

    .line 1335
    new-instance v6, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda14;

    invoke-direct {v6, p0, p1, v0}, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda14;-><init>(Llocal/p4can/bluetooth/MainActivity;[BLlocal/p4can/bluetooth/MainActivity$BridgeReply;)V

    const-string v7, "\u53d6\u6d88"

    new-instance v8, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda15;

    invoke-direct {v8, v0}, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda15;-><init>(Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Llocal/p4can/bluetooth/MainActivity;->showAlertDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    :cond_4
    :goto_0
    if-eqz v0, :cond_5

    const-string p1, "\u4e0b\u8f7d\u7684\u56fa\u4ef6\u4e0d\u662f\u53d7\u652f\u6301\u7684 ESP OTA \u955c\u50cf"

    .line 1328
    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {v0, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    :cond_5
    return-void
.end method

.method private firmwareCacheObject()Lorg/json/JSONObject;
    .locals 3

    .line 1130
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "latestFirmwareRelease"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-object v2

    .line 1132
    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    return-object v2
.end method

.method private handleAppearance(Ljava/lang/String;Ljava/lang/String;Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V
    .locals 3

    const-string v0, "GET"

    .line 671
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "mode"

    if-eqz v0, :cond_0

    .line 672
    invoke-static {}, Llocal/p4can/bluetooth/MainActivity;->ok()Lorg/json/JSONObject;

    move-result-object p1

    .line 673
    :try_start_0
    iget-object p2, p0, Llocal/p4can/bluetooth/MainActivity;->appearance:Ljava/lang/String;

    invoke-virtual {p1, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 674
    :catch_0
    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 678
    :try_start_1
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    const-string p2, "POST"

    .line 679
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    if-eqz v0, :cond_2

    const-string p1, "system"

    .line 680
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "light"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "dark"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 684
    :cond_1
    iput-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->appearance:Ljava/lang/String;

    .line 685
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "appearanceMode"

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 686
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->applyChrome()V

    .line 687
    invoke-static {}, Llocal/p4can/bluetooth/MainActivity;->ok()Lorg/json/JSONObject;

    move-result-object p1

    .line 688
    :try_start_2
    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 689
    :catch_2
    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    :cond_2
    :goto_0
    const-string p1, "\u65e0\u6548\u7684\u5916\u89c2\u9009\u9879"

    .line 681
    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void
.end method

.method private handleAuthorAlipay(Ljava/lang/String;Ljava/lang/String;Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V
    .locals 5

    const-string v0, "alipays://platformapi/startapp?appId=20000067&url="

    if-nez p2, :cond_0

    const-string p2, ""

    :cond_0
    const/4 v1, 0x0

    .line 644
    :try_start_0
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const-string v3, "https"

    .line 645
    invoke-virtual {v2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "qr.alipay.com"

    .line 646
    invoke-virtual {v2}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 647
    invoke-virtual {v2}, Landroid/net/Uri;->getUserInfo()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1

    .line 648
    invoke-virtual {v2}, Landroid/net/Uri;->getPort()I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_1

    .line 649
    invoke-virtual {v2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v2, :cond_1

    const/4 v1, 0x1

    :catch_0
    :cond_1
    const-string v2, "POST"

    .line 651
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    if-nez v1, :cond_2

    goto :goto_1

    .line 656
    :cond_2
    :try_start_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 657
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 p1, 0x10000000

    .line 658
    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 659
    invoke-virtual {p0, v0}, Llocal/p4can/bluetooth/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 660
    invoke-static {}, Llocal/p4can/bluetooth/MainActivity;->ok()Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-void

    .line 663
    :catch_1
    invoke-direct {p0, p2}, Llocal/p4can/bluetooth/MainActivity;->openExternal(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 664
    invoke-static {}, Llocal/p4can/bluetooth/MainActivity;->ok()Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    goto :goto_0

    :cond_3
    const-string p1, "\u65e0\u6cd5\u6253\u5f00\u652f\u4ed8\u5b9d\uff0c\u8bf7\u786e\u8ba4\u5df2\u5b89\u88c5\u652f\u4ed8\u5b9d"

    .line 666
    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    :goto_0
    return-void

    :cond_4
    :goto_1
    const-string p1, "\u652f\u4ed8\u5b9d\u6536\u6b3e\u94fe\u63a5\u65e0\u6548"

    .line 652
    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void
.end method

.method private handleBridge(ILjava/lang/String;)V
    .locals 4

    const-string v0, "\u65e0\u6548\u8bf7\u6c42"

    .line 520
    new-instance v1, Llocal/p4can/bluetooth/MainActivity$ReplyImpl;

    invoke-direct {v1, p0, p1}, Llocal/p4can/bluetooth/MainActivity$ReplyImpl;-><init>(Llocal/p4can/bluetooth/MainActivity;I)V

    .line 524
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p2, "path"

    const/4 v2, 0x0

    .line 525
    invoke-virtual {p1, p2, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v3, "method"

    .line 526
    invoke-virtual {p1, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz p2, :cond_10

    if-nez v2, :cond_0

    goto/16 :goto_1

    :cond_0
    const-string v0, "body"

    const-string v3, ""

    .line 535
    invoke-virtual {p1, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v1, p2, v2, p1}, Llocal/p4can/bluetooth/P4WiFiBridge;->handleBridge(Llocal/p4can/bluetooth/MainActivity;Llocal/p4can/bluetooth/MainActivity$BridgeReply;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_p4wifi_fall

    return-void

    :cond_p4wifi_fall
    const-string v0, "staged"

    .line 539
    iget-object v3, p0, Llocal/p4can/bluetooth/MainActivity;->currentPageTag:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->trial:Llocal/p4can/bluetooth/MainActivity$PendingUpdate;

    if-eqz v0, :cond_1

    .line 540
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->confirmInterfacePage()Z

    :cond_1
    const-string v0, "/native/ui-update/"

    .line 542
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 543
    invoke-direct {p0, p2, v2, v1}, Llocal/p4can/bluetooth/MainActivity;->handleInterfaceUpdate(Ljava/lang/String;Ljava/lang/String;Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V

    return-void

    :cond_2
    const-string v0, "/native/open-url"

    .line 546
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 547
    invoke-direct {p0, v2, p1, v1}, Llocal/p4can/bluetooth/MainActivity;->handleOpenUrl(Ljava/lang/String;Ljava/lang/String;Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V

    return-void

    :cond_3
    const-string v0, "/native/firmware/latest"

    .line 550
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p1, "force=1"

    .line 551
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    .line 552
    new-instance p2, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda21;

    invoke-direct {p2, v1}, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda21;-><init>(Llocal/p4can/bluetooth/MainActivity$ReplyImpl;)V

    invoke-direct {p0, p1, p2}, Llocal/p4can/bluetooth/MainActivity;->checkLatestFirmware(ZLlocal/p4can/bluetooth/MainActivity$JsonCb;)V

    return-void

    :cond_4
    const-string v0, "/native/open-author-alipay"

    .line 558
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 559
    invoke-direct {p0, v2, p1, v1}, Llocal/p4can/bluetooth/MainActivity;->handleAuthorAlipay(Ljava/lang/String;Ljava/lang/String;Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V

    return-void

    :cond_5
    const-string v0, "/app/export-reboot-record"

    .line 562
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    const-string v0, "/app/export-boot-csv"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto/16 :goto_0

    :cond_6
    const-string v0, "/native/appearance"

    .line 566
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 567
    invoke-direct {p0, v2, p1, v1}, Llocal/p4can/bluetooth/MainActivity;->handleAppearance(Ljava/lang/String;Ljava/lang/String;Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V

    return-void

    :cond_7
    const-string v0, "/native/cluster-awake"

    .line 570
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v3, "POST"

    if-eqz v0, :cond_8

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 571
    invoke-direct {p0, p1, v1}, Llocal/p4can/bluetooth/MainActivity;->handleClusterAwake(Ljava/lang/String;Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V

    return-void

    :cond_8
    const-string v0, "/native/cluster-layout"

    .line 574
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 575
    invoke-direct {p0, v2, p1, v1}, Llocal/p4can/bluetooth/MainActivity;->handleClusterLayout(Ljava/lang/String;Ljava/lang/String;Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V

    return-void

    :cond_9
    const-string v0, "/native/cluster-style"

    .line 578
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 579
    invoke-direct {p0, v2, p1, v1}, Llocal/p4can/bluetooth/MainActivity;->handleClusterStyle(Ljava/lang/String;Ljava/lang/String;Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V

    return-void

    :cond_a
    const-string v0, "/native/button-mappings"

    .line 582
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 583
    invoke-direct {p0, v2, p1, v1}, Llocal/p4can/bluetooth/MainActivity;->handleButtonMappings(Ljava/lang/String;Ljava/lang/String;Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V

    return-void

    :cond_b
    const-string v0, "/native/ota/download"

    .line 586
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 587
    invoke-direct {p0, v1}, Llocal/p4can/bluetooth/MainActivity;->downloadFirmware(Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V

    return-void

    :cond_c
    const-string v0, "/native/ota/download-status"

    .line 590
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "GET"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 591
    invoke-static {}, Llocal/p4can/bluetooth/MainActivity;->ok()Lorg/json/JSONObject;

    move-result-object p1

    :try_start_1
    const-string p2, "active"

    .line 593
    iget-boolean v0, p0, Llocal/p4can/bluetooth/MainActivity;->downloading:Z

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string p2, "received"

    .line 594
    iget-wide v2, p0, Llocal/p4can/bluetooth/MainActivity;->downloadReceived:J

    invoke-virtual {p1, p2, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p2, "total"

    .line 595
    iget-wide v2, p0, Llocal/p4can/bluetooth/MainActivity;->downloadTotal:J

    invoke-virtual {p1, p2, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p2, "name"

    .line 596
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->downloadName:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 598
    :catch_0
    invoke-virtual {v1, p1}, Llocal/p4can/bluetooth/MainActivity$ReplyImpl;->resolve(Lorg/json/JSONObject;)V

    return-void

    :cond_d
    const-string v0, "/native/ota/pick"

    .line 601
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 602
    invoke-direct {p0, v1}, Llocal/p4can/bluetooth/MainActivity;->chooseFirmware(Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V

    return-void

    .line 605
    :cond_e
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->link:Llocal/p4can/bluetooth/P4Link;

    new-instance v3, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda22;

    invoke-direct {v3, v1}, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda22;-><init>(Llocal/p4can/bluetooth/MainActivity$ReplyImpl;)V

    invoke-virtual {v0, p2, v2, p1, v3}, Llocal/p4can/bluetooth/P4Link;->route(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Llocal/p4can/bluetooth/P4Link$Reply;)V

    return-void

    .line 563
    :cond_f
    :goto_0
    invoke-direct {p0, p2, p1, v1}, Llocal/p4can/bluetooth/MainActivity;->handleExport(Ljava/lang/String;Ljava/lang/String;Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V

    return-void

    .line 532
    :cond_10
    :goto_1
    invoke-virtual {v1, v0}, Llocal/p4can/bluetooth/MainActivity$ReplyImpl;->reject(Ljava/lang/String;)V

    return-void

    .line 528
    :catch_1
    invoke-virtual {v1, v0}, Llocal/p4can/bluetooth/MainActivity$ReplyImpl;->reject(Ljava/lang/String;)V

    return-void
.end method

.method private handleButtonMappings(Ljava/lang/String;Ljava/lang/String;Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V
    .locals 10

    const-string v0, "GET"

    .line 784
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "mappings"

    const-string v2, "virtualButtonMappings"

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    .line 785
    invoke-static {}, Llocal/p4can/bluetooth/MainActivity;->ok()Lorg/json/JSONObject;

    move-result-object p1

    .line 786
    iget-object p2, p0, Llocal/p4can/bluetooth/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 788
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 790
    :catch_0
    :cond_0
    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    .line 794
    :cond_1
    :try_start_1
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object v3, v0

    :catch_1
    const-string p2, "POST"

    .line 795
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 p2, 0x4

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-ne p1, p2, :cond_2

    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    move p1, v0

    :goto_0
    if-eqz p1, :cond_7

    move v4, v0

    :goto_1
    if-ge v4, p2, :cond_7

    if-eqz p1, :cond_7

    .line 798
    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v5

    if-eqz v5, :cond_8

    .line 799
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v6

    const/4 v7, 0x3

    if-eq v6, v7, :cond_3

    goto :goto_4

    :cond_3
    move v6, v0

    :goto_2
    if-ge v6, v7, :cond_6

    .line 801
    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v8

    .line 802
    instance-of v9, v8, Ljava/lang/String;

    if-eqz v9, :cond_5

    sget-object v9, Llocal/p4can/bluetooth/MainActivity;->BUTTON_ACTIONS:Ljava/util/Set;

    invoke-interface {v9, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    goto :goto_3

    :cond_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_5
    :goto_3
    move p1, v0

    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_7
    move v0, p1

    :cond_8
    :goto_4
    if-nez v0, :cond_9

    const-string p1, "\u65e0\u6548\u7684\u6309\u952e\u914d\u7f6e"

    .line 807
    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    .line 810
    :cond_9
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-virtual {v3}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v2, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 811
    invoke-static {}, Llocal/p4can/bluetooth/MainActivity;->ok()Lorg/json/JSONObject;

    move-result-object p1

    .line 812
    :try_start_2
    invoke-virtual {p1, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 813
    :catch_2
    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void
.end method

.method private handleClusterAwake(Ljava/lang/String;Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V
    .locals 2

    const/4 v0, 0x0

    .line 694
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-object v1, v0

    :goto_0
    if-eqz v1, :cond_0

    const-string p1, "awake"

    .line 695
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 696
    :cond_0
    instance-of p1, v0, Ljava/lang/Boolean;

    if-nez p1, :cond_1

    const-string p1, "\u65e0\u6548\u7684\u5e38\u4eae\u8bbe\u7f6e"

    .line 697
    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p2, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    .line 700
    :cond_1
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Llocal/p4can/bluetooth/MainActivity;->clusterAwake:Z

    .line 701
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->applyKeepScreen()V

    .line 702
    invoke-static {}, Llocal/p4can/bluetooth/MainActivity;->ok()Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p2, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void
.end method

.method private handleClusterLayout(Ljava/lang/String;Ljava/lang/String;Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V
    .locals 10

    const-string v0, "GET"

    .line 706
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "clusterLayout"

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 707
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 708
    iget-object p2, p0, Llocal/p4can/bluetooth/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 710
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object p1, v0

    .line 712
    :catch_0
    :cond_0
    invoke-static {}, Llocal/p4can/bluetooth/MainActivity;->ok()Lorg/json/JSONObject;

    move-result-object p2

    :try_start_1
    const-string v0, "layout"

    .line 713
    invoke-virtual {p2, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 714
    :catch_1
    invoke-interface {p3, p2}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    :cond_1
    const/4 v0, 0x0

    if-nez p2, :cond_2

    new-array v3, v0, [B

    goto :goto_0

    .line 717
    :cond_2
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    .line 719
    :goto_0
    array-length v3, v3

    const/16 v4, 0x1000

    if-gt v3, v4, :cond_3

    .line 720
    :try_start_2
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    :catch_2
    :cond_3
    move-object v3, v2

    :goto_1
    const-string p2, "hidden"

    if-eqz v3, :cond_4

    .line 722
    invoke-virtual {v3, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    goto :goto_2

    :cond_4
    move-object v4, v2

    :goto_2
    const-string v5, "positions"

    if-eqz v3, :cond_5

    .line 723
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    :cond_5
    const-string v6, "POST"

    .line 724
    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    if-eqz v4, :cond_6

    if-eqz v2, :cond_6

    const/4 p1, 0x1

    goto :goto_3

    :cond_6
    move p1, v0

    :goto_3
    if-eqz p1, :cond_8

    .line 726
    invoke-virtual {v4}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v6

    :cond_7
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_8

    .line 727
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    instance-of v7, v7, Ljava/lang/Boolean;

    if-nez v7, :cond_7

    move p1, v0

    :cond_8
    if-eqz p1, :cond_a

    .line 731
    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v6

    :cond_9
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_a

    .line 732
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 733
    instance-of v8, v7, Ljava/lang/String;

    if-eqz v8, :cond_b

    const-string v8, "auto"

    .line 734
    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_9

    const-string v8, "left"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_9

    const-string v8, "center"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_9

    const-string v8, "right"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_9

    goto :goto_4

    :cond_a
    move v0, p1

    :cond_b
    :goto_4
    const-string p1, "\u65e0\u6548\u7684\u4eea\u8868\u53f0\u8bbe\u7f6e"

    if-nez v0, :cond_c

    .line 741
    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    :cond_c
    const-string v0, "speedOffset"

    .line 745
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 746
    instance-of v6, v3, Ljava/lang/Number;

    if-eqz v6, :cond_d

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    goto :goto_5

    :cond_d
    const-wide/16 v6, 0x0

    :goto_5
    const-wide/high16 v8, -0x3fcc000000000000L    # -20.0

    cmpl-double v3, v6, v8

    if-ltz v3, :cond_f

    const-wide/high16 v8, 0x4034000000000000L    # 20.0

    cmpg-double v3, v6, v8

    if-lez v3, :cond_e

    goto :goto_6

    .line 752
    :cond_e
    :try_start_3
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 753
    invoke-virtual {v3, p2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 754
    invoke-virtual {v3, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 755
    invoke-virtual {v3, v0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 756
    iget-object p2, p0, Llocal/p4can/bluetooth/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    .line 761
    invoke-static {}, Llocal/p4can/bluetooth/MainActivity;->ok()Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    .line 758
    :catch_3
    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    :cond_f
    :goto_6
    const-string p1, "\u8f66\u901f\u504f\u79fb\u8d85\u51fa\u5141\u8bb8\u8303\u56f4"

    .line 748
    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void
.end method

.method private handleClusterStyle(Ljava/lang/String;Ljava/lang/String;Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V
    .locals 4

    const-string v0, "GET"

    .line 765
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "clusterStyle"

    const-string v2, "style"

    if-eqz v0, :cond_0

    .line 766
    invoke-static {}, Llocal/p4can/bluetooth/MainActivity;->ok()Lorg/json/JSONObject;

    move-result-object p1

    .line 767
    :try_start_0
    iget-object p2, p0, Llocal/p4can/bluetooth/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "tunnel"

    invoke-interface {p2, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 768
    :catch_0
    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 772
    :try_start_1
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    const-string p2, "POST"

    .line 773
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    if-eqz v0, :cond_2

    sget-object p1, Llocal/p4can/bluetooth/MainActivity;->CLUSTER_STYLES:Ljava/util/Set;

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 777
    :cond_1
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 778
    invoke-static {}, Llocal/p4can/bluetooth/MainActivity;->ok()Lorg/json/JSONObject;

    move-result-object p1

    .line 779
    :try_start_2
    invoke-virtual {p1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 780
    :catch_2
    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    :cond_2
    :goto_0
    const-string p1, "\u65e0\u6548\u7684\u7801\u8868\u6837\u5f0f"

    .line 774
    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void
.end method

.method private handleExport(Ljava/lang/String;Ljava/lang/String;Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V
    .locals 6

    const-string v0, "/app/export-boot-csv"

    .line 819
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string v0, "\u65e0\u6cd5\u5bfc\u51fa\u91cd\u542f\u8bb0\u5f55"

    if-eqz p2, :cond_7

    .line 820
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 821
    invoke-virtual {p2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    array-length v1, v1

    const/high16 v2, 0x10000

    if-gt v1, v2, :cond_7

    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->modalVisible()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_6

    .line 826
    :cond_0
    :try_start_0
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    .line 827
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Llocal/p4can/bluetooth/MainActivity;->getCacheDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "exports"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v2, v3, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 828
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u65e0\u6cd5\u521b\u5efa\u5bfc\u51fa\u76ee\u5f55"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    :goto_0
    if-eqz p1, :cond_3

    const-string v3, "P4-CAN_boot_capture.csv"

    goto :goto_1

    :cond_3
    const-string v3, "P4-CAN-reboot-record.json"

    .line 830
    :goto_1
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 831
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 832
    :try_start_1
    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 833
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 834
    new-instance p2, Landroid/net/Uri$Builder;

    invoke-direct {p2}, Landroid/net/Uri$Builder;-><init>()V

    const-string v2, "content"

    invoke-virtual {p2, v2}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p2

    const-string v2, "local.p4can.bluetooth.exports"

    .line 835
    invoke-virtual {p2, v2}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p2

    .line 836
    invoke-virtual {p2, v1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p2

    invoke-virtual {p2, v3}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p2

    .line 837
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.SEND"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_4

    const-string v2, "text/csv"

    goto :goto_2

    :cond_4
    const-string v2, "application/json"

    .line 838
    :goto_2
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "android.intent.extra.STREAM"

    .line 839
    invoke-virtual {v1, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v2, ""

    .line 840
    invoke-static {v2, p2}, Landroid/content/ClipData;->newRawUri(Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    const/4 p2, 0x1

    .line 841
    invoke-virtual {v1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    if-eqz p1, :cond_5

    const-string p1, "\u5bfc\u51fa\u4e0a\u7535\u65f6\u5e8f CSV"

    goto :goto_3

    :cond_5
    const-string p1, "\u5bfc\u51fa\u91cd\u542f\u8bb0\u5f55"

    .line 842
    :goto_3
    invoke-static {v1, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Llocal/p4can/bluetooth/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 843
    invoke-static {}, Llocal/p4can/bluetooth/MainActivity;->ok()Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_5

    :catchall_0
    move-exception p1

    .line 831
    :try_start_3
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception p2

    :try_start_4
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p1

    .line 845
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_6

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    :cond_6
    invoke-static {v0}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    :goto_5
    return-void

    .line 822
    :cond_7
    :goto_6
    invoke-static {v0}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void
.end method

.method private handleInterfaceImportResult(ILandroid/content/Intent;)V
    .locals 3

    .line 1044
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->interfaceImportReply:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

    const/4 v1, 0x0

    .line 1045
    iput-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->interfaceImportReply:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v2, -0x1

    if-ne p1, v2, :cond_a

    if-eqz p2, :cond_a

    .line 1047
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_1

    goto/16 :goto_4

    .line 1054
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Llocal/p4can/bluetooth/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_3

    .line 1055
    :try_start_1
    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->readAllBytes(Ljava/io/InputStream;)[B

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p2

    if-eqz p1, :cond_2

    .line 1054
    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_3
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    throw p2

    :cond_3
    :goto_1
    if-eqz p1, :cond_4

    .line 1056
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    :cond_4
    if-eqz v1, :cond_9

    .line 1057
    array-length p1, v1

    if-eqz p1, :cond_9

    array-length p1, v1

    const/high16 p2, 0x800000

    if-le p1, p2, :cond_5

    goto :goto_3

    .line 1061
    :cond_5
    invoke-static {v1}, Llocal/p4can/bluetooth/PageVerify;->verify([B)Llocal/p4can/bluetooth/PageVerify$Update;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 1062
    iget-object p2, p1, Llocal/p4can/bluetooth/PageVerify$Update;->html:[B

    if-eqz p2, :cond_8

    iget-object p2, p1, Llocal/p4can/bluetooth/PageVerify$Update;->html:[B

    array-length p2, p2

    if-nez p2, :cond_6

    goto :goto_2

    .line 1066
    :cond_6
    iget-object p2, p1, Llocal/p4can/bluetooth/PageVerify$Update;->minShell:Ljava/lang/Integer;

    if-eqz p2, :cond_7

    iget-object p2, p1, Llocal/p4can/bluetooth/PageVerify$Update;->minShell:Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    iget v2, p0, Llocal/p4can/bluetooth/MainActivity;->interfaceShell:I

    if-le p2, v2, :cond_7

    const-string p1, "\u9700\u8981\u5148\u5b89\u88c5\u652f\u6301\u8be5\u9875\u9762\u5305\u7684\u65b0\u7248\u672c App"

    .line 1067
    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {v0, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    .line 1070
    :cond_7
    new-instance p2, Llocal/p4can/bluetooth/MainActivity$PendingUpdate;

    invoke-direct {p2, p1, v1}, Llocal/p4can/bluetooth/MainActivity$PendingUpdate;-><init>(Llocal/p4can/bluetooth/PageVerify$Update;[B)V

    iput-object p2, p0, Llocal/p4can/bluetooth/MainActivity;->pendingUpdate:Llocal/p4can/bluetooth/MainActivity$PendingUpdate;

    .line 1071
    invoke-static {}, Llocal/p4can/bluetooth/MainActivity;->ok()Lorg/json/JSONObject;

    move-result-object p2

    :try_start_4
    const-string v1, "version"

    .line 1073
    iget v2, p1, Llocal/p4can/bluetooth/PageVerify$Update;->version:I

    invoke-virtual {p2, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "logTitle"

    .line 1074
    iget-object p1, p1, Llocal/p4can/bluetooth/PageVerify$Update;->logTitle:Ljava/lang/String;

    invoke-virtual {p2, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "reloading"

    const/4 v1, 0x0

    .line 1075
    invoke-virtual {p2, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    .line 1077
    :catch_1
    invoke-interface {v0, p2}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    :cond_8
    :goto_2
    const-string p1, "\u8fd9\u4e2a JSON \u4e0d\u662f\u6709\u6548\u7684\u754c\u9762\u66f4\u65b0\u5305"

    .line 1063
    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {v0, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    :cond_9
    :goto_3
    const-string p1, "\u6587\u4ef6\u8bfb\u53d6\u5931\u8d25\u6216\u8d85\u8fc7 8 MiB"

    .line 1058
    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {v0, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    .line 1048
    :cond_a
    :goto_4
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string p2, "ok"

    const/4 v1, 0x1

    .line 1049
    invoke-virtual {p1, p2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string p2, "cancelled"

    invoke-virtual {p1, p2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    .line 1050
    :catch_2
    invoke-interface {v0, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void
.end method

.method private handleInterfaceUpdate(Ljava/lang/String;Ljava/lang/String;Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V
    .locals 3

    .line 947
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "POST /native/ui-update/ready"

    .line 948
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 949
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->confirmInterfacePage()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 950
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->currentInterface()Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    goto :goto_0

    :cond_0
    const-string p1, "\u9875\u9762\u5305\u65e0\u6cd5\u4fdd\u5b58\uff0c\u5c06\u81ea\u52a8\u6062\u590d"

    .line 951
    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    :goto_0
    return-void

    :cond_1
    const-string v0, "GET /native/ui-update/current"

    .line 954
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 955
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->currentInterface()Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    :cond_2
    const-string v0, "POST /native/ui-update/import-file"

    .line 958
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 959
    invoke-direct {p0, p3}, Llocal/p4can/bluetooth/MainActivity;->chooseInterfacePackage(Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V

    return-void

    :cond_3
    const-string v0, "POST /native/ui-update/apply"

    .line 962
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    .line 963
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->pendingUpdate:Llocal/p4can/bluetooth/MainActivity$PendingUpdate;

    if-nez p1, :cond_4

    const-string p1, "\u8bf7\u5148\u68c0\u67e5\u66f4\u65b0"

    .line 965
    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    .line 968
    :cond_4
    iget-object p2, p1, Llocal/p4can/bluetooth/MainActivity$PendingUpdate;->update:Llocal/p4can/bluetooth/PageVerify$Update;

    iget-object p2, p2, Llocal/p4can/bluetooth/PageVerify$Update;->html:[B

    if-eqz p2, :cond_6

    .line 969
    iget-object p2, p1, Llocal/p4can/bluetooth/MainActivity$PendingUpdate;->envelope:[B

    if-nez p2, :cond_5

    const-string p1, "\u7f3a\u5c11\u5df2\u9a8c\u8bc1\u7684\u9875\u9762\u5305"

    .line 970
    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    .line 973
    :cond_5
    iput-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->pendingUpdate:Llocal/p4can/bluetooth/MainActivity$PendingUpdate;

    .line 974
    invoke-static {}, Llocal/p4can/bluetooth/MainActivity;->ok()Lorg/json/JSONObject;

    move-result-object p2

    :try_start_0
    const-string v0, "reloading"

    const/4 v1, 0x1

    .line 975
    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 976
    :catch_0
    invoke-interface {p3, p2}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    .line 977
    iget-object p2, p0, Llocal/p4can/bluetooth/MainActivity;->main:Landroid/os/Handler;

    new-instance p3, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda16;

    invoke-direct {p3, p0, p1}, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda16;-><init>(Llocal/p4can/bluetooth/MainActivity;Llocal/p4can/bluetooth/MainActivity$PendingUpdate;)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 984
    :cond_6
    iget-object p1, p1, Llocal/p4can/bluetooth/MainActivity$PendingUpdate;->update:Llocal/p4can/bluetooth/PageVerify$Update;

    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/MainActivity;->rememberInterface(Llocal/p4can/bluetooth/PageVerify$Update;)V

    .line 985
    iput-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->pendingUpdate:Llocal/p4can/bluetooth/MainActivity$PendingUpdate;

    .line 986
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->currentInterface()Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    :cond_7
    const-string v0, "POST /native/ui-update/ignore"

    .line 989
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "ignoredInterfaceVersion"

    if-eqz v0, :cond_9

    .line 990
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->pendingUpdate:Llocal/p4can/bluetooth/MainActivity$PendingUpdate;

    if-eqz p1, :cond_8

    .line 991
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p2, p0, Llocal/p4can/bluetooth/MainActivity;->pendingUpdate:Llocal/p4can/bluetooth/MainActivity$PendingUpdate;

    iget-object p2, p2, Llocal/p4can/bluetooth/MainActivity$PendingUpdate;->update:Llocal/p4can/bluetooth/PageVerify$Update;

    iget p2, p2, Llocal/p4can/bluetooth/PageVerify$Update;->version:I

    invoke-interface {p1, v2, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 993
    :cond_8
    iput-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->pendingUpdate:Llocal/p4can/bluetooth/MainActivity$PendingUpdate;

    .line 994
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->currentInterface()Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    :cond_9
    const-string v0, "POST /native/ui-update/reset"

    .line 997
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 998
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->storedInterfaceFile:Ljava/io/File;

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_a

    .line 999
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->storedInterfaceFile:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p1

    if-nez p1, :cond_a

    const-string p1, "\u65e0\u6cd5\u79fb\u9664\u9875\u9762\u5305"

    .line 1000
    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    .line 1004
    :cond_a
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->cancelInterfaceTimeout()V

    .line 1005
    iput-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->trial:Llocal/p4can/bluetooth/MainActivity$PendingUpdate;

    .line 1006
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "interfaceVersion"

    .line 1007
    invoke-interface {p1, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "interfaceLogTitle"

    .line 1008
    invoke-interface {p1, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "interfaceCompactLink"

    .line 1009
    invoke-interface {p1, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 1010
    invoke-interface {p1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 1011
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1012
    iput-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->pendingUpdate:Llocal/p4can/bluetooth/MainActivity$PendingUpdate;

    .line 1013
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->currentInterface()Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    const-string p1, "staged"

    .line 1014
    iget-object p2, p0, Llocal/p4can/bluetooth/MainActivity;->currentPageTag:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b

    const-string p1, "confirmed"

    iget-object p2, p0, Llocal/p4can/bluetooth/MainActivity;->currentPageTag:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    :cond_b
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->builtinHtml:[B

    if-eqz p1, :cond_c

    .line 1015
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->main:Landroid/os/Handler;

    new-instance p2, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda17;

    invoke-direct {p2, p0}, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda17;-><init>(Llocal/p4can/bluetooth/MainActivity;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_c
    return-void

    :cond_d
    const-string v0, "GET /native/ui-update/check"

    .line 1019
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    const-string v0, "GET /native/ui-update/check-manual"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_e

    goto :goto_1

    :cond_e
    const-string p1, "\u4e0d\u652f\u6301\u7684\u754c\u9762\u66f4\u65b0\u64cd\u4f5c"

    .line 1023
    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    .line 1020
    :cond_f
    :goto_1
    invoke-direct {p0, p1, p3}, Llocal/p4can/bluetooth/MainActivity;->fetchInterfaceUpdate(Ljava/lang/String;Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V

    return-void
.end method

.method private handleOpenUrl(Ljava/lang/String;Ljava/lang/String;Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V
    .locals 5

    if-nez p2, :cond_0

    const-string p2, ""

    goto :goto_0

    .line 609
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    :goto_0
    const/4 v0, 0x0

    .line 612
    :try_start_0
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 613
    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v2

    const-string v3, "https"

    .line 614
    invoke-virtual {v1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "github.com"

    .line 615
    invoke-virtual {v1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 616
    invoke-virtual {v1}, Landroid/net/Uri;->getUserInfo()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1

    .line 617
    invoke-virtual {v1}, Landroid/net/Uri;->getPort()I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_1

    .line 618
    invoke-virtual {v1}, Landroid/net/Uri;->getEncodedAuthority()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    if-eqz v2, :cond_1

    const-string v1, "/baicyber/P4can-No-Reboot"

    .line 619
    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_1

    const/4 v0, 0x1

    :catch_0
    :cond_1
    const-string v1, "POST"

    .line 621
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    if-nez v0, :cond_2

    goto :goto_2

    .line 625
    :cond_2
    invoke-direct {p0, p2}, Llocal/p4can/bluetooth/MainActivity;->openExternal(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-static {}, Llocal/p4can/bluetooth/MainActivity;->ok()Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    goto :goto_1

    :cond_3
    const-string p1, "\u65e0\u6cd5\u6253\u5f00\u6d4f\u89c8\u5668"

    .line 626
    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    :goto_1
    return-void

    :cond_4
    :goto_2
    const-string p1, "\u94fe\u63a5\u65e0\u6548"

    .line 622
    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p3, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void
.end method

.method private injectShim([BLjava/lang/String;)[B
    .locals 3

    .line 459
    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 460
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "<script>window.p4InitialAppearance="

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ";(function(){var seq=0,pending={};window.__p4Resolve=function(id,err,data){var p=pending[id];if(!p)return;delete pending[id];if(err){p.reject(new Error(err));}else{try{p.resolve(JSON.parse(data));}catch(e){p.reject(new Error(\'\u65e0\u6548\u7684\u54cd\u5e94\'));}}};window.webkit=window.webkit||{};window.webkit.messageHandlers=window.webkit.messageHandlers||{};window.webkit.messageHandlers.p4={postMessage:function(message){return new Promise(function(resolve,reject){var id=++seq;pending[id]={resolve:resolve,reject:reject};try{window.__p4Native.postMessage(id,JSON.stringify(message||{}));}catch(e){delete pending[id];reject(e);}});}};})();(function(){var okCq=false,okInset=false;try{okCq=!!(window.CSS&&CSS.supports&&CSS.supports(\'width\',\'1cqw\'));}catch(e){}try{okInset=!!(window.CSS&&CSS.supports&&CSS.supports(\'inset\',\'0\'));}catch(e){}if(okCq&&okInset)return;function expandInset(t){return t.replace(/inset:([^;}]+)/g,function(m,vals){var a=vals.trim().split(\' \').filter(function(x){return !!x;});if(!a.length)return m;var tp=a[0],rt=a.length>1?a[1]:a[0],bt=a.length>2?a[2]:a[0],lf=a.length>3?a[3]:(a.length>1?a[1]:a[0]);return \'top:\'+tp+\';right:\'+rt+\';bottom:\'+bt+\';left:\'+lf+\';\';});}var done=new WeakSet();function fix(st){if(!st||done.has(st))return;var t=st.textContent||\'\';var needCq=!okCq&&(t.indexOf(\'cqw\')>=0||t.indexOf(\'cqh\')>=0||t.indexOf(\'@container\')>=0);var needInset=!okInset&&t.indexOf(\'inset:\')>=0;if(!needCq&&!needInset)return;done.add(st);if(needCq)t=t.replace(/cqw/g,\'vw\').replace(/cqh/g,\'vh\').replace(/@container/g,\'@media\');if(needInset)t=expandInset(t);st.textContent=t;}function fixAll(root){if(!root||!root.querySelectorAll)return;var ss=root.querySelectorAll(\'style\');for(var i=0;i<ss.length;i++)fix(ss[i]);}try{new MutationObserver(function(ms){for(var i=0;i<ms.length;i++){var n=ms[i].target;if(n&&n.nodeType===1&&n.tagName===\'STYLE\')fix(n);var add=ms[i].addedNodes;for(var j=0;j<add.length;j++){var a=add[j];if(a&&a.nodeType===1){if(a.tagName===\'STYLE\')fix(a);fixAll(a);}}}}).observe(document,{childList:true,subtree:true,characterData:true});}catch(e){}fixAll(document);function watchShadow(sr){if(!sr||sr.__p4CqWatch)return;sr.__p4CqWatch=1;fixAll(sr);try{new MutationObserver(function(){fixAll(sr);}).observe(sr,{childList:true,subtree:true,characterData:true});}catch(e){}}var orig=Element.prototype.attachShadow;Element.prototype.attachShadow=function(){var sr=orig.apply(this,arguments);watchShadow(sr);return sr;};try{var els=document.querySelectorAll(\'*\');for(var i=0;i<els.length;i++)if(els[i].shadowRoot)watchShadow(els[i].shadowRoot);}catch(e){}})();</script>"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "<head>"

    .line 463
    invoke-virtual {v0, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    const/4 v1, 0x0

    if-ltz p2, :cond_0

    .line 465
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 p2, p2, 0x6

    invoke-virtual {v0, v1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 467
    :cond_0
    sget-object p2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    const-string v2, "<html"

    invoke-virtual {p2, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    if-ltz p2, :cond_1

    const/16 v2, 0x3e

    .line 468
    invoke-virtual {v0, v2, p2}, Ljava/lang/String;->indexOf(II)I

    move-result p2

    goto :goto_0

    :cond_1
    const/4 p2, -0x1

    :goto_0
    if-ltz p2, :cond_2

    .line 469
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {v0, v1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 470
    :cond_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 472
    :goto_1
    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    return-object p1
.end method

.method static synthetic lambda$beginMatchedFirmwareUpdate$18(Llocal/p4can/bluetooth/MainActivity$BridgeReply;Lorg/json/JSONObject;)V
    .locals 0

    .line 1425
    invoke-interface {p0, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic lambda$finishFirmwareDownload$13(Llocal/p4can/bluetooth/MainActivity$BridgeReply;Lorg/json/JSONObject;)V
    .locals 0

    .line 1336
    invoke-interface {p0, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic lambda$finishFirmwareDownload$15(Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V
    .locals 1

    .line 1337
    invoke-static {}, Llocal/p4can/bluetooth/MainActivity;->cancelledObj()Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {p0, v0}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic lambda$handleBridge$0(Llocal/p4can/bluetooth/MainActivity$ReplyImpl;Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    if-eqz p2, :cond_0

    .line 553
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p2}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p0, p1}, Llocal/p4can/bluetooth/MainActivity$ReplyImpl;->resolve(Lorg/json/JSONObject;)V

    goto :goto_0

    .line 554
    :cond_0
    invoke-virtual {p0, p1}, Llocal/p4can/bluetooth/MainActivity$ReplyImpl;->resolve(Lorg/json/JSONObject;)V

    :goto_0
    return-void
.end method

.method static synthetic lambda$onActivityResult$17(Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V
    .locals 1

    .line 1407
    invoke-static {}, Llocal/p4can/bluetooth/MainActivity;->cancelledObj()Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {p0, v0}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic lambda$showAlertDialog$1(Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 0

    if-eqz p0, :cond_0

    .line 862
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$showAlertDialog$2(Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 0

    if-eqz p0, :cond_0

    .line 865
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method private loadConfirmedInterfacePage()V
    .locals 3

    .line 901
    :try_start_0
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->storedInterfaceFile:Ljava/io/File;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 902
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->storedInterfaceFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v0

    .line 903
    invoke-static {v0}, Llocal/p4can/bluetooth/PageVerify;->verify([B)Llocal/p4can/bluetooth/PageVerify$Update;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 904
    iget-object v1, v0, Llocal/p4can/bluetooth/PageVerify$Update;->html:[B

    if-eqz v1, :cond_0

    iget-object v1, v0, Llocal/p4can/bluetooth/PageVerify$Update;->minShell:Ljava/lang/Integer;

    if-eqz v1, :cond_0

    iget-object v1, v0, Llocal/p4can/bluetooth/PageVerify$Update;->minShell:Ljava/lang/Integer;

    .line 905
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget v2, p0, Llocal/p4can/bluetooth/MainActivity;->interfaceShell:I

    if-gt v1, v2, :cond_0

    iget-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->confirmedInterfaceFile:Ljava/io/File;

    iget-object v2, v0, Llocal/p4can/bluetooth/PageVerify$Update;->html:[B

    invoke-static {v1, v2}, Llocal/p4can/bluetooth/MainActivity;->writeAtomic(Ljava/io/File;[B)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 906
    invoke-direct {p0, v0}, Llocal/p4can/bluetooth/MainActivity;->rememberInterface(Llocal/p4can/bluetooth/PageVerify$Update;)V

    .line 907
    iget-object v0, v0, Llocal/p4can/bluetooth/PageVerify$Update;->html:[B

    const-string v1, "confirmed"

    invoke-direct {p0, v0, v1}, Llocal/p4can/bluetooth/MainActivity;->loadRawPage([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 912
    :catch_0
    :cond_0
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->builtinHtml:[B

    if-eqz v0, :cond_1

    const-string v1, "builtin"

    invoke-direct {p0, v0, v1}, Llocal/p4can/bluetooth/MainActivity;->loadRawPage([BLjava/lang/String;)V

    :cond_1
    return-void
.end method

.method private loadRawPage([BLjava/lang/String;)V
    .locals 0

    .line 476
    iput-object p2, p0, Llocal/p4can/bluetooth/MainActivity;->currentPageTag:Ljava/lang/String;

    .line 477
    iget-object p2, p0, Llocal/p4can/bluetooth/MainActivity;->appearance:Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Llocal/p4can/bluetooth/MainActivity;->injectShim([BLjava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->servedHtml:[B

    .line 478
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz p1, :cond_0

    const-string p2, "https://p4.local/index.html"

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private modalVisible()Z
    .locals 1

    .line 851
    iget v0, p0, Llocal/p4can/bluetooth/MainActivity;->modalCount:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static ok()Lorg/json/JSONObject;
    .locals 3

    .line 1500
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "ok"

    const/4 v2, 0x1

    .line 1501
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object v0
.end method

.method private openExternal(Ljava/lang/String;)Z
    .locals 2

    .line 631
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 p1, 0x10000000

    .line 632
    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 633
    invoke-virtual {p0, v0}, Llocal/p4can/bluetooth/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    const/4 p1, 0x0

    return p1
.end method

.method private static readAllBytes(Ljava/io/InputStream;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1469
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x4000

    new-array v1, v1, [B

    .line 1472
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 1473
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private readAsset(Ljava/lang/String;)[B
    .locals 1

    .line 482
    :try_start_0
    invoke-virtual {p0}, Llocal/p4can/bluetooth/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 483
    :try_start_1
    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->readAllBytes(Ljava/io/InputStream;)[B

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_0

    .line 484
    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :cond_0
    return-object v0

    :catchall_0
    move-exception v0

    if-eqz p1, :cond_1

    .line 482
    :try_start_3
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private readShellVersion()I
    .locals 4

    const/4 v0, 0x0

    .line 267
    :try_start_0
    invoke-virtual {p0}, Llocal/p4can/bluetooth/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Llocal/p4can/bluetooth/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 268
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1c

    if-lt v2, v3, :cond_0

    invoke-virtual {v1}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    iget v0, v1, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    int-to-long v0, v0

    :goto_0
    long-to-int v0, v0

    :catch_0
    return v0
.end method

.method private rebuildWebView()V
    .locals 2

    .line 448
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 450
    :try_start_0
    iget-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 451
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x0

    .line 453
    iput-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->web:Landroid/webkit/WebView;

    .line 455
    :cond_0
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->buildWebView()V

    return-void
.end method

.method private recoverInterfacePage()V
    .locals 2

    .line 928
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->trial:Llocal/p4can/bluetooth/MainActivity$PendingUpdate;

    if-eqz v0, :cond_1

    const-string v0, "staged"

    iget-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->currentPageTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 929
    :cond_0
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->cancelInterfaceTimeout()V

    const/4 v0, 0x0

    .line 930
    iput-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->trial:Llocal/p4can/bluetooth/MainActivity$PendingUpdate;

    .line 931
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->loadConfirmedInterfacePage()V

    :cond_1
    :goto_0
    return-void
.end method

.method private rejectJs(ILjava/lang/String;)V
    .locals 2

    if-nez p2, :cond_0

    const-string p2, ""

    .line 505
    :cond_0
    invoke-static {p2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Llocal/p4can/bluetooth/MainActivity;->escapeJs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 506
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "(function(){try{if(window.__p4Resolve)window.__p4Resolve("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ",null);}catch(e){}})();"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/MainActivity;->runJs(Ljava/lang/String;)V

    return-void
.end method

.method private rememberInterface(Llocal/p4can/bluetooth/PageVerify$Update;)V
    .locals 3

    .line 885
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "interfaceVersion"

    iget v2, p1, Llocal/p4can/bluetooth/PageVerify$Update;->version:I

    .line 886
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "interfaceLogTitle"

    iget-object v2, p1, Llocal/p4can/bluetooth/PageVerify$Update;->logTitle:Ljava/lang/String;

    .line 887
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "interfaceCompactLink"

    iget-boolean p1, p1, Llocal/p4can/bluetooth/PageVerify$Update;->compactLink:Z

    .line 888
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 889
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private requestBlePermissionsIfNeeded()V
    .locals 3

    .line 1445
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1446
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v1, v2, :cond_1

    const-string v1, "android.permission.BLUETOOTH_SCAN"

    .line 1447
    invoke-virtual {p0, v1}, Llocal/p4can/bluetooth/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_0

    .line 1448
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    const-string v1, "android.permission.BLUETOOTH_CONNECT"

    .line 1450
    invoke-virtual {p0, v1}, Llocal/p4can/bluetooth/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_2

    .line 1451
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    .line 1453
    invoke-virtual {p0, v1}, Llocal/p4can/bluetooth/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_2

    .line 1454
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1456
    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const/16 v1, 0x3e9

    invoke-virtual {p0, v0, v1}, Llocal/p4can/bluetooth/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    :cond_3
    return-void
.end method

.method private resolveJs(ILorg/json/JSONObject;)V
    .locals 2

    if-nez p2, :cond_0

    const-string p2, "{}"

    goto :goto_0

    .line 500
    :cond_0
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Llocal/p4can/bluetooth/MainActivity;->escapeJs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 501
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "(function(){try{if(window.__p4Resolve)window.__p4Resolve("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ",null,"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ");}catch(e){}})();"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/MainActivity;->runJs(Ljava/lang/String;)V

    return-void
.end method

.method private runJs(Ljava/lang/String;)V
    .locals 2

    .line 514
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Llocal/p4can/bluetooth/MainActivity;->finishingDestroy:Z

    if-nez v1, :cond_0

    const/4 v1, 0x0

    .line 515
    :try_start_0
    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method private showAlertDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 1

    .line 855
    invoke-virtual {p0}, Llocal/p4can/bluetooth/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_4

    iget-boolean v0, p0, Llocal/p4can/bluetooth/MainActivity;->finishingDestroy:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 856
    :cond_0
    iget v0, p0, Llocal/p4can/bluetooth/MainActivity;->modalCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Llocal/p4can/bluetooth/MainActivity;->modalCount:I

    .line 857
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    if-eqz p1, :cond_1

    .line 858
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 859
    :cond_1
    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const/4 p1, 0x0

    .line 860
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    if-eqz p3, :cond_2

    .line 862
    new-instance p1, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {p1, p4}, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda3;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p3, p1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    :cond_2
    if-eqz p5, :cond_3

    .line 865
    new-instance p1, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {p1, p6}, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda4;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p5, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 867
    :cond_3
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 868
    new-instance p2, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {p2, p0}, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda5;-><init>(Llocal/p4can/bluetooth/MainActivity;)V

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 869
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    :cond_4
    :goto_0
    return-void
.end method

.method private startFirmwareDownload(Ljava/net/URL;Ljava/lang/String;ILlocal/p4can/bluetooth/MainActivity$BridgeReply;)V
    .locals 2

    .line 1278
    iput-object p4, p0, Llocal/p4can/bluetooth/MainActivity;->downloadReply:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

    .line 1279
    iput-object p2, p0, Llocal/p4can/bluetooth/MainActivity;->downloadName:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 1280
    iput-wide v0, p0, Llocal/p4can/bluetooth/MainActivity;->downloadReceived:J

    int-to-long p2, p3

    .line 1281
    iput-wide p2, p0, Llocal/p4can/bluetooth/MainActivity;->downloadTotal:J

    const/4 p2, 0x1

    .line 1282
    iput-boolean p2, p0, Llocal/p4can/bluetooth/MainActivity;->downloading:Z

    .line 1283
    new-instance p2, Ljava/lang/Thread;

    new-instance p3, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda11;

    invoke-direct {p3, p0, p1}, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda11;-><init>(Llocal/p4can/bluetooth/MainActivity;Ljava/net/URL;)V

    const-string p1, "p4-ota-download"

    invoke-direct {p2, p3, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1316
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private startInterfacePage(Llocal/p4can/bluetooth/PageVerify$Update;[B)Z
    .locals 3

    .line 916
    iget-object v0, p1, Llocal/p4can/bluetooth/PageVerify$Update;->html:[B

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p1, Llocal/p4can/bluetooth/PageVerify$Update;->minShell:Ljava/lang/Integer;

    if-eqz v0, :cond_2

    iget-object v0, p1, Llocal/p4can/bluetooth/PageVerify$Update;->minShell:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget v2, p0, Llocal/p4can/bluetooth/MainActivity;->interfaceShell:I

    if-le v0, v2, :cond_0

    goto :goto_0

    .line 917
    :cond_0
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->stagedInterfaceFile:Ljava/io/File;

    iget-object v2, p1, Llocal/p4can/bluetooth/PageVerify$Update;->html:[B

    invoke-static {v0, v2}, Llocal/p4can/bluetooth/MainActivity;->writeAtomic(Ljava/io/File;[B)Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 918
    :cond_1
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->cancelInterfaceTimeout()V

    .line 919
    new-instance v0, Llocal/p4can/bluetooth/MainActivity$PendingUpdate;

    invoke-direct {v0, p1, p2}, Llocal/p4can/bluetooth/MainActivity$PendingUpdate;-><init>(Llocal/p4can/bluetooth/PageVerify$Update;[B)V

    iput-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->trial:Llocal/p4can/bluetooth/MainActivity$PendingUpdate;

    .line 920
    new-instance p2, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda1;-><init>(Llocal/p4can/bluetooth/MainActivity;)V

    .line 921
    iput-object p2, p0, Llocal/p4can/bluetooth/MainActivity;->interfaceTimeout:Ljava/lang/Runnable;

    .line 922
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->main:Landroid/os/Handler;

    const-wide/16 v1, 0x2710

    invoke-virtual {v0, p2, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 923
    iget-object p1, p1, Llocal/p4can/bluetooth/PageVerify$Update;->html:[B

    const-string p2, "staged"

    invoke-direct {p0, p1, p2}, Llocal/p4can/bluetooth/MainActivity;->loadRawPage([BLjava/lang/String;)V

    const/4 p1, 0x1

    return p1

    :cond_2
    :goto_0
    return v1
.end method

.method private static writeAtomic(Ljava/io/File;[B)Z
    .locals 6

    const/4 v0, 0x0

    .line 1478
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1479
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-nez v2, :cond_0

    return v0

    .line 1480
    :cond_0
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".tmp"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1481
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 1482
    :try_start_1
    invoke-virtual {v1, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 1483
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/FileDescriptor;->sync()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1484
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    const/4 p1, 0x1

    .line 1486
    :try_start_3
    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/nio/file/CopyOption;

    sget-object v5, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v5, v4, v0

    sget-object v5, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    aput-object v5, v4, p1

    invoke-static {v1, v3, v4}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_0

    .line 1489
    :catch_0
    :try_start_4
    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    new-array v2, p1, [Ljava/nio/file/CopyOption;

    sget-object v3, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v3, v2, v0

    invoke-static {v1, p0, v2}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    :goto_0
    return p1

    :catchall_0
    move-exception p0

    .line 1481
    :try_start_5
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_6
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    :catch_1
    return v0
.end method


# virtual methods
.method synthetic lambda$beginMatchedFirmwareUpdate$19$local-p4can-bluetooth-MainActivity(Ljava/lang/String;Llocal/p4can/bluetooth/MainActivity$BridgeReply;[BLorg/json/JSONObject;)V
    .locals 2

    .line 0
    const-string v0, "target"

    const/4 v1, 0x0

    .line 1413
    invoke-virtual {p4, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    if-eqz p1, :cond_0

    .line 1414
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->link:Llocal/p4can/bluetooth/P4Link;

    invoke-virtual {v0}, Llocal/p4can/bluetooth/P4Link;->otaPeerIdentifier()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    if-eqz p4, :cond_0

    sget-object p1, Llocal/p4can/bluetooth/MainActivity;->OTA_TARGETS:Ljava/util/Set;

    .line 1415
    invoke-interface {p1, p4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    const-string p1, "\u65e0\u6cd5\u8bc6\u522b\u5f53\u524d\u677f\u578b\uff0c\u5df2\u963b\u6b62\u5347\u7ea7"

    .line 1417
    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p2, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    .line 1420
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "P4-OTA-TARGET:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ";"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 1421
    invoke-static {p3, p1}, Llocal/p4can/bluetooth/MainActivity;->containsBytes([B[B)Z

    move-result p1

    if-nez p1, :cond_2

    .line 1422
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "\u56fa\u4ef6\u76ee\u6807\u4e0e\u5f53\u524d\u677f\u578b\u4e0d\u5339\u914d\uff1a"

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p2, p1}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    .line 1425
    :cond_2
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->link:Llocal/p4can/bluetooth/P4Link;

    new-instance p4, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda10;

    invoke-direct {p4, p2}, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda10;-><init>(Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V

    invoke-virtual {p1, p3, p4}, Llocal/p4can/bluetooth/P4Link;->beginUpdate([BLlocal/p4can/bluetooth/P4Link$Reply;)V

    return-void
.end method

.method synthetic lambda$checkLatestFirmware$8$local-p4can-bluetooth-MainActivity(Lorg/json/JSONObject;Llocal/p4can/bluetooth/MainActivity$JsonCb;)V
    .locals 18

    .line 0
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "otaSize"

    const-string v4, "otaName"

    const-string v5, "ota"

    const-string v6, "url"

    const-string v7, "tag"

    const-string v8, ""

    const/4 v9, 0x0

    .line 1214
    iput-boolean v9, v0, Llocal/p4can/bluetooth/MainActivity;->firmwareCheckPending:Z

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-eqz v1, :cond_0

    .line 1217
    :try_start_0
    new-instance v12, Lorg/json/JSONObject;

    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v12, v13}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v13, "fetchedAt"

    .line 1218
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    long-to-double v14, v14

    const-wide v16, 0x408f400000000000L    # 1000.0

    div-double v14, v14, v16

    invoke-virtual {v12, v13, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 1219
    iget-object v13, v0, Llocal/p4can/bluetooth/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v13}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v13

    const-string v14, "latestFirmwareRelease"

    invoke-virtual {v12}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v13, v14, v12}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v12

    invoke-interface {v12}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1221
    :catch_0
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    :try_start_1
    const-string v13, "ok"

    .line 1223
    invoke-virtual {v12, v13, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1224
    invoke-virtual {v1, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v12, v7, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1225
    invoke-virtual {v1, v6, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v12, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1226
    invoke-virtual {v1, v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v12, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1227
    invoke-virtual {v1, v4, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v12, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1228
    invoke-virtual {v1, v3, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v12, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 1230
    :catch_1
    invoke-interface {v2, v12, v11}, Llocal/p4can/bluetooth/MainActivity$JsonCb;->on(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void

    .line 1233
    :cond_0
    invoke-direct/range {p0 .. p0}, Llocal/p4can/bluetooth/MainActivity;->firmwareCacheObject()Lorg/json/JSONObject;

    move-result-object v1

    invoke-direct {v0, v1}, Llocal/p4can/bluetooth/MainActivity;->cachedFirmwarePayload(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_1

    :try_start_2
    const-string v3, "stale"

    .line 1235
    invoke-virtual {v1, v3, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 1236
    :catch_2
    invoke-interface {v2, v1, v11}, Llocal/p4can/bluetooth/MainActivity$JsonCb;->on(Lorg/json/JSONObject;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string v1, "\u65e0\u6cd5\u8bfb\u53d6\u6700\u65b0\u56fa\u4ef6\u7248\u672c"

    .line 1238
    invoke-interface {v2, v11, v1}, Llocal/p4can/bluetooth/MainActivity$JsonCb;->on(Lorg/json/JSONObject;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$checkLatestFirmware$9$local-p4can-bluetooth-MainActivity(Llocal/p4can/bluetooth/MainActivity$JsonCb;)V
    .locals 13

    .line 0
    const-string v0, ""

    const/4 v1, 0x0

    .line 1177
    :try_start_0
    new-instance v2, Ljava/net/URL;

    const-string v3, "https://api.github.com/repos/baicyber/P4can-No-Reboot/releases/latest"

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    const/16 v3, 0x2ee0

    .line 1178
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1179
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v3, 0x0

    .line 1180
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    const-string v4, "Accept"

    const-string v5, "application/vnd.github+json"

    .line 1181
    invoke-virtual {v2, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "User-Agent"

    const-string v5, "P4-CAN-Android"

    .line 1182
    invoke-virtual {v2, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1183
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    const/16 v5, 0xc8

    if-ne v4, v5, :cond_8

    .line 1185
    new-instance v4, Lorg/json/JSONObject;

    new-instance v5, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v6

    invoke-static {v6}, Llocal/p4can/bluetooth/MainActivity;->readAllBytes(Ljava/io/InputStream;)[B

    move-result-object v6

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v6, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v5, "tag_name"

    .line 1186
    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "html_url"

    .line 1187
    invoke-virtual {v4, v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1188
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_8

    const-string v7, "https://github.com/"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_8

    const-string v7, "assets"

    .line 1189
    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v7, "name"

    move-object v9, v1

    if-eqz v4, :cond_4

    move v8, v3

    .line 1192
    :goto_0
    :try_start_1
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v8, v10, :cond_4

    .line 1193
    invoke-virtual {v4, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    if-nez v10, :cond_0

    goto :goto_1

    .line 1195
    :cond_0
    invoke-virtual {v10, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v12, "-ota.bin"

    .line 1196
    invoke-virtual {v11, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_1

    goto :goto_1

    :cond_1
    if-nez v9, :cond_2

    move-object v9, v10

    :cond_2
    const-string v12, "rev3-32m"

    .line 1198
    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_3

    move-object v9, v10

    goto :goto_2

    :cond_3
    :goto_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 1201
    :cond_4
    :goto_2
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "tag"

    .line 1202
    invoke-virtual {v4, v8, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "url"

    .line 1203
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "ota"

    if-eqz v9, :cond_5

    const-string v6, "browser_download_url"

    .line 1204
    invoke-virtual {v9, v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_3

    :cond_5
    move-object v6, v0

    :goto_3
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "otaName"

    if-eqz v9, :cond_6

    .line 1205
    invoke-virtual {v9, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_6
    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "otaSize"

    if-eqz v9, :cond_7

    const-string v5, "size"

    .line 1206
    invoke-virtual {v9, v5, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    :cond_7
    invoke-virtual {v4, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-object v1, v4

    .line 1210
    :cond_8
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 1213
    :catch_0
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->main:Landroid/os/Handler;

    new-instance v2, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0, v1, p1}, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda9;-><init>(Llocal/p4can/bluetooth/MainActivity;Lorg/json/JSONObject;Llocal/p4can/bluetooth/MainActivity$JsonCb;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$downloadFirmware$10$local-p4can-bluetooth-MainActivity(Llocal/p4can/bluetooth/MainActivity$BridgeReply;Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 8

    .line 0
    if-eqz p3, :cond_0

    .line 1250
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p3}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-interface {p1, p2}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    :cond_0
    if-nez p2, :cond_1

    const-string p2, "\u65e0\u6cd5\u8bfb\u53d6\u6700\u65b0\u56fa\u4ef6\u7248\u672c"

    .line 1251
    invoke-static {p2}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-interface {p1, p2}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    :cond_1
    const-string p3, "stale"

    const/4 v0, 0x0

    .line 1252
    invoke-virtual {p2, p3, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p3

    const-string v1, "\u6ca1\u6709\u53ef\u4e0b\u8f7d\u7684\u56fa\u4ef6\u5305"

    if-eqz p3, :cond_2

    invoke-static {v1}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-interface {p1, p2}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    :cond_2
    const-string p3, "ota"

    const-string v2, ""

    .line 1253
    invoke-virtual {p2, p3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const/4 v3, 0x1

    .line 1257
    :try_start_0
    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, p3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 1258
    invoke-virtual {v4}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p3

    .line 1259
    invoke-virtual {v4}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v5

    const-string v6, "https"

    .line 1260
    invoke-virtual {v4}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    const-string v6, "github.com"

    .line 1261
    invoke-virtual {v6, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, "objects.githubusercontent.com"

    invoke-virtual {v6, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_4

    :cond_3
    if-eqz v5, :cond_4

    const-string p3, "/baicyber/P4can-No-Reboot/releases/download/"

    .line 1262
    invoke-virtual {v5, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p3, :cond_4

    move p3, v3

    goto :goto_0

    :catch_0
    const/4 v4, 0x0

    :cond_4
    move p3, v0

    :goto_0
    if-eqz p3, :cond_7

    if-nez v4, :cond_5

    goto :goto_1

    :cond_5
    const-string p3, "otaName"

    .line 1266
    invoke-virtual {p2, p3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 1267
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 1268
    invoke-virtual {v4}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object p3

    const/16 v1, 0x2f

    .line 1269
    invoke-virtual {p3, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    if-ltz v1, :cond_6

    add-int/2addr v1, v3

    .line 1270
    invoke-virtual {p3, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p3

    :cond_6
    const-string v1, "otaSize"

    .line 1272
    invoke-virtual {p2, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    invoke-direct {p0, v4, p3, p2, p1}, Llocal/p4can/bluetooth/MainActivity;->startFirmwareDownload(Ljava/net/URL;Ljava/lang/String;ILlocal/p4can/bluetooth/MainActivity$BridgeReply;)V

    return-void

    .line 1265
    :cond_7
    :goto_1
    invoke-static {v1}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-interface {p1, p2}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$fetchInterfaceUpdate$6$local-p4can-bluetooth-MainActivity(Llocal/p4can/bluetooth/MainActivity$BridgeReply;Ljava/lang/String;[BLjava/lang/String;)V
    .locals 6

    .line 1103
    iget-boolean v0, p0, Llocal/p4can/bluetooth/MainActivity;->finishingDestroy:Z

    if-eqz v0, :cond_0

    const-string p2, "\u9875\u9762\u5df2\u5173\u95ed"

    invoke-interface {p1, p2}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->reject(Ljava/lang/String;)V

    return-void

    :cond_0
    if-eqz p2, :cond_1

    .line 1104
    invoke-static {p2}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-interface {p1, p2}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    :cond_1
    const/4 p2, 0x0

    if-eqz p3, :cond_2

    .line 1105
    invoke-static {p3}, Llocal/p4can/bluetooth/PageVerify;->verify([B)Llocal/p4can/bluetooth/PageVerify$Update;

    move-result-object v0

    goto :goto_0

    :cond_2
    move-object v0, p2

    :goto_0
    if-nez v0, :cond_3

    const-string p2, "\u754c\u9762\u66f4\u65b0\u8d44\u6e90\u65e0\u6cd5\u9a8c\u8bc1"

    .line 1106
    invoke-static {p2}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-interface {p1, p2}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    .line 1107
    :cond_3
    iget-object v1, v0, Llocal/p4can/bluetooth/PageVerify$Update;->minShell:Ljava/lang/Integer;

    if-eqz v1, :cond_4

    iget-object v1, v0, Llocal/p4can/bluetooth/PageVerify$Update;->minShell:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget v2, p0, Llocal/p4can/bluetooth/MainActivity;->interfaceShell:I

    if-le v1, v2, :cond_4

    const-string p2, "\u9700\u8981\u5148\u5b89\u88c5\u652f\u6301\u8be5\u9875\u9762\u5305\u7684\u65b0\u7248 App"

    .line 1108
    invoke-static {p2}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-interface {p1, p2}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    .line 1111
    :cond_4
    iget-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "interfaceVersion"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 1112
    iget-object v2, p0, Llocal/p4can/bluetooth/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "ignoredInterfaceVersion"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    const-string v4, "check-manual"

    .line 1113
    invoke-virtual {p4, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p4

    .line 1114
    iget v4, v0, Llocal/p4can/bluetooth/PageVerify$Update;->version:I

    const/4 v5, 0x1

    if-le v4, v1, :cond_6

    if-nez p4, :cond_5

    iget p4, v0, Llocal/p4can/bluetooth/PageVerify$Update;->version:I

    if-le p4, v2, :cond_6

    :cond_5
    move p4, v5

    goto :goto_1

    :cond_6
    move p4, v3

    :goto_1
    if-eqz p4, :cond_7

    .line 1115
    new-instance p2, Llocal/p4can/bluetooth/MainActivity$PendingUpdate;

    invoke-direct {p2, v0, p3}, Llocal/p4can/bluetooth/MainActivity$PendingUpdate;-><init>(Llocal/p4can/bluetooth/PageVerify$Update;[B)V

    :cond_7
    iput-object p2, p0, Llocal/p4can/bluetooth/MainActivity;->pendingUpdate:Llocal/p4can/bluetooth/MainActivity$PendingUpdate;

    .line 1116
    invoke-static {}, Llocal/p4can/bluetooth/MainActivity;->ok()Lorg/json/JSONObject;

    move-result-object p2

    :try_start_0
    const-string p3, "available"

    .line 1118
    invoke-virtual {p2, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string p3, "version"

    .line 1119
    iget p4, v0, Llocal/p4can/bluetooth/PageVerify$Update;->version:I

    invoke-virtual {p2, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p3, "ignored"

    .line 1120
    iget p4, v0, Llocal/p4can/bluetooth/PageVerify$Update;->version:I

    if-ne p4, v2, :cond_8

    iget p4, v0, Llocal/p4can/bluetooth/PageVerify$Update;->version:I

    if-le p4, v1, :cond_8

    move v3, v5

    :cond_8
    invoke-virtual {p2, p3, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1122
    :catch_0
    invoke-interface {p1, p2}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$fetchInterfaceUpdate$7$local-p4can-bluetooth-MainActivity(Llocal/p4can/bluetooth/MainActivity$BridgeReply;Ljava/lang/String;)V
    .locals 8

    .line 0
    const/4 v0, 0x0

    .line 1085
    :try_start_0
    new-instance v1, Ljava/net/URL;

    const-string v2, "https://github.com/baicyber/P4can-No-Reboot/releases/latest/download/p4-ui-update.json"

    invoke-direct {v1, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;

    const/4 v2, 0x1

    .line 1086
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v2, 0x2ee0

    .line 1087
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1088
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v2, 0x0

    .line 1089
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    const-string v2, "Accept"

    const-string v3, "application/json"

    .line 1090
    invoke-virtual {v1, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "Cache-Control"

    const-string v3, "no-cache"

    .line 1091
    invoke-virtual {v1, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1092
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    const/16 v3, 0xc8

    if-ne v2, v3, :cond_0

    .line 1094
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-static {v2}, Llocal/p4can/bluetooth/MainActivity;->readAllBytes(Ljava/io/InputStream;)[B

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    :cond_0
    move-object v2, v0

    .line 1096
    :goto_0
    :try_start_1
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-object v5, v0

    move-object v6, v2

    goto :goto_3

    :catch_0
    move-exception v1

    move-object v0, v2

    goto :goto_1

    :catch_1
    move-exception v1

    .line 1098
    :goto_1
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_1
    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_2
    move-object v6, v0

    move-object v5, v1

    .line 1102
    :goto_3
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->main:Landroid/os/Handler;

    new-instance v1, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda0;

    move-object v2, v1

    move-object v3, p0

    move-object v4, p1

    move-object v7, p2

    invoke-direct/range {v2 .. v7}, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda0;-><init>(Llocal/p4can/bluetooth/MainActivity;Llocal/p4can/bluetooth/MainActivity$BridgeReply;Ljava/lang/String;[BLjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$finishFirmwareDownload$14$local-p4can-bluetooth-MainActivity([BLlocal/p4can/bluetooth/MainActivity$BridgeReply;)V
    .locals 2

    .line 1336
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->link:Llocal/p4can/bluetooth/P4Link;

    new-instance v1, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v1, p2}, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda6;-><init>(Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V

    invoke-virtual {v0, p1, v1}, Llocal/p4can/bluetooth/P4Link;->beginUpdate([BLlocal/p4can/bluetooth/P4Link$Reply;)V

    return-void
.end method

.method synthetic lambda$handleInterfaceUpdate$4$local-p4can-bluetooth-MainActivity(Llocal/p4can/bluetooth/MainActivity$PendingUpdate;)V
    .locals 7

    .line 978
    iget-object v0, p1, Llocal/p4can/bluetooth/MainActivity$PendingUpdate;->update:Llocal/p4can/bluetooth/PageVerify$Update;

    iget-object p1, p1, Llocal/p4can/bluetooth/MainActivity$PendingUpdate;->envelope:[B

    invoke-direct {p0, v0, p1}, Llocal/p4can/bluetooth/MainActivity;->startInterfacePage(Llocal/p4can/bluetooth/PageVerify$Update;[B)Z

    move-result p1

    if-nez p1, :cond_0

    const-string v1, "\u754c\u9762\u66f4\u65b0\u5931\u8d25"

    const-string v2, "\u65e0\u6cd5\u8bfb\u53d6\u9875\u9762\u5305"

    const-string v3, "\u597d"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    .line 979
    invoke-direct/range {v0 .. v6}, Llocal/p4can/bluetooth/MainActivity;->showAlertDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$handleInterfaceUpdate$5$local-p4can-bluetooth-MainActivity()V
    .locals 2

    .line 1015
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->builtinHtml:[B

    const-string v1, "builtin"

    invoke-direct {p0, v0, v1}, Llocal/p4can/bluetooth/MainActivity;->loadRawPage([BLjava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onActivityResult$16$local-p4can-bluetooth-MainActivity([BLlocal/p4can/bluetooth/MainActivity$BridgeReply;)V
    .locals 0

    .line 1406
    invoke-direct {p0, p1, p2}, Llocal/p4can/bluetooth/MainActivity;->beginMatchedFirmwareUpdate([BLlocal/p4can/bluetooth/MainActivity$BridgeReply;)V

    return-void
.end method

.method synthetic lambda$onRequestPermissionsResult$20$local-p4can-bluetooth-MainActivity()V
    .locals 1

    .line 1462
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->link:Llocal/p4can/bluetooth/P4Link;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Llocal/p4can/bluetooth/P4Link;->onHostResume()V

    :cond_0
    return-void
.end method

.method synthetic lambda$showAlertDialog$3$local-p4can-bluetooth-MainActivity(Landroid/content/DialogInterface;)V
    .locals 1

    .line 868
    iget p1, p0, Llocal/p4can/bluetooth/MainActivity;->modalCount:I

    add-int/lit8 p1, p1, -0x1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Llocal/p4can/bluetooth/MainActivity;->modalCount:I

    return-void
.end method

.method synthetic lambda$startFirmwareDownload$11$local-p4can-bluetooth-MainActivity([BLjava/lang/String;)V
    .locals 0

    .line 1315
    invoke-direct {p0, p1, p2}, Llocal/p4can/bluetooth/MainActivity;->finishFirmwareDownload([BLjava/lang/String;)V

    return-void
.end method

.method synthetic lambda$startFirmwareDownload$12$local-p4can-bluetooth-MainActivity(Ljava/net/URL;)V
    .locals 9

    .line 0
    const-string v0, "HTTP "

    .line 1284
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/4 v2, 0x0

    .line 1288
    :try_start_0
    invoke-virtual {p1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/16 v3, 0x7530

    .line 1289
    :try_start_1
    invoke-virtual {p1, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const v3, 0xafc8

    .line 1290
    invoke-virtual {p1, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v3, 0x1

    .line 1291
    invoke-virtual {p1, v3}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const-string v3, "User-Agent"

    const-string v4, "P4-CAN-Android"

    .line 1292
    invoke-virtual {p1, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1293
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    const/16 v4, 0xc8

    if-lt v3, v4, :cond_6

    const/16 v4, 0x12c

    if-ge v3, v4, :cond_6

    .line 1295
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-lez v0, :cond_0

    .line 1296
    iput-wide v3, p0, Llocal/p4can/bluetooth/MainActivity;->downloadTotal:J

    .line 1297
    :cond_0
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    const/16 v3, 0x4000

    :try_start_2
    new-array v3, v3, [B

    .line 1301
    :goto_0
    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_2

    const/4 v7, 0x0

    .line 1302
    invoke-virtual {v1, v3, v7, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    int-to-long v7, v4

    add-long/2addr v5, v7

    .line 1304
    iput-wide v5, p0, Llocal/p4can/bluetooth/MainActivity;->downloadReceived:J

    const-wide/32 v7, 0x1000000

    cmp-long v4, v5, v7

    if-gtz v4, :cond_1

    goto :goto_0

    .line 1305
    :cond_1
    new-instance v3, Ljava/io/IOException;

    const-string v4, "\u56fa\u4ef6\u6587\u4ef6\u8fc7\u5927"

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_2
    if-eqz v0, :cond_3

    .line 1307
    :try_start_3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :cond_3
    if-eqz p1, :cond_4

    .line 1311
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_4
    move-object v0, v2

    goto :goto_4

    :catchall_0
    move-exception v3

    if-eqz v0, :cond_5

    .line 1297
    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_5
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_1
    throw v3

    .line 1294
    :cond_6
    new-instance v4, Ljava/io/IOException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :catch_0
    move-exception v0

    goto :goto_2

    :catchall_2
    move-exception v0

    goto :goto_5

    :catch_1
    move-exception v0

    move-object p1, v2

    .line 1309
    :goto_2
    :try_start_6
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_7

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :goto_3
    if-eqz p1, :cond_8

    .line 1311
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_8
    :goto_4
    if-nez v0, :cond_9

    .line 1313
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    .line 1315
    :cond_9
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->main:Landroid/os/Handler;

    new-instance v1, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0, v2, v0}, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda20;-><init>(Llocal/p4can/bluetooth/MainActivity;[BLjava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :catchall_3
    move-exception v0

    move-object v2, p1

    :goto_5
    if-eqz v2, :cond_a

    .line 1311
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 1312
    :cond_a
    throw v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 9

    const-string v0, "_display_name"

    .line 1358
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v1, 0x7d3

    if-ne p1, v1, :cond_0

    .line 1360
    invoke-direct {p0, p2, p3}, Llocal/p4can/bluetooth/MainActivity;->handleInterfaceImportResult(ILandroid/content/Intent;)V

    return-void

    :cond_0
    const/16 v1, 0x7d2

    if-eq p1, v1, :cond_1

    return-void

    .line 1364
    :cond_1
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->filePickerReply:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

    const/4 v1, 0x0

    .line 1365
    iput-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->filePickerReply:Llocal/p4can/bluetooth/MainActivity$BridgeReply;

    if-nez p1, :cond_2

    return-void

    :cond_2
    const/4 v2, -0x1

    if-ne p2, v2, :cond_11

    if-eqz p3, :cond_11

    .line 1367
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_3

    goto/16 :goto_8

    .line 1371
    :cond_3
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    const/4 p3, 0x0

    const/4 v8, 0x1

    .line 1375
    :try_start_0
    invoke-virtual {p0}, Llocal/p4can/bluetooth/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    new-array v4, v8, [Ljava/lang/String;

    aput-object v0, v4, p3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, p2

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v2, :cond_4

    .line 1376
    :try_start_1
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 1377
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_4

    .line 1378
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    move-object v1, v2

    goto :goto_1

    :cond_4
    move-object v0, v1

    :goto_0
    if-eqz v2, :cond_7

    .line 1382
    :try_start_2
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_4

    goto :goto_2

    :catchall_1
    move-exception p1

    :goto_1
    if-eqz v1, :cond_5

    :try_start_3
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 1383
    :catch_0
    :cond_5
    throw p1

    :catch_1
    move-object v2, v1

    :catch_2
    if-eqz v2, :cond_6

    .line 1382
    :try_start_4
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    :catch_3
    :cond_6
    move-object v0, v1

    :catch_4
    :cond_7
    :goto_2
    if-nez v0, :cond_9

    .line 1385
    invoke-virtual {p2}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_9

    const/16 v0, 0x2f

    .line 1387
    invoke-virtual {v2, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-ltz v0, :cond_8

    add-int/2addr v0, v8

    .line 1388
    invoke-virtual {v2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_8
    move-object v0, v2

    :cond_9
    :goto_3
    if-eqz v0, :cond_10

    .line 1391
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, ".bin"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_a

    goto :goto_7

    .line 1396
    :cond_a
    :try_start_5
    invoke-virtual {p0}, Llocal/p4can/bluetooth/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p2
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    if-eqz p2, :cond_c

    .line 1397
    :try_start_6
    invoke-static {p2}, Llocal/p4can/bluetooth/MainActivity;->readAllBytes(Ljava/io/InputStream;)[B

    move-result-object v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_5

    :catchall_2
    move-exception v2

    if-eqz p2, :cond_b

    .line 1396
    :try_start_7
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p2

    :try_start_8
    invoke-virtual {v2, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b
    :goto_4
    throw v2

    :cond_c
    :goto_5
    if-eqz p2, :cond_d

    .line 1398
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_5

    :catch_5
    :cond_d
    if-eqz v1, :cond_f

    .line 1399
    array-length p2, v1

    const/16 v2, 0x400

    if-lt p2, v2, :cond_f

    array-length p2, v1

    const/high16 v2, 0x800000

    if-gt p2, v2, :cond_f

    aget-byte p2, v1, p3

    and-int/lit16 p2, p2, 0xff

    const/16 p3, 0xe9

    if-eq p2, p3, :cond_e

    goto :goto_6

    :cond_e
    const-string v3, "\u5347\u7ea7 P4-CAN"

    .line 1405
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\n\u786e\u8ba4\u56fa\u4ef6\u578b\u53f7\u6b63\u786e\u3002\u5347\u7ea7\u671f\u95f4\u8bf7\u4fdd\u6301\u4f9b\u7535\u5e76\u7559\u5728 App \u5185\u3002"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "\u5f00\u59cb\u5347\u7ea7"

    new-instance v6, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda12;

    invoke-direct {v6, p0, v1, p1}, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda12;-><init>(Llocal/p4can/bluetooth/MainActivity;[BLlocal/p4can/bluetooth/MainActivity$BridgeReply;)V

    const-string v7, "\u53d6\u6d88"

    new-instance v8, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda13;

    invoke-direct {v8, p1}, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda13;-><init>(Llocal/p4can/bluetooth/MainActivity$BridgeReply;)V

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Llocal/p4can/bluetooth/MainActivity;->showAlertDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    :cond_f
    :goto_6
    const-string p2, "\u6587\u4ef6\u4e0d\u662f\u53d7\u652f\u6301\u7684 ESP OTA \u955c\u50cf"

    .line 1400
    invoke-static {p2}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-interface {p1, p2}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    :cond_10
    :goto_7
    const-string p2, "\u8bf7\u9009\u62e9 OTA .bin \u56fa\u4ef6"

    .line 1392
    invoke-static {p2}, Llocal/p4can/bluetooth/MainActivity;->errObj(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-interface {p1, p2}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void

    .line 1368
    :cond_11
    :goto_8
    invoke-static {}, Llocal/p4can/bluetooth/MainActivity;->cancelledObj()Lorg/json/JSONObject;

    move-result-object p2

    invoke-interface {p1, p2}, Llocal/p4can/bluetooth/MainActivity$BridgeReply;->resolve(Lorg/json/JSONObject;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 258
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 259
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    goto :goto_0

    .line 261
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    :goto_0
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 253
    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 254
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->applyChrome()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 208
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 209
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->main:Landroid/os/Handler;

    const-string p1, "p4can"

    const/4 v0, 0x0

    .line 210
    invoke-virtual {p0, p1, v0}, Llocal/p4can/bluetooth/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "appearanceMode"

    const-string v1, "system"

    .line 211
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "light"

    .line 212
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "dark"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    move-object v1, p1

    .line 213
    :cond_1
    iput-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->appearance:Ljava/lang/String;

    .line 214
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->readShellVersion()I

    move-result p1

    iput p1, p0, Llocal/p4can/bluetooth/MainActivity;->interfaceShell:I

    const-string p1, "index.html"

    .line 215
    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/MainActivity;->readAsset(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->builtinHtml:[B

    .line 216
    new-instance p1, Ljava/io/File;

    invoke-virtual {p0}, Llocal/p4can/bluetooth/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v1, "p4-signed-interface.json"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->storedInterfaceFile:Ljava/io/File;

    .line 217
    new-instance p1, Ljava/io/File;

    invoke-virtual {p0}, Llocal/p4can/bluetooth/MainActivity;->getCacheDir()Ljava/io/File;

    move-result-object v0

    const-string v1, "p4-interface.html"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->stagedInterfaceFile:Ljava/io/File;

    .line 218
    new-instance p1, Ljava/io/File;

    invoke-virtual {p0}, Llocal/p4can/bluetooth/MainActivity;->getCacheDir()Ljava/io/File;

    move-result-object v0

    const-string v1, "p4-interface-confirmed.html"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->confirmedInterfaceFile:Ljava/io/File;

    .line 219
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->cleanupExports()V

    .line 221
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->root:Landroid/widget/FrameLayout;

    .line 222
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->bgColor()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 223
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1}, Llocal/p4can/bluetooth/MainActivity;->setContentView(Landroid/view/View;)V

    .line 224
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->applyChrome()V

    .line 226
    new-instance p1, Llocal/p4can/bluetooth/P4Link;

    new-instance v0, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda7;-><init>(Llocal/p4can/bluetooth/MainActivity;)V

    invoke-direct {p1, p0, v0}, Llocal/p4can/bluetooth/P4Link;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->link:Llocal/p4can/bluetooth/P4Link;

    .line 227
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->buildWebView()V

    .line 228
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->loadConfirmedInterfacePage()V

    .line 229
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->requestBlePermissionsIfNeeded()V

    return-void
.end method

.method protected onDestroy()V
    .locals 3

    const/4 v0, 0x1

    .line 239
    iput-boolean v0, p0, Llocal/p4can/bluetooth/MainActivity;->finishingDestroy:Z

    .line 240
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->interfaceTimeout:Ljava/lang/Runnable;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Llocal/p4can/bluetooth/MainActivity;->main:Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->interfaceTimeout:Ljava/lang/Runnable;

    .line 241
    :cond_0
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    .line 243
    :try_start_0
    iget-object v2, p0, Llocal/p4can/bluetooth/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 244
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 246
    :catch_0
    iput-object v1, p0, Llocal/p4can/bluetooth/MainActivity;->web:Landroid/webkit/WebView;

    .line 248
    :cond_1
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->link:Llocal/p4can/bluetooth/P4Link;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Llocal/p4can/bluetooth/P4Link;->close()V

    .line 249
    :cond_2
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 2

    .line 1460
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0x3e9

    if-ne p1, p2, :cond_0

    .line 1461
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->link:Llocal/p4can/bluetooth/P4Link;

    if-eqz p1, :cond_0

    .line 1462
    iget-object p1, p0, Llocal/p4can/bluetooth/MainActivity;->main:Landroid/os/Handler;

    new-instance p2, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda18;

    invoke-direct {p2, p0}, Llocal/p4can/bluetooth/MainActivity$$ExternalSyntheticLambda18;-><init>(Llocal/p4can/bluetooth/MainActivity;)V

    const-wide/16 v0, 0x96

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 233
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 234
    invoke-direct {p0}, Llocal/p4can/bluetooth/MainActivity;->applyChrome()V

    .line 235
    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity;->link:Llocal/p4can/bluetooth/P4Link;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Llocal/p4can/bluetooth/P4Link;->onHostResume()V

    :cond_0
    return-void
.end method
