.class final Llocal/p4can/bluetooth/P4Link;
.super Ljava/lang/Object;
.source "P4Link.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Llocal/p4can/bluetooth/P4Link$Reply;,
        Llocal/p4can/bluetooth/P4Link$Request;,
        Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;,
        Llocal/p4can/bluetooth/P4Link$Kind;,
        Llocal/p4can/bluetooth/P4Link$Candidate;,
        Llocal/p4can/bluetooth/P4Link$CmdFrame;,
        Llocal/p4can/bluetooth/P4Link$FrameDone;
    }
.end annotation


# static fields
.field private static final CCCD_UUID:Ljava/util/UUID;

.field private static final COMMAND_UUID:Ljava/util/UUID;

.field private static final LAST_DEVICE_KEY:Ljava/lang/String; = "lastPeripheralIdentifier"

.field private static final OTA_MAX_IN_FLIGHT:I = 0x6

.field private static final OTA_UUID:Ljava/util/UUID;

.field private static final PREFS:Ljava/lang/String; = "p4can"

.field private static final RESPONSE_UUID:Ljava/util/UUID;

.field private static final SCAN_BROWSE:I = 0x1

.field private static final SCAN_CONNECT:I = 0x2

.field private static final SCAN_NONE:I

.field private static final SERVICE_UUID:Ljava/util/UUID;


# instance fields
.field private final adapter:Landroid/bluetooth/BluetoothAdapter;

.field private final adapterReceiver:Landroid/content/BroadcastReceiver;

.field private apiReady:Z

.field private browseReply:Llocal/p4can/bluetooth/P4Link$Reply;

.field private final btManager:Landroid/bluetooth/BluetoothManager;

.field private cmdInFlight:Llocal/p4can/bluetooth/P4Link$CmdFrame;

.field private cmdPumpRetry:Ljava/lang/Runnable;

.field private final cmdQueue:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Llocal/p4can/bluetooth/P4Link$CmdFrame;",
            ">;"
        }
    .end annotation
.end field

.field private cmdRetryHeld:Z

.field private connectReply:Llocal/p4can/bluetooth/P4Link$Reply;

.field private connected:Z

.field private final context:Landroid/content/Context;

.field private current:Llocal/p4can/bluetooth/P4Link$Request;

.field private device:Landroid/bluetooth/BluetoothDevice;

.field private didTryStartup:Z

.field private discoverCalled:Z

.field private final found:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Llocal/p4can/bluetooth/P4Link$Candidate;",
            ">;"
        }
    .end annotation
.end field

.field private gatt:Landroid/bluetooth/BluetoothGatt;

.field private final gattCallback:Landroid/bluetooth/BluetoothGattCallback;

.field private lastError:Ljava/lang/String;

.field private linkEpoch:J

.field private linkTimer:Ljava/lang/Runnable;

.field private final log:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final main:Landroid/os/Handler;

.field private maxPacket:I

.field private negotiatedMtu:I

.field private nextStatus:J

.field private otaFinished:Z

.field private otaMessage:Ljava/lang/String;

.field private otaOutstanding:I

.field private otaSent:I

.field private final otaStateListener:Ljava/lang/Runnable;

.field private otaTimer:Ljava/lang/Runnable;

.field private otaTotal:I

.field private pairAttempts:I

.field private pickWork:Ljava/lang/Runnable;

.field private preferredAddress:Ljava/lang/String;

.field private final prefs:Landroid/content/SharedPreferences;

.field private requestSeq:J

.field private requestTimer:Ljava/lang/Runnable;

.field private responseChar:Landroid/bluetooth/BluetoothGattCharacteristic;

.field private final scanCallback:Landroid/bluetooth/le/ScanCallback;

.field private scanMode:I

.field private final scanner:Landroid/bluetooth/le/BluetoothLeScanner;

.field private scanning:Z

.field private sequence:I

.field private final status:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private statusWaiter:Ljava/lang/Runnable;

.field private update:Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;

.field private updater:Landroid/bluetooth/BluetoothGattCharacteristic;

.field private writer:Landroid/bluetooth/BluetoothGattCharacteristic;


# direct methods
.method public static synthetic $r8$lambda$-k0Coa4-GvXYHFBfD4nqXjW1L_k(Llocal/p4can/bluetooth/P4Link;)V
    .locals 0

    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->pumpCmd()V

    return-void
.end method

.method public static synthetic $r8$lambda$0TagdETdzA7rNIbjgZd3D2xbKDM(Llocal/p4can/bluetooth/P4Link;)V
    .locals 0

    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->queryUpdate()V

    return-void
.end method

.method public static synthetic $r8$lambda$3yBFMuhuZyCL4Xt0zOEwUjR541Q(Llocal/p4can/bluetooth/P4Link;)V
    .locals 0

    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->finishScan()V

    return-void
.end method

.method public static synthetic $r8$lambda$L81ugsJ8B5Sj98jYWjaChbWHGTs(Llocal/p4can/bluetooth/P4Link;)V
    .locals 0

    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->pumpUpdate()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    const-string v0, "5043414e-0001-4e00-8000-00805f9b34fb"

    .line 56
    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Llocal/p4can/bluetooth/P4Link;->SERVICE_UUID:Ljava/util/UUID;

    const-string v0, "5043414e-0002-4e00-8000-00805f9b34fb"

    .line 57
    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Llocal/p4can/bluetooth/P4Link;->COMMAND_UUID:Ljava/util/UUID;

    const-string v0, "5043414e-0003-4e00-8000-00805f9b34fb"

    .line 58
    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Llocal/p4can/bluetooth/P4Link;->RESPONSE_UUID:Ljava/util/UUID;

    const-string v0, "5043414e-0004-4e00-8000-00805f9b34fb"

    .line 59
    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Llocal/p4can/bluetooth/P4Link;->OTA_UUID:Ljava/util/UUID;

    const-string v0, "00002902-0000-1000-8000-00805f9b34fb"

    .line 60
    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Llocal/p4can/bluetooth/P4Link;->CCCD_UUID:Ljava/util/UUID;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 5

    .line 195
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x14

    .line 87
    iput v0, p0, Llocal/p4can/bluetooth/P4Link;->maxPacket:I

    const/16 v0, 0x17

    .line 88
    iput v0, p0, Llocal/p4can/bluetooth/P4Link;->negotiatedMtu:I

    .line 90
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->status:Ljava/util/LinkedHashMap;

    const-string v0, ""

    .line 91
    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->lastError:Ljava/lang/String;

    .line 92
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Llocal/p4can/bluetooth/P4Link;->log:Ljava/util/List;

    const-wide/16 v1, 0x0

    .line 93
    iput-wide v1, p0, Llocal/p4can/bluetooth/P4Link;->nextStatus:J

    .line 94
    iput-wide v1, p0, Llocal/p4can/bluetooth/P4Link;->linkEpoch:J

    const/4 v3, 0x0

    .line 97
    iput v3, p0, Llocal/p4can/bluetooth/P4Link;->scanMode:I

    .line 98
    iput-boolean v3, p0, Llocal/p4can/bluetooth/P4Link;->scanning:Z

    .line 101
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iput-object v4, p0, Llocal/p4can/bluetooth/P4Link;->found:Ljava/util/Map;

    .line 102
    iput-boolean v3, p0, Llocal/p4can/bluetooth/P4Link;->didTryStartup:Z

    .line 108
    iput-wide v1, p0, Llocal/p4can/bluetooth/P4Link;->requestSeq:J

    .line 109
    iput v3, p0, Llocal/p4can/bluetooth/P4Link;->sequence:I

    .line 110
    iput v3, p0, Llocal/p4can/bluetooth/P4Link;->pairAttempts:I

    .line 116
    new-instance v1, Ljava/util/ArrayDeque;

    invoke-direct {v1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v1, p0, Llocal/p4can/bluetooth/P4Link;->cmdQueue:Ljava/util/ArrayDeque;

    .line 119
    iput-boolean v3, p0, Llocal/p4can/bluetooth/P4Link;->cmdRetryHeld:Z

    .line 124
    iput v3, p0, Llocal/p4can/bluetooth/P4Link;->otaSent:I

    .line 125
    iput v3, p0, Llocal/p4can/bluetooth/P4Link;->otaTotal:I

    .line 126
    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->otaMessage:Ljava/lang/String;

    .line 127
    iput-boolean v3, p0, Llocal/p4can/bluetooth/P4Link;->otaFinished:Z

    .line 128
    iput v3, p0, Llocal/p4can/bluetooth/P4Link;->otaOutstanding:I

    .line 181
    new-instance v0, Llocal/p4can/bluetooth/P4Link$1;

    invoke-direct {v0, p0}, Llocal/p4can/bluetooth/P4Link$1;-><init>(Llocal/p4can/bluetooth/P4Link;)V

    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->adapterReceiver:Landroid/content/BroadcastReceiver;

    .line 445
    new-instance v1, Llocal/p4can/bluetooth/P4Link$2;

    invoke-direct {v1, p0}, Llocal/p4can/bluetooth/P4Link$2;-><init>(Llocal/p4can/bluetooth/P4Link;)V

    iput-object v1, p0, Llocal/p4can/bluetooth/P4Link;->scanCallback:Landroid/bluetooth/le/ScanCallback;

    .line 592
    new-instance v1, Llocal/p4can/bluetooth/P4Link$3;

    invoke-direct {v1, p0}, Llocal/p4can/bluetooth/P4Link$3;-><init>(Llocal/p4can/bluetooth/P4Link;)V

    iput-object v1, p0, Llocal/p4can/bluetooth/P4Link;->gattCallback:Landroid/bluetooth/BluetoothGattCallback;

    .line 196
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link;->context:Landroid/content/Context;

    .line 197
    iput-object p2, p0, Llocal/p4can/bluetooth/P4Link;->otaStateListener:Ljava/lang/Runnable;

    .line 198
    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {p2, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p2, p0, Llocal/p4can/bluetooth/P4Link;->main:Landroid/os/Handler;

    const-string p2, "p4can"

    .line 199
    invoke-virtual {p1, p2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Llocal/p4can/bluetooth/P4Link;->prefs:Landroid/content/SharedPreferences;

    const-string p2, "bluetooth"

    .line 200
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/bluetooth/BluetoothManager;

    iput-object p2, p0, Llocal/p4can/bluetooth/P4Link;->btManager:Landroid/bluetooth/BluetoothManager;

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    .line 201
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p2

    goto :goto_0

    :cond_0
    move-object p2, v1

    :goto_0
    iput-object p2, p0, Llocal/p4can/bluetooth/P4Link;->adapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz p2, :cond_1

    .line 202
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothLeScanner()Landroid/bluetooth/le/BluetoothLeScanner;

    move-result-object v1

    :cond_1
    iput-object v1, p0, Llocal/p4can/bluetooth/P4Link;->scanner:Landroid/bluetooth/le/BluetoothLeScanner;

    .line 204
    :try_start_0
    new-instance p2, Landroid/content/IntentFilter;

    const-string v1, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-direct {p2, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 205
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_2

    const/4 v1, 0x4

    .line 206
    invoke-virtual {p1, v0, p2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_1

    .line 208
    :cond_2
    invoke-virtual {p1, v0, p2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_1
    return-void
.end method

.method static synthetic access$002(Llocal/p4can/bluetooth/P4Link;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 52
    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link;->lastError:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$100(Llocal/p4can/bluetooth/P4Link;)Ljava/lang/String;
    .locals 0

    .line 52
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->bleError()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1000()Ljava/util/UUID;
    .locals 1

    .line 52
    sget-object v0, Llocal/p4can/bluetooth/P4Link;->RESPONSE_UUID:Ljava/util/UUID;

    return-object v0
.end method

.method static synthetic access$1100(Llocal/p4can/bluetooth/P4Link;[B)V
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/P4Link;->handleNotify([B)V

    return-void
.end method

.method static synthetic access$1200(Llocal/p4can/bluetooth/P4Link;)I
    .locals 0

    .line 52
    iget p0, p0, Llocal/p4can/bluetooth/P4Link;->negotiatedMtu:I

    return p0
.end method

.method static synthetic access$1202(Llocal/p4can/bluetooth/P4Link;I)I
    .locals 0

    .line 52
    iput p1, p0, Llocal/p4can/bluetooth/P4Link;->negotiatedMtu:I

    return p1
.end method

.method static synthetic access$1302(Llocal/p4can/bluetooth/P4Link;I)I
    .locals 0

    .line 52
    iput p1, p0, Llocal/p4can/bluetooth/P4Link;->maxPacket:I

    return p1
.end method

.method static synthetic access$1400(Llocal/p4can/bluetooth/P4Link;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->discoverServicesNow()V

    return-void
.end method

.method static synthetic access$1500(Llocal/p4can/bluetooth/P4Link;Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p2, p3}, Llocal/p4can/bluetooth/P4Link;->handleCharacteristicWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V

    return-void
.end method

.method static synthetic access$1600(Llocal/p4can/bluetooth/P4Link;Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattDescriptor;I)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p2, p3}, Llocal/p4can/bluetooth/P4Link;->handleDescriptorWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattDescriptor;I)V

    return-void
.end method

.method static synthetic access$1700(Llocal/p4can/bluetooth/P4Link;Landroid/bluetooth/BluetoothGatt;I)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p2}, Llocal/p4can/bluetooth/P4Link;->handleServicesDiscovered(Landroid/bluetooth/BluetoothGatt;I)V

    return-void
.end method

.method static synthetic access$1800(Llocal/p4can/bluetooth/P4Link;Landroid/bluetooth/BluetoothGatt;II)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p2, p3}, Llocal/p4can/bluetooth/P4Link;->handleConnectionState(Landroid/bluetooth/BluetoothGatt;II)V

    return-void
.end method

.method static synthetic access$200(Llocal/p4can/bluetooth/P4Link;Ljava/lang/String;Z)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p2}, Llocal/p4can/bluetooth/P4Link;->resetTo(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$300(Llocal/p4can/bluetooth/P4Link;)Landroid/os/Handler;
    .locals 0

    .line 52
    iget-object p0, p0, Llocal/p4can/bluetooth/P4Link;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$400(Llocal/p4can/bluetooth/P4Link;)I
    .locals 0

    .line 52
    iget p0, p0, Llocal/p4can/bluetooth/P4Link;->scanMode:I

    return p0
.end method

.method static synthetic access$402(Llocal/p4can/bluetooth/P4Link;I)I
    .locals 0

    .line 52
    iput p1, p0, Llocal/p4can/bluetooth/P4Link;->scanMode:I

    return p1
.end method

.method static synthetic access$500(Llocal/p4can/bluetooth/P4Link;)Llocal/p4can/bluetooth/P4Link$Reply;
    .locals 0

    .line 52
    iget-object p0, p0, Llocal/p4can/bluetooth/P4Link;->browseReply:Llocal/p4can/bluetooth/P4Link$Reply;

    return-object p0
.end method

.method static synthetic access$502(Llocal/p4can/bluetooth/P4Link;Llocal/p4can/bluetooth/P4Link$Reply;)Llocal/p4can/bluetooth/P4Link$Reply;
    .locals 0

    .line 52
    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link;->browseReply:Llocal/p4can/bluetooth/P4Link$Reply;

    return-object p1
.end method

.method static synthetic access$600(Llocal/p4can/bluetooth/P4Link;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->stopScanInternal()V

    return-void
.end method

.method static synthetic access$700(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 0

    .line 52
    invoke-static {p0}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Llocal/p4can/bluetooth/P4Link;Landroid/bluetooth/le/ScanResult;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/P4Link;->handleScanResult(Landroid/bluetooth/le/ScanResult;)V

    return-void
.end method

.method static synthetic access$900(Llocal/p4can/bluetooth/P4Link;)Landroid/bluetooth/BluetoothGatt;
    .locals 0

    .line 52
    iget-object p0, p0, Llocal/p4can/bluetooth/P4Link;->gatt:Landroid/bluetooth/BluetoothGatt;

    return-object p0
.end method

.method private api(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Llocal/p4can/bluetooth/P4Link$Reply;)V
    .locals 10

    .line 898
    iget-boolean v0, p0, Llocal/p4can/bluetooth/P4Link;->connected:Z

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Llocal/p4can/bluetooth/P4Link;->apiReady:Z

    if-nez v0, :cond_0

    goto/16 :goto_5

    :cond_0
    const-string v0, "GET"

    .line 899
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "\u56fa\u4ef6\u4e0d\u652f\u6301\u8be5\u8bf7\u6c42\u683c\u5f0f"

    if-nez v0, :cond_1

    const-string v0, "POST"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 900
    invoke-static {v1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p4, p1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    return-void

    :cond_1
    if-nez p3, :cond_2

    const-string p3, ""

    .line 904
    :cond_2
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p3, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p3

    .line 905
    array-length v0, p3

    const/16 v2, 0x2000

    if-le v0, v2, :cond_3

    invoke-static {v1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p4, p1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    return-void

    .line 906
    :cond_3
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 907
    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_6

    aget-byte v5, v0, v4

    const/16 v6, 0x21

    if-lt v5, v6, :cond_5

    const/16 v6, 0x7e

    if-le v5, v6, :cond_4

    goto :goto_1

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 908
    :cond_5
    :goto_1
    invoke-static {v1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p4, p1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    return-void

    .line 910
    :cond_6
    iget v0, p0, Llocal/p4can/bluetooth/P4Link;->sequence:I

    rem-int/lit8 v0, v0, 0x63

    add-int/lit8 v8, v0, 0x1

    iput v8, p0, Llocal/p4can/bluetooth/P4Link;->sequence:I

    .line 912
    invoke-virtual {p3}, [B->clone()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [B

    move v0, v3

    .line 913
    :goto_2
    array-length v1, p3

    const/16 v2, 0xa

    const/16 v4, 0x20

    if-ge v0, v1, :cond_9

    .line 914
    aget-byte v1, p3, v0

    if-eq v1, v2, :cond_7

    const/16 v2, 0xd

    if-ne v1, v2, :cond_8

    :cond_7
    aput-byte v4, p3, v0

    :cond_8
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 916
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "api "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 917
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 918
    array-length p1, p3

    if-lez p1, :cond_a

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    array-length p1, p3

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 919
    :cond_a
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 920
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 921
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-interface {v7, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 922
    array-length p1, p3

    if-lez p1, :cond_c

    .line 923
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "apib "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 924
    iget v0, p0, Llocal/p4can/bluetooth/P4Link;->maxPacket:I

    array-length v1, p1

    sub-int/2addr v0, v1

    const/16 v1, 0xa0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-gtz v0, :cond_b

    const-string p1, "\u84dd\u7259\u5199\u5165\u7a7a\u95f4\u4e0d\u8db3"

    .line 925
    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p4, p1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    return-void

    .line 926
    :cond_b
    :goto_3
    array-length v1, p3

    if-ge v3, v1, :cond_c

    .line 927
    array-length v1, p3

    sub-int/2addr v1, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 928
    array-length v2, p1

    add-int/2addr v2, v1

    invoke-static {p1, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v2

    .line 929
    array-length v4, p1

    invoke-static {p3, v3, v2, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 930
    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/2addr v3, v0

    goto :goto_3

    .line 934
    :cond_c
    new-instance p1, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda17;

    move-object v4, p1

    move-object v5, p0

    move-object v6, p4

    move-object v9, p2

    invoke-direct/range {v4 .. v9}, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda17;-><init>(Llocal/p4can/bluetooth/P4Link;Llocal/p4can/bluetooth/P4Link$Reply;Ljava/util/List;ILjava/lang/String;)V

    .line 947
    iget-object p2, p0, Llocal/p4can/bluetooth/P4Link;->current:Llocal/p4can/bluetooth/P4Link$Request;

    if-eqz p2, :cond_d

    iget-object p2, p2, Llocal/p4can/bluetooth/P4Link$Request;->kind:Llocal/p4can/bluetooth/P4Link$Kind;

    sget-object p3, Llocal/p4can/bluetooth/P4Link$Kind;->STATUS:Llocal/p4can/bluetooth/P4Link$Kind;

    if-ne p2, p3, :cond_d

    iget-object p2, p0, Llocal/p4can/bluetooth/P4Link;->statusWaiter:Ljava/lang/Runnable;

    if-nez p2, :cond_d

    .line 948
    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link;->statusWaiter:Ljava/lang/Runnable;

    goto :goto_4

    .line 950
    :cond_d
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :goto_4
    return-void

    :cond_e
    :goto_5
    const-string p1, "P4-CAN \u84dd\u7259\u63a7\u5236\u901a\u9053\u672a\u5c31\u7eea"

    .line 898
    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p4, p1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    return-void
.end method

.method private attachKnown()Z
    .locals 5

    .line 522
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->adapter:Landroid/bluetooth/BluetoothAdapter;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->btManager:Landroid/bluetooth/BluetoothManager;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v2, 0x7

    .line 524
    :try_start_0
    invoke-virtual {v0, v2}, Landroid/bluetooth/BluetoothManager;->getConnectedDevices(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 526
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/bluetooth/BluetoothDevice;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 528
    :try_start_1
    invoke-virtual {v2}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    const/4 v3, 0x0

    :goto_0
    :try_start_2
    const-string v4, "P4-CAN"

    .line 529
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v0, "\u8bbe\u5907\u5df2\u88ab\u7cfb\u7edf\u8fde\u4e0a\uff0c\u76f4\u63a5\u63a5\u7ba1"

    .line 530
    invoke-direct {p0, v0}, Llocal/p4can/bluetooth/P4Link;->record(Ljava/lang/String;)V

    .line 531
    invoke-direct {p0, v2}, Llocal/p4can/bluetooth/P4Link;->connect(Landroid/bluetooth/BluetoothDevice;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    const/4 v0, 0x1

    return v0

    :catch_1
    :cond_2
    :goto_1
    return v1
.end method

.method private beginScan(I)V
    .locals 1

    const/4 v0, 0x0

    .line 371
    invoke-direct {p0, p1, v0}, Llocal/p4can/bluetooth/P4Link;->beginScan(ILlocal/p4can/bluetooth/P4Link$Reply;)V

    return-void
.end method

.method private beginScan(ILlocal/p4can/bluetooth/P4Link$Reply;)V
    .locals 4

    .line 374
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->adapter:Landroid/bluetooth/BluetoothAdapter;

    const/4 v1, 0x1

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Llocal/p4can/bluetooth/P4Link;->hasPermissions()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 380
    :cond_0
    iget v0, p0, Llocal/p4can/bluetooth/P4Link;->scanMode:I

    if-nez v0, :cond_4

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->device:Landroid/bluetooth/BluetoothDevice;

    if-nez v0, :cond_4

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->scanner:Landroid/bluetooth/le/BluetoothLeScanner;

    if-nez v0, :cond_1

    goto :goto_2

    .line 388
    :cond_1
    iput p1, p0, Llocal/p4can/bluetooth/P4Link;->scanMode:I

    const/4 v0, 0x0

    if-ne p1, v1, :cond_2

    goto :goto_0

    :cond_2
    move-object p2, v0

    .line 389
    :goto_0
    iput-object p2, p0, Llocal/p4can/bluetooth/P4Link;->browseReply:Llocal/p4can/bluetooth/P4Link$Reply;

    .line 390
    iget-object p2, p0, Llocal/p4can/bluetooth/P4Link;->found:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map;->clear()V

    .line 391
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->clearPick()V

    const-string p2, ""

    .line 392
    iput-object p2, p0, Llocal/p4can/bluetooth/P4Link;->lastError:Ljava/lang/String;

    .line 394
    :try_start_0
    new-instance p2, Landroid/bluetooth/le/ScanSettings$Builder;

    invoke-direct {p2}, Landroid/bluetooth/le/ScanSettings$Builder;-><init>()V

    const/4 v2, 0x2

    .line 395
    invoke-virtual {p2, v2}, Landroid/bluetooth/le/ScanSettings$Builder;->setScanMode(I)Landroid/bluetooth/le/ScanSettings$Builder;

    move-result-object p2

    invoke-virtual {p2}, Landroid/bluetooth/le/ScanSettings$Builder;->build()Landroid/bluetooth/le/ScanSettings;

    move-result-object p2

    .line 396
    iget-object v2, p0, Llocal/p4can/bluetooth/P4Link;->scanner:Landroid/bluetooth/le/BluetoothLeScanner;

    move-object v3, v0

    check-cast v3, Ljava/util/List;

    iget-object v3, p0, Llocal/p4can/bluetooth/P4Link;->scanCallback:Landroid/bluetooth/le/ScanCallback;

    invoke-virtual {v2, v0, p2, v3}, Landroid/bluetooth/le/BluetoothLeScanner;->startScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V

    .line 397
    iput-boolean v1, p0, Llocal/p4can/bluetooth/P4Link;->scanning:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 406
    new-instance p1, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda10;

    invoke-direct {p1, p0}, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda10;-><init>(Llocal/p4can/bluetooth/P4Link;)V

    const-wide/16 v0, 0x8

    invoke-direct {p0, v0, v1, p1}, Llocal/p4can/bluetooth/P4Link;->linkDeadline(JLjava/lang/Runnable;)V

    return-void

    :catch_0
    const/4 p2, 0x0

    .line 399
    iput p2, p0, Llocal/p4can/bluetooth/P4Link;->scanMode:I

    .line 400
    iget-object p2, p0, Llocal/p4can/bluetooth/P4Link;->browseReply:Llocal/p4can/bluetooth/P4Link$Reply;

    .line 401
    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->browseReply:Llocal/p4can/bluetooth/P4Link$Reply;

    if-ne p1, v1, :cond_3

    if-eqz p2, :cond_3

    .line 402
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->bleError()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p2, p1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    goto :goto_1

    .line 403
    :cond_3
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->bleError()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v1}, Llocal/p4can/bluetooth/P4Link;->resetTo(Ljava/lang/String;Z)V

    :goto_1
    return-void

    :cond_4
    :goto_2
    if-ne p1, v1, :cond_6

    if-eqz p2, :cond_6

    .line 382
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link;->adapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_5

    const-string p1, "\u8bf7\u5148\u65ad\u5f00\u5f53\u524d\u84dd\u7259\u8fde\u63a5"

    goto :goto_3

    :cond_5
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->bleError()Ljava/lang/String;

    move-result-object p1

    :goto_3
    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p2, p1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    goto :goto_4

    .line 384
    :cond_6
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->bleError()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v1}, Llocal/p4can/bluetooth/P4Link;->resetTo(Ljava/lang/String;Z)V

    :goto_4
    return-void

    .line 375
    :cond_7
    :goto_5
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->bleError()Ljava/lang/String;

    move-result-object v0

    if-ne p1, v1, :cond_8

    if-eqz p2, :cond_8

    .line 376
    invoke-static {v0}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p2, p1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    goto :goto_6

    .line 377
    :cond_8
    invoke-direct {p0, v0, v1}, Llocal/p4can/bluetooth/P4Link;->resetTo(Ljava/lang/String;Z)V

    :goto_6
    return-void
.end method

.method private bleError()Ljava/lang/String;
    .locals 1

    .line 243
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->adapter:Landroid/bluetooth/BluetoothAdapter;

    if-nez v0, :cond_0

    const-string v0, "\u672c\u673a\u4e0d\u652f\u6301\u84dd\u7259"

    return-object v0

    .line 244
    :cond_0
    invoke-virtual {p0}, Llocal/p4can/bluetooth/P4Link;->hasPermissions()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "\u8bf7\u5728\u624b\u673a\u8bbe\u7f6e\u4e2d\u5141\u8bb8\u672c App \u4f7f\u7528\u84dd\u7259"

    return-object v0

    :cond_1
    const-string v0, "\u8bf7\u5f00\u542f\u624b\u673a\u84dd\u7259"

    return-object v0
.end method

.method private cancelAllTimers()V
    .locals 3

    .line 1343
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->cancelLinkTimer()V

    .line 1344
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->requestTimer:Ljava/lang/Runnable;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Llocal/p4can/bluetooth/P4Link;->main:Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-object v1, p0, Llocal/p4can/bluetooth/P4Link;->requestTimer:Ljava/lang/Runnable;

    .line 1345
    :cond_0
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->otaTimer:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    iget-object v2, p0, Llocal/p4can/bluetooth/P4Link;->main:Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-object v1, p0, Llocal/p4can/bluetooth/P4Link;->otaTimer:Ljava/lang/Runnable;

    .line 1346
    :cond_1
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->cmdPumpRetry:Ljava/lang/Runnable;

    if-eqz v0, :cond_2

    iget-object v2, p0, Llocal/p4can/bluetooth/P4Link;->main:Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-object v1, p0, Llocal/p4can/bluetooth/P4Link;->cmdPumpRetry:Ljava/lang/Runnable;

    :cond_2
    return-void
.end method

.method private cancelLinkTimer()V
    .locals 2

    .line 1356
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->linkTimer:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 1357
    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link;->main:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 1358
    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->linkTimer:Ljava/lang/Runnable;

    :cond_0
    return-void
.end method

.method private clearPick()V
    .locals 2

    .line 515
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->pickWork:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 516
    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link;->main:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 517
    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->pickWork:Ljava/lang/Runnable;

    :cond_0
    return-void
.end method

.method private complete(Lorg/json/JSONObject;)V
    .locals 4

    .line 880
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->requestTimer:Ljava/lang/Runnable;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 881
    iget-object v2, p0, Llocal/p4can/bluetooth/P4Link;->main:Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 882
    iput-object v1, p0, Llocal/p4can/bluetooth/P4Link;->requestTimer:Ljava/lang/Runnable;

    .line 884
    :cond_0
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->current:Llocal/p4can/bluetooth/P4Link$Request;

    if-eqz v0, :cond_1

    .line 886
    iput-object v1, p0, Llocal/p4can/bluetooth/P4Link;->current:Llocal/p4can/bluetooth/P4Link$Request;

    .line 887
    iget-wide v2, v0, Llocal/p4can/bluetooth/P4Link$Request;->id:J

    invoke-direct {p0, v2, v3}, Llocal/p4can/bluetooth/P4Link;->removeQueuedFrames(J)V

    .line 888
    iget-object v0, v0, Llocal/p4can/bluetooth/P4Link$Request;->reply:Llocal/p4can/bluetooth/P4Link$Reply;

    invoke-interface {v0, p1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    .line 890
    :cond_1
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link;->statusWaiter:Ljava/lang/Runnable;

    .line 891
    iput-object v1, p0, Llocal/p4can/bluetooth/P4Link;->statusWaiter:Ljava/lang/Runnable;

    if-eqz p1, :cond_2

    .line 892
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_2
    return-void
.end method

.method private connect(Landroid/bluetooth/BluetoothDevice;)V
    .locals 6

    const-string v0, "\u84dd\u7259\u8fde\u63a5\u5931\u8d25"

    if-eqz p1, :cond_2

    .line 544
    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link;->adapter:Landroid/bluetooth/BluetoothAdapter;

    if-nez v1, :cond_0

    goto :goto_0

    .line 545
    :cond_0
    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link;->device:Landroid/bluetooth/BluetoothDevice;

    const/4 v1, 0x0

    .line 546
    iput-boolean v1, p0, Llocal/p4can/bluetooth/P4Link;->discoverCalled:Z

    const/16 v2, 0x17

    .line 547
    iput v2, p0, Llocal/p4can/bluetooth/P4Link;->negotiatedMtu:I

    const/16 v2, 0x14

    .line 548
    iput v2, p0, Llocal/p4can/bluetooth/P4Link;->maxPacket:I

    .line 549
    iget-wide v2, p0, Llocal/p4can/bluetooth/P4Link;->linkEpoch:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, p0, Llocal/p4can/bluetooth/P4Link;->linkEpoch:J

    const/4 v2, 0x1

    .line 553
    :try_start_0
    iget-object v3, p0, Llocal/p4can/bluetooth/P4Link;->context:Landroid/content/Context;

    iget-object v4, p0, Llocal/p4can/bluetooth/P4Link;->gattCallback:Landroid/bluetooth/BluetoothGattCallback;

    const/4 v5, 0x2

    invoke-virtual {p1, v3, v1, v4, v5}, Landroid/bluetooth/BluetoothDevice;->connectGatt(Landroid/content/Context;ZLandroid/bluetooth/BluetoothGattCallback;I)Landroid/bluetooth/BluetoothGatt;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_1

    .line 561
    invoke-direct {p0, v0, v2}, Llocal/p4can/bluetooth/P4Link;->resetTo(Ljava/lang/String;Z)V

    return-void

    .line 562
    :cond_1
    iput-object v1, p0, Llocal/p4can/bluetooth/P4Link;->gatt:Landroid/bluetooth/BluetoothGatt;

    .line 563
    new-instance v0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda1;-><init>(Llocal/p4can/bluetooth/P4Link;Landroid/bluetooth/BluetoothDevice;)V

    const-wide/16 v1, 0x14

    invoke-direct {p0, v1, v2, v0}, Llocal/p4can/bluetooth/P4Link;->linkDeadline(JLjava/lang/Runnable;)V

    return-void

    .line 558
    :catch_0
    invoke-direct {p0, v0, v2}, Llocal/p4can/bluetooth/P4Link;->resetTo(Ljava/lang/String;Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method private discoverServicesNow()V
    .locals 2

    .line 569
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->gatt:Landroid/bluetooth/BluetoothGatt;

    if-eqz v0, :cond_1

    .line 570
    iget-boolean v1, p0, Llocal/p4can/bluetooth/P4Link;->discoverCalled:Z

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x1

    .line 571
    iput-boolean v1, p0, Llocal/p4can/bluetooth/P4Link;->discoverCalled:Z

    .line 573
    :try_start_0
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGatt;->discoverServices()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    const-string v0, "\u627e\u4e0d\u5230 P4-CAN \u670d\u52a1"

    .line 574
    invoke-direct {p0, v0, v1}, Llocal/p4can/bluetooth/P4Link;->resetTo(Ljava/lang/String;Z)V

    :cond_1
    :goto_1
    return-void
.end method

.method private enqueueCmd(Llocal/p4can/bluetooth/P4Link$CmdFrame;)V
    .locals 1

    .line 765
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->cmdQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 766
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->pumpCmd()V

    return-void
.end method

.method private evaluateApiPayload(Llocal/p4can/bluetooth/P4Link$Request;)V
    .locals 4

    const-string v0, "error"

    .line 1032
    new-instance v1, Ljava/lang/String;

    iget-object v2, p1, Llocal/p4can/bluetooth/P4Link$Request;->payload:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 1033
    iget-object v2, p1, Llocal/p4can/bluetooth/P4Link$Request;->code:Ljava/lang/Integer;

    if-eqz v2, :cond_0

    iget-object v2, p1, Llocal/p4can/bluetooth/P4Link$Request;->code:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0xc8

    if-lt v2, v3, :cond_5

    const/16 v3, 0x12c

    if-lt v2, v3, :cond_1

    goto :goto_3

    .line 1043
    :cond_1
    iget-boolean v0, p1, Llocal/p4can/bluetooth/P4Link$Request;->csv:Z

    if-eqz v0, :cond_3

    const-string p1, "event,time_ms,detail"

    .line 1044
    invoke-virtual {v1, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1045
    invoke-static {}, Llocal/p4can/bluetooth/P4Link;->ok()Lorg/json/JSONObject;

    move-result-object p1

    :try_start_0
    const-string v0, "csv"

    .line 1046
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1047
    :catch_0
    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/P4Link;->complete(Lorg/json/JSONObject;)V

    goto :goto_1

    :cond_2
    const-string p1, "\u56fa\u4ef6\u672a\u8fd4\u56de\u4e0a\u7535\u65f6\u5e8f CSV"

    .line 1049
    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/P4Link;->complete(Lorg/json/JSONObject;)V

    :goto_1
    return-void

    .line 1053
    :cond_3
    iget-object p1, p1, Llocal/p4can/bluetooth/P4Link$Request;->payload:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result p1

    if-nez p1, :cond_4

    invoke-static {}, Llocal/p4can/bluetooth/P4Link;->ok()Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/P4Link;->complete(Lorg/json/JSONObject;)V

    return-void

    .line 1055
    :cond_4
    :try_start_1
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/P4Link;->complete(Lorg/json/JSONObject;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    const-string p1, "\u56fa\u4ef6\u54cd\u5e94\u4e0d\u662f JSON"

    .line 1057
    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/P4Link;->complete(Lorg/json/JSONObject;)V

    :goto_2
    return-void

    :cond_5
    :goto_3
    const/4 p1, 0x0

    .line 1037
    :try_start_2
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1038
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_6

    invoke-virtual {v3, v0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :cond_6
    if-eqz p1, :cond_7

    .line 1040
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_4

    :cond_7
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u56fa\u4ef6\u8fd4\u56de HTTP "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_4
    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/P4Link;->complete(Lorg/json/JSONObject;)V

    return-void
.end method

.method private static failure(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 3

    .line 1376
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "ok"

    const/4 v2, 0x0

    .line 1378
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "error"

    .line 1379
    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object v0
.end method

.method private finishScan()V
    .locals 7

    .line 417
    iget v0, p0, Llocal/p4can/bluetooth/P4Link;->scanMode:I

    if-nez v0, :cond_0

    return-void

    .line 419
    :cond_0
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->clearPick()V

    const/4 v1, 0x0

    .line 420
    iput v1, p0, Llocal/p4can/bluetooth/P4Link;->scanMode:I

    .line 421
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->stopScanInternal()V

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 423
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->browseReply:Llocal/p4can/bluetooth/P4Link$Reply;

    const/4 v1, 0x0

    .line 424
    iput-object v1, p0, Llocal/p4can/bluetooth/P4Link;->browseReply:Llocal/p4can/bluetooth/P4Link$Reply;

    .line 425
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Llocal/p4can/bluetooth/P4Link;->found:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 426
    new-instance v2, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda5;

    invoke-direct {v2}, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda5;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 427
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 428
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :catch_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Llocal/p4can/bluetooth/P4Link$Candidate;

    .line 430
    :try_start_0
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "address"

    .line 431
    iget-object v6, v3, Llocal/p4can/bluetooth/P4Link$Candidate;->device:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v6}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "name"

    const-string v6, "P4-CAN"

    .line 432
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "rssi"

    .line 433
    iget v3, v3, Llocal/p4can/bluetooth/P4Link$Candidate;->rssi:I

    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 434
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 437
    :cond_1
    invoke-static {}, Llocal/p4can/bluetooth/P4Link;->ok()Lorg/json/JSONObject;

    move-result-object v1

    :try_start_1
    const-string v3, "devices"

    .line 438
    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    if-eqz v0, :cond_3

    .line 439
    invoke-interface {v0, v1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    goto :goto_1

    :cond_2
    const-string v0, "\u672a\u626b\u5230 P4-CAN\uff0c\u8bf7\u786e\u8ba4\u8bbe\u5907\u5df2\u4e0a\u7535\u5e76\u65ad\u5f00 F50 \u84dd\u7259"

    .line 441
    invoke-direct {p0, v0, v1}, Llocal/p4can/bluetooth/P4Link;->resetTo(Ljava/lang/String;Z)V

    :cond_3
    :goto_1
    return-void
.end method

.method private finishUpdate(Ljava/lang/String;Z)V
    .locals 4

    .line 1280
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->update:Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 1281
    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->update:Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;

    .line 1282
    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link;->otaTimer:Ljava/lang/Runnable;

    if-eqz v1, :cond_1

    iget-object v2, p0, Llocal/p4can/bluetooth/P4Link;->main:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->otaTimer:Ljava/lang/Runnable;

    :cond_1
    const/4 v0, 0x0

    .line 1283
    iput v0, p0, Llocal/p4can/bluetooth/P4Link;->otaOutstanding:I

    .line 1284
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x7d0

    add-long/2addr v0, v2

    iput-wide v0, p0, Llocal/p4can/bluetooth/P4Link;->nextStatus:J

    if-eqz p1, :cond_2

    .line 1286
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5347\u7ea7\u5931\u8d25\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link;->otaMessage:Ljava/lang/String;

    if-eqz p2, :cond_3

    const-string p1, "ota abort"

    .line 1287
    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/P4Link;->otaCommand(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    const-string p1, "\u5347\u7ea7\u5b8c\u6210\uff0c\u7b49\u5f85 P4 \u91cd\u542f\u5e76\u91cd\u8fde"

    .line 1289
    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link;->otaMessage:Ljava/lang/String;

    const/4 p1, 0x1

    .line 1290
    iput-boolean p1, p0, Llocal/p4can/bluetooth/P4Link;->otaFinished:Z

    .line 1292
    :cond_3
    :goto_0
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link;->otaMessage:Ljava/lang/String;

    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/P4Link;->record(Ljava/lang/String;)V

    .line 1293
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link;->otaStateListener:Ljava/lang/Runnable;

    if-eqz p1, :cond_4

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_4
    return-void
.end method

.method private handleCharacteristicWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V
    .locals 1

    .line 751
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->gatt:Landroid/bluetooth/BluetoothGatt;

    if-ne p1, v0, :cond_3

    if-nez p2, :cond_0

    goto :goto_0

    .line 752
    :cond_0
    sget-object p1, Llocal/p4can/bluetooth/P4Link;->COMMAND_UUID:Ljava/util/UUID;

    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 753
    invoke-direct {p0, p3}, Llocal/p4can/bluetooth/P4Link;->handleCmdWrite(I)V

    goto :goto_0

    .line 754
    :cond_1
    sget-object p1, Llocal/p4can/bluetooth/P4Link;->OTA_UUID:Ljava/util/UUID;

    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 755
    iget p1, p0, Llocal/p4can/bluetooth/P4Link;->otaOutstanding:I

    if-lez p1, :cond_2

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Llocal/p4can/bluetooth/P4Link;->otaOutstanding:I

    .line 757
    :cond_2
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->pumpCmd()V

    .line 758
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link;->update:Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;

    if-eqz p1, :cond_3

    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->pumpUpdate()V

    :cond_3
    :goto_0
    return-void
.end method

.method private handleCmdWrite(I)V
    .locals 6

    .line 786
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->cmdInFlight:Llocal/p4can/bluetooth/P4Link$CmdFrame;

    const/4 v1, 0x0

    .line 787
    iput-object v1, p0, Llocal/p4can/bluetooth/P4Link;->cmdInFlight:Llocal/p4can/bluetooth/P4Link$CmdFrame;

    if-nez v0, :cond_0

    .line 788
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->pumpCmd()V

    return-void

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_3

    .line 790
    iget-object p1, v0, Llocal/p4can/bluetooth/P4Link$CmdFrame;->done:Llocal/p4can/bluetooth/P4Link$FrameDone;

    if-eqz p1, :cond_1

    iget-object p1, v0, Llocal/p4can/bluetooth/P4Link$CmdFrame;->done:Llocal/p4can/bluetooth/P4Link$FrameDone;

    invoke-interface {p1, v1}, Llocal/p4can/bluetooth/P4Link$FrameDone;->onResult(I)V

    .line 791
    :cond_1
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->pumpCmd()V

    .line 792
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link;->update:Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;

    if-eqz p1, :cond_2

    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->pumpUpdate()V

    :cond_2
    return-void

    :cond_3
    const/4 v2, 0x5

    const/4 v3, 0x1

    if-eq p1, v2, :cond_4

    const/16 v2, 0xf

    if-ne p1, v2, :cond_5

    :cond_4
    move v1, v3

    :cond_5
    if-eqz v1, :cond_9

    .line 797
    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link;->current:Llocal/p4can/bluetooth/P4Link$Request;

    if-eqz v1, :cond_9

    .line 798
    iget p1, p0, Llocal/p4can/bluetooth/P4Link;->pairAttempts:I

    const/16 v1, 0x8

    if-ge p1, v1, :cond_8

    add-int/2addr p1, v3

    .line 799
    iput p1, p0, Llocal/p4can/bluetooth/P4Link;->pairAttempts:I

    .line 801
    iget-wide v1, p0, Llocal/p4can/bluetooth/P4Link;->linkEpoch:J

    if-ne p1, v3, :cond_6

    .line 802
    iget-object v4, p0, Llocal/p4can/bluetooth/P4Link;->device:Landroid/bluetooth/BluetoothDevice;

    if-eqz v4, :cond_6

    .line 803
    :try_start_0
    invoke-virtual {v4}, Landroid/bluetooth/BluetoothDevice;->createBond()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_6
    const/4 v4, 0x3

    if-lt p1, v4, :cond_7

    .line 805
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u7b49\u5f85\u624b\u673a\u5b8c\u6210\u84dd\u7259\u914d\u5bf9\uff08\u7b2c "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u6b21\u91cd\u5199\uff09"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/P4Link;->record(Ljava/lang/String;)V

    .line 806
    :cond_7
    iput-boolean v3, p0, Llocal/p4can/bluetooth/P4Link;->cmdRetryHeld:Z

    .line 807
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link;->main:Landroid/os/Handler;

    new-instance v3, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda24;

    invoke-direct {v3, p0, v1, v2, v0}, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda24;-><init>(Llocal/p4can/bluetooth/P4Link;JLlocal/p4can/bluetooth/P4Link$CmdFrame;)V

    const-wide/16 v0, 0x4b0

    invoke-virtual {p1, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_8
    const-string p1, "\u624b\u673a\u84dd\u7259\u914d\u5bf9\u672a\u5b8c\u6210\uff1a\u5230 \u8bbe\u7f6e > \u84dd\u7259 \u91cc\u53d6\u6d88\u914d\u5bf9 P4-CAN \u540e\u518d\u8fde\u63a5"

    .line 815
    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/P4Link;->complete(Lorg/json/JSONObject;)V

    .line 816
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->pumpCmd()V

    return-void

    .line 819
    :cond_9
    iget-object v1, v0, Llocal/p4can/bluetooth/P4Link$CmdFrame;->done:Llocal/p4can/bluetooth/P4Link$FrameDone;

    if-eqz v1, :cond_a

    iget-object v0, v0, Llocal/p4can/bluetooth/P4Link$CmdFrame;->done:Llocal/p4can/bluetooth/P4Link$FrameDone;

    invoke-interface {v0, p1}, Llocal/p4can/bluetooth/P4Link$FrameDone;->onResult(I)V

    .line 820
    :cond_a
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->pumpCmd()V

    .line 821
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link;->update:Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;

    if-eqz p1, :cond_b

    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->pumpUpdate()V

    :cond_b
    return-void
.end method

.method private handleConnectionState(Landroid/bluetooth/BluetoothGatt;II)V
    .locals 3

    .line 638
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->gatt:Landroid/bluetooth/BluetoothGatt;

    if-eq p1, v0, :cond_0

    return-void

    :cond_0
    const/4 p1, 0x2

    const/4 v0, 0x0

    if-ne p3, p1, :cond_4

    if-nez p2, :cond_4

    .line 640
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link;->device:Landroid/bluetooth/BluetoothDevice;

    if-eqz p1, :cond_1

    .line 641
    iget-object p2, p0, Llocal/p4can/bluetooth/P4Link;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string p3, "lastPeripheralIdentifier"

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 642
    :cond_1
    iput-boolean v0, p0, Llocal/p4can/bluetooth/P4Link;->discoverCalled:Z

    const/16 p1, 0x17

    .line 643
    iput p1, p0, Llocal/p4can/bluetooth/P4Link;->negotiatedMtu:I

    const/16 p1, 0x14

    .line 644
    iput p1, p0, Llocal/p4can/bluetooth/P4Link;->maxPacket:I

    .line 645
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link;->gatt:Landroid/bluetooth/BluetoothGatt;

    if-nez p1, :cond_2

    return-void

    :cond_2
    const/16 p2, 0xf7

    .line 647
    :try_start_0
    invoke-virtual {p1, p2}, Landroid/bluetooth/BluetoothGatt;->requestMtu(I)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 648
    :catch_0
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link;->gatt:Landroid/bluetooth/BluetoothGatt;

    if-eqz v0, :cond_3

    .line 650
    iget-object p2, p0, Llocal/p4can/bluetooth/P4Link;->main:Landroid/os/Handler;

    new-instance p3, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda18;

    invoke-direct {p3, p0, p1}, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda18;-><init>(Llocal/p4can/bluetooth/P4Link;Landroid/bluetooth/BluetoothGatt;)V

    const-wide/16 v0, 0x2bc

    invoke-virtual {p2, p3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    .line 654
    :cond_3
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->discoverServicesNow()V

    goto :goto_1

    :cond_4
    if-eqz p3, :cond_5

    if-eqz p2, :cond_9

    .line 657
    :cond_5
    iget-boolean p1, p0, Llocal/p4can/bluetooth/P4Link;->otaFinished:Z

    if-eqz p1, :cond_6

    const-string p2, "\u56fa\u4ef6\u5df2\u5199\u5165\uff0c\u7b49\u5f85 P4 \u91cd\u542f"

    goto :goto_0

    :cond_6
    const-string p3, "\uff09"

    if-eqz p2, :cond_7

    .line 660
    iget-boolean v1, p0, Llocal/p4can/bluetooth/P4Link;->connected:Z

    if-nez v1, :cond_7

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u84dd\u7259\u8fde\u63a5\u5931\u8d25\uff08\u9519\u8bef "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_7
    if-eqz p2, :cond_8

    .line 661
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "P4-CAN \u5df2\u65ad\u5f00\u84dd\u7259\uff08\u9519\u8bef "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_8
    const-string p2, "P4-CAN \u5df2\u65ad\u5f00\u84dd\u7259"

    :goto_0
    xor-int/lit8 p3, p1, 0x1

    .line 663
    invoke-direct {p0, p2, p3}, Llocal/p4can/bluetooth/P4Link;->resetTo(Ljava/lang/String;Z)V

    if-eqz p1, :cond_9

    .line 665
    iput-boolean v0, p0, Llocal/p4can/bluetooth/P4Link;->otaFinished:Z

    .line 666
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link;->main:Landroid/os/Handler;

    new-instance p2, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda19;

    invoke-direct {p2, p0}, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda19;-><init>(Llocal/p4can/bluetooth/P4Link;)V

    const-wide/16 v0, 0xbb8

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_9
    :goto_1
    return-void
.end method

.method private handleDescriptorWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattDescriptor;I)V
    .locals 8

    .line 712
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->gatt:Landroid/bluetooth/BluetoothGatt;

    if-ne p1, v0, :cond_3

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattDescriptor;->getCharacteristic()Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 713
    :cond_0
    sget-object p1, Llocal/p4can/bluetooth/P4Link;->RESPONSE_UUID:Ljava/util/UUID;

    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattDescriptor;->getCharacteristic()Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object p2

    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    return-void

    :cond_1
    if-eqz p3, :cond_2

    const-string p1, "\u65e0\u6cd5\u8ba2\u9605\u56fa\u4ef6\u54cd\u5e94"

    const/4 p2, 0x1

    .line 714
    invoke-direct {p0, p1, p2}, Llocal/p4can/bluetooth/P4Link;->resetTo(Ljava/lang/String;Z)V

    return-void

    .line 715
    :cond_2
    new-instance p1, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda15;

    invoke-direct {p1, p0}, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda15;-><init>(Llocal/p4can/bluetooth/P4Link;)V

    const-wide/16 p2, 0x24

    invoke-direct {p0, p2, p3, p1}, Llocal/p4can/bluetooth/P4Link;->linkDeadline(JLjava/lang/Runnable;)V

    .line 716
    sget-object v1, Llocal/p4can/bluetooth/P4Link$Kind;->HELLO:Llocal/p4can/bluetooth/P4Link$Kind;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-string p1, "who\n"

    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    const-wide/16 v5, 0x7d00

    new-instance v7, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda16;

    invoke-direct {v7, p0}, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda16;-><init>(Llocal/p4can/bluetooth/P4Link;)V

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Llocal/p4can/bluetooth/P4Link;->start(Llocal/p4can/bluetooth/P4Link$Kind;IZLjava/util/List;JLlocal/p4can/bluetooth/P4Link$Reply;)V

    :cond_3
    :goto_0
    return-void
.end method

.method private handleNotify([B)V
    .locals 9

    .line 964
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->current:Llocal/p4can/bluetooth/P4Link$Request;

    if-nez v0, :cond_0

    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link;->update:Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;

    if-eqz v1, :cond_0

    .line 965
    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->trimLine([B)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/P4Link;->receiveUpdate(Ljava/lang/String;)V

    return-void

    :cond_0
    if-nez v0, :cond_1

    return-void

    .line 970
    :cond_1
    iget v1, v0, Llocal/p4can/bluetooth/P4Link$Request;->remaining:I

    const/4 v2, 0x0

    if-lez v1, :cond_3

    .line 971
    array-length v1, p1

    iget v3, v0, Llocal/p4can/bluetooth/P4Link$Request;->remaining:I

    if-le v1, v3, :cond_2

    const-string p1, "\u56fa\u4ef6\u54cd\u5e94\u957f\u5ea6\u5f02\u5e38"

    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/P4Link;->complete(Lorg/json/JSONObject;)V

    return-void

    .line 972
    :cond_2
    iget-object v1, v0, Llocal/p4can/bluetooth/P4Link$Request;->payload:Ljava/io/ByteArrayOutputStream;

    array-length v3, p1

    invoke-virtual {v1, p1, v2, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 973
    iget v1, v0, Llocal/p4can/bluetooth/P4Link$Request;->remaining:I

    array-length p1, p1

    sub-int/2addr v1, p1

    iput v1, v0, Llocal/p4can/bluetooth/P4Link$Request;->remaining:I

    return-void

    .line 976
    :cond_3
    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->trimLine([B)Ljava/lang/String;

    move-result-object p1

    const-string v1, "err"

    .line 977
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/P4Link;->complete(Lorg/json/JSONObject;)V

    return-void

    .line 978
    :cond_4
    sget-object v1, Llocal/p4can/bluetooth/P4Link$4;->$SwitchMap$local$p4can$bluetooth$P4Link$Kind:[I

    iget-object v3, v0, Llocal/p4can/bluetooth/P4Link$Request;->kind:Llocal/p4can/bluetooth/P4Link$Kind;

    invoke-virtual {v3}, Llocal/p4can/bluetooth/P4Link$Kind;->ordinal()I

    move-result v3

    aget v1, v1, v3

    const-string v3, "reply"

    const/4 v4, 0x1

    if-eq v1, v4, :cond_c

    const-string v5, " "

    const/4 v6, 0x2

    if-eq v1, v6, :cond_8

    const/4 v7, 0x3

    if-eq v1, v7, :cond_7

    const/4 v8, 0x4

    if-eq v1, v8, :cond_7

    const/4 v3, 0x5

    if-eq v1, v3, :cond_5

    goto/16 :goto_1

    .line 1010
    :cond_5
    invoke-virtual {p1, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1012
    :try_start_0
    array-length v1, p1

    if-lt v1, v7, :cond_d

    aget-object v1, p1, v2

    const-string v2, "j"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    aget-object v1, p1, v4

    .line 1013
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iget v2, v0, Llocal/p4can/bluetooth/P4Link$Request;->apiId:I

    if-ne v1, v2, :cond_d

    .line 1014
    array-length v1, p1

    if-ne v1, v8, :cond_6

    iget-object v1, v0, Llocal/p4can/bluetooth/P4Link$Request;->code:Ljava/lang/Integer;

    if-nez v1, :cond_6

    .line 1015
    aget-object v1, p1, v6

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 1016
    aget-object p1, p1, v7

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_d

    const/high16 v2, 0x40000

    if-gt p1, v2, :cond_d

    .line 1018
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, v0, Llocal/p4can/bluetooth/P4Link$Request;->code:Ljava/lang/Integer;

    .line 1019
    iput p1, v0, Llocal/p4can/bluetooth/P4Link$Request;->remaining:I

    goto/16 :goto_1

    .line 1021
    :cond_6
    array-length v1, p1

    if-ne v1, v7, :cond_d

    aget-object p1, p1, v6

    const-string v1, "end"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    iget-object p1, v0, Llocal/p4can/bluetooth/P4Link$Request;->code:Ljava/lang/Integer;

    if-eqz p1, :cond_d

    .line 1022
    invoke-direct {p0, v0}, Llocal/p4can/bluetooth/P4Link;->evaluateApiPayload(Llocal/p4can/bluetooth/P4Link$Request;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_2

    goto :goto_1

    :cond_7
    const-string v0, "ok"

    .line 1002
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1003
    invoke-static {}, Llocal/p4can/bluetooth/P4Link;->ok()Lorg/json/JSONObject;

    move-result-object v0

    .line 1004
    :try_start_1
    invoke-virtual {v0, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 1005
    :catch_0
    invoke-direct {p0, v0}, Llocal/p4can/bluetooth/P4Link;->complete(Lorg/json/JSONObject;)V

    goto :goto_1

    :cond_8
    const-string v0, "st "

    .line 988
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 989
    :cond_9
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 990
    invoke-virtual {p1, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 991
    :goto_0
    array-length v1, p1

    if-ge v4, v1, :cond_b

    .line 992
    aget-object v1, p1, v4

    const/16 v3, 0x3d

    invoke-virtual {v1, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-lez v1, :cond_a

    .line 993
    aget-object v3, p1, v4

    invoke-virtual {v3, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    aget-object v5, p1, v4

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v5, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 995
    :cond_b
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link;->status:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->clear()V

    .line 996
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link;->status:Ljava/util/LinkedHashMap;

    invoke-virtual {p1, v0}, Ljava/util/LinkedHashMap;->putAll(Ljava/util/Map;)V

    .line 997
    invoke-static {}, Llocal/p4can/bluetooth/P4Link;->ok()Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/P4Link;->complete(Lorg/json/JSONObject;)V

    goto :goto_1

    :cond_c
    const-string v0, "ok who "

    .line 980
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 981
    invoke-static {}, Llocal/p4can/bluetooth/P4Link;->ok()Lorg/json/JSONObject;

    move-result-object v0

    .line 982
    :try_start_2
    invoke-virtual {v0, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 983
    :catch_1
    invoke-direct {p0, v0}, Llocal/p4can/bluetooth/P4Link;->complete(Lorg/json/JSONObject;)V

    :catch_2
    :cond_d
    :goto_1
    return-void
.end method

.method private handleScanResult(Landroid/bluetooth/le/ScanResult;)V
    .locals 5

    .line 468
    iget v0, p0, Llocal/p4can/bluetooth/P4Link;->scanMode:I

    if-nez v0, :cond_0

    return-void

    .line 469
    :cond_0
    invoke-virtual {p1}, Landroid/bluetooth/le/ScanResult;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 471
    :cond_1
    invoke-virtual {p1}, Landroid/bluetooth/le/ScanResult;->getScanRecord()Landroid/bluetooth/le/ScanRecord;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 472
    invoke-virtual {v1}, Landroid/bluetooth/le/ScanRecord;->getDeviceName()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    if-nez v2, :cond_3

    .line 474
    :try_start_0
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    const-string v3, "P4-CAN"

    .line 476
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    if-eqz v1, :cond_5

    .line 477
    invoke-virtual {v1}, Landroid/bluetooth/le/ScanRecord;->getServiceUuids()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 478
    invoke-virtual {v1}, Landroid/bluetooth/le/ScanRecord;->getServiceUuids()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/ParcelUuid;

    .line 479
    sget-object v4, Llocal/p4can/bluetooth/P4Link;->SERVICE_UUID:Ljava/util/UUID;

    invoke-virtual {v3}, Landroid/os/ParcelUuid;->getUuid()Ljava/util/UUID;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v2, 0x1

    :cond_5
    if-nez v2, :cond_6

    return-void

    .line 483
    :cond_6
    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link;->found:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Llocal/p4can/bluetooth/P4Link$Candidate;

    invoke-virtual {p1}, Landroid/bluetooth/le/ScanResult;->getRssi()I

    move-result p1

    invoke-direct {v3, v0, p1}, Llocal/p4can/bluetooth/P4Link$Candidate;-><init>(Landroid/bluetooth/BluetoothDevice;I)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 484
    iget p1, p0, Llocal/p4can/bluetooth/P4Link;->scanMode:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_7

    .line 487
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->schedulePick()V

    :cond_7
    return-void
.end method

.method private handleServicesDiscovered(Landroid/bluetooth/BluetoothGatt;I)V
    .locals 6

    .line 677
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->gatt:Landroid/bluetooth/BluetoothGatt;

    if-eq p1, v0, :cond_0

    return-void

    :cond_0
    const-string v0, "\u627e\u4e0d\u5230 P4-CAN \u670d\u52a1"

    const/4 v1, 0x1

    if-eqz p2, :cond_1

    .line 678
    invoke-direct {p0, v0, v1}, Llocal/p4can/bluetooth/P4Link;->resetTo(Ljava/lang/String;Z)V

    return-void

    .line 679
    :cond_1
    sget-object p2, Llocal/p4can/bluetooth/P4Link;->SERVICE_UUID:Ljava/util/UUID;

    invoke-virtual {p1, p2}, Landroid/bluetooth/BluetoothGatt;->getService(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattService;

    move-result-object p2

    if-nez p2, :cond_2

    .line 680
    invoke-direct {p0, v0, v1}, Llocal/p4can/bluetooth/P4Link;->resetTo(Ljava/lang/String;Z)V

    return-void

    .line 681
    :cond_2
    sget-object v0, Llocal/p4can/bluetooth/P4Link;->COMMAND_UUID:Ljava/util/UUID;

    invoke-virtual {p2, v0}, Landroid/bluetooth/BluetoothGattService;->getCharacteristic(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object v0

    .line 682
    sget-object v2, Llocal/p4can/bluetooth/P4Link;->RESPONSE_UUID:Ljava/util/UUID;

    invoke-virtual {p2, v2}, Landroid/bluetooth/BluetoothGattService;->getCharacteristic(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object v2

    .line 683
    sget-object v3, Llocal/p4can/bluetooth/P4Link;->OTA_UUID:Ljava/util/UUID;

    invoke-virtual {p2, v3}, Landroid/bluetooth/BluetoothGattService;->getCharacteristic(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object p2

    const/4 v3, 0x0

    if-eqz v0, :cond_3

    .line 685
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I

    move-result v4

    and-int/lit8 v4, v4, 0x8

    if-eqz v4, :cond_3

    move v4, v1

    goto :goto_0

    :cond_3
    move v4, v3

    :goto_0
    if-eqz v4, :cond_b

    if-nez v2, :cond_4

    goto :goto_5

    :cond_4
    if-eqz p2, :cond_5

    .line 688
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I

    move-result v4

    and-int/lit8 v4, v4, 0x4

    if-eqz v4, :cond_5

    goto :goto_1

    :cond_5
    const/4 p2, 0x0

    .line 689
    :goto_1
    iput-object p2, p0, Llocal/p4can/bluetooth/P4Link;->updater:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 690
    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->writer:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 691
    iput-object v2, p0, Llocal/p4can/bluetooth/P4Link;->responseChar:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 692
    iget p2, p0, Llocal/p4can/bluetooth/P4Link;->negotiatedMtu:I

    add-int/lit8 p2, p2, -0x3

    const/16 v0, 0x14

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    const/16 v0, 0xbf

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    iput p2, p0, Llocal/p4can/bluetooth/P4Link;->maxPacket:I

    .line 694
    :try_start_0
    invoke-virtual {p1, v2, v1}, Landroid/bluetooth/BluetoothGatt;->setCharacteristicNotification(Landroid/bluetooth/BluetoothGattCharacteristic;Z)Z

    move-result p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move p2, v3

    .line 695
    :goto_2
    sget-object v0, Llocal/p4can/bluetooth/P4Link;->CCCD_UUID:Ljava/util/UUID;

    invoke-virtual {v2, v0}, Landroid/bluetooth/BluetoothGattCharacteristic;->getDescriptor(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattDescriptor;

    move-result-object v0

    const-string v2, "\u65e0\u6cd5\u8ba2\u9605\u56fa\u4ef6\u54cd\u5e94"

    if-eqz p2, :cond_a

    if-nez v0, :cond_6

    goto :goto_4

    .line 699
    :cond_6
    :try_start_1
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x21

    const/4 v5, 0x2

    if-lt p2, v4, :cond_7

    new-array p2, v5, [B

    .line 700
    fill-array-data p2, :array_0

    invoke-virtual {p1, v0, p2}, Landroid/bluetooth/BluetoothGatt;->writeDescriptor(Landroid/bluetooth/BluetoothGattDescriptor;[B)I

    move-result p1

    if-nez p1, :cond_8

    move v3, v1

    goto :goto_3

    :cond_7
    new-array p2, v5, [B

    .line 702
    fill-array-data p2, :array_1

    invoke-virtual {v0, p2}, Landroid/bluetooth/BluetoothGattDescriptor;->setValue([B)Z

    .line 703
    invoke-virtual {p1, v0}, Landroid/bluetooth/BluetoothGatt;->writeDescriptor(Landroid/bluetooth/BluetoothGattDescriptor;)Z

    move-result p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move v3, p1

    :catch_1
    :cond_8
    :goto_3
    if-nez v3, :cond_9

    .line 708
    invoke-direct {p0, v2, v1}, Llocal/p4can/bluetooth/P4Link;->resetTo(Ljava/lang/String;Z)V

    :cond_9
    return-void

    .line 696
    :cond_a
    :goto_4
    invoke-direct {p0, v2, v1}, Llocal/p4can/bluetooth/P4Link;->resetTo(Ljava/lang/String;Z)V

    return-void

    :cond_b
    :goto_5
    const-string p1, "\u56fa\u4ef6\u7f3a\u5c11 P4-CAN \u84dd\u7259\u7279\u5f81"

    .line 686
    invoke-direct {p0, p1, v1}, Llocal/p4can/bluetooth/P4Link;->resetTo(Ljava/lang/String;Z)V

    return-void

    nop

    :array_0
    .array-data 1
        0x1t
        0x0t
    .end array-data

    nop

    :array_1
    .array-data 1
        0x1t
        0x0t
    .end array-data
.end method

.method static synthetic lambda$finishScan$4(Llocal/p4can/bluetooth/P4Link$Candidate;Llocal/p4can/bluetooth/P4Link$Candidate;)I
    .locals 0

    .line 426
    iget p1, p1, Llocal/p4can/bluetooth/P4Link$Candidate;->rssi:I

    iget p0, p0, Llocal/p4can/bluetooth/P4Link$Candidate;->rssi:I

    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$route$0(Lorg/json/JSONObject;)V
    .locals 0

    return-void
.end method

.method private linkDeadline(JLjava/lang/Runnable;)V
    .locals 3

    .line 1350
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->cancelLinkTimer()V

    .line 1351
    iput-object p3, p0, Llocal/p4can/bluetooth/P4Link;->linkTimer:Ljava/lang/Runnable;

    .line 1352
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->main:Landroid/os/Handler;

    const-wide/16 v1, 0x3e8

    mul-long/2addr p1, v1

    invoke-virtual {v0, p3, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static ok()Lorg/json/JSONObject;
    .locals 3

    .line 1370
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "ok"

    const/4 v2, 0x1

    .line 1371
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object v0
.end method

.method private okState()Lorg/json/JSONObject;
    .locals 8

    .line 341
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "ok"

    const/4 v2, 0x1

    .line 343
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 344
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "connected"

    .line 345
    iget-boolean v4, p0, Llocal/p4can/bluetooth/P4Link;->connected:Z

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v3, "apiReady"

    .line 346
    iget-boolean v4, p0, Llocal/p4can/bluetooth/P4Link;->apiReady:Z

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v3, "busy"

    .line 347
    iget-object v4, p0, Llocal/p4can/bluetooth/P4Link;->current:Llocal/p4can/bluetooth/P4Link$Request;

    const/4 v5, 0x0

    if-nez v4, :cond_1

    iget-object v4, p0, Llocal/p4can/bluetooth/P4Link;->update:Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    move v4, v5

    goto :goto_1

    :cond_1
    :goto_0
    move v4, v2

    :goto_1
    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v3, "name"

    .line 348
    iget-boolean v4, p0, Llocal/p4can/bluetooth/P4Link;->connected:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v6, ""

    if-eqz v4, :cond_2

    :try_start_1
    const-string v4, "P4-CAN"

    goto :goto_2

    :cond_2
    move-object v4, v6

    :goto_2
    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "address"

    .line 349
    iget-boolean v4, p0, Llocal/p4can/bluetooth/P4Link;->connected:Z

    if-eqz v4, :cond_3

    const-string v6, "\u84dd\u7259\u76f4\u8fde"

    :cond_3
    invoke-virtual {v1, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "mtu"

    .line 350
    iget v4, p0, Llocal/p4can/bluetooth/P4Link;->maxPacket:I

    add-int/lit8 v4, v4, 0x3

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "status"

    .line 351
    new-instance v4, Lorg/json/JSONObject;

    new-instance v6, Ljava/util/LinkedHashMap;

    iget-object v7, p0, Llocal/p4can/bluetooth/P4Link;->status:Ljava/util/LinkedHashMap;

    invoke-direct {v6, v7}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    invoke-direct {v4, v6}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "error"

    .line 352
    iget-object v4, p0, Llocal/p4can/bluetooth/P4Link;->lastError:Ljava/lang/String;

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 353
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "active"

    .line 354
    iget-object v6, p0, Llocal/p4can/bluetooth/P4Link;->update:Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;

    if-eqz v6, :cond_4

    move v6, v2

    goto :goto_3

    :cond_4
    move v6, v5

    :goto_3
    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v4, "available"

    .line 355
    iget-object v6, p0, Llocal/p4can/bluetooth/P4Link;->updater:Landroid/bluetooth/BluetoothGattCharacteristic;

    if-eqz v6, :cond_5

    move v6, v2

    goto :goto_4

    :cond_5
    move v6, v5

    :goto_4
    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v4, "sent"

    .line 356
    iget v6, p0, Llocal/p4can/bluetooth/P4Link;->otaSent:I

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v4, "total"

    .line 357
    iget v6, p0, Llocal/p4can/bluetooth/P4Link;->otaTotal:I

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v4, "message"

    .line 358
    iget-object v6, p0, Llocal/p4can/bluetooth/P4Link;->otaMessage:Ljava/lang/String;

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "ota"

    .line 359
    invoke-virtual {v1, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "connecting"

    .line 360
    iget-boolean v4, p0, Llocal/p4can/bluetooth/P4Link;->connected:Z

    if-nez v4, :cond_6

    iget v4, p0, Llocal/p4can/bluetooth/P4Link;->scanMode:I

    if-nez v4, :cond_7

    iget-object v4, p0, Llocal/p4can/bluetooth/P4Link;->device:Landroid/bluetooth/BluetoothDevice;

    if-eqz v4, :cond_6

    goto :goto_5

    :cond_6
    move v2, v5

    :cond_7
    :goto_5
    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "log"

    .line 361
    new-instance v3, Lorg/json/JSONArray;

    iget-object v4, p0, Llocal/p4can/bluetooth/P4Link;->log:Ljava/util/List;

    invoke-direct {v3, v4}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "state"

    .line 362
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    return-object v0
.end method

.method private onRequestFrameDone(Llocal/p4can/bluetooth/P4Link$Request;I)V
    .locals 3

    .line 865
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->current:Llocal/p4can/bluetooth/P4Link$Request;

    if-eq v0, p1, :cond_0

    return-void

    :cond_0
    if-eqz p2, :cond_1

    .line 867
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u84dd\u7259\u5199\u5165\u5931\u8d25\uff08\u9519\u8bef "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "\uff09"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/P4Link;->complete(Lorg/json/JSONObject;)V

    return-void

    .line 870
    :cond_1
    iget-object p2, p1, Llocal/p4can/bluetooth/P4Link$Request;->kind:Llocal/p4can/bluetooth/P4Link$Kind;

    sget-object v0, Llocal/p4can/bluetooth/P4Link$Kind;->HELLO:Llocal/p4can/bluetooth/P4Link$Kind;

    if-ne p2, v0, :cond_2

    .line 871
    iget-object p2, p0, Llocal/p4can/bluetooth/P4Link;->main:Landroid/os/Handler;

    new-instance v0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0, p1}, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda12;-><init>(Llocal/p4can/bluetooth/P4Link;Llocal/p4can/bluetooth/P4Link$Request;)V

    const-wide/16 v1, 0x7d0

    invoke-virtual {p2, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    return-void
.end method

.method private otaCommand(Ljava/lang/String;)V
    .locals 4

    .line 1128
    new-instance v0, Llocal/p4can/bluetooth/P4Link$CmdFrame;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const-wide/16 v1, -0x1

    const/4 v3, 0x0

    invoke-direct {v0, p1, v1, v2, v3}, Llocal/p4can/bluetooth/P4Link$CmdFrame;-><init>([BJLlocal/p4can/bluetooth/P4Link$FrameDone;)V

    invoke-direct {p0, v0}, Llocal/p4can/bluetooth/P4Link;->enqueueCmd(Llocal/p4can/bluetooth/P4Link$CmdFrame;)V

    return-void
.end method

.method private pumpCmd()V
    .locals 4

    .line 770
    iget-boolean v0, p0, Llocal/p4can/bluetooth/P4Link;->cmdRetryHeld:Z

    if-nez v0, :cond_4

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->cmdInFlight:Llocal/p4can/bluetooth/P4Link$CmdFrame;

    if-nez v0, :cond_4

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->gatt:Landroid/bluetooth/BluetoothGatt;

    if-eqz v0, :cond_4

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->writer:Landroid/bluetooth/BluetoothGattCharacteristic;

    if-eqz v0, :cond_4

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->cmdQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 771
    :cond_0
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->cmdPumpRetry:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link;->main:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->cmdPumpRetry:Ljava/lang/Runnable;

    .line 772
    :cond_1
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->cmdQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llocal/p4can/bluetooth/P4Link$CmdFrame;

    .line 773
    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link;->writer:Landroid/bluetooth/BluetoothGattCharacteristic;

    iget-object v2, v0, Llocal/p4can/bluetooth/P4Link$CmdFrame;->data:[B

    const/4 v3, 0x2

    invoke-direct {p0, v1, v2, v3}, Llocal/p4can/bluetooth/P4Link;->writeChar(Landroid/bluetooth/BluetoothGattCharacteristic;[BI)I

    move-result v1

    if-eqz v1, :cond_3

    .line 775
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->cmdPumpRetry:Ljava/lang/Runnable;

    if-nez v0, :cond_2

    .line 776
    new-instance v0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda0;-><init>(Llocal/p4can/bluetooth/P4Link;)V

    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->cmdPumpRetry:Ljava/lang/Runnable;

    .line 777
    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link;->main:Landroid/os/Handler;

    const-wide/16 v2, 0xf

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    return-void

    .line 781
    :cond_3
    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link;->cmdQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    .line 782
    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->cmdInFlight:Llocal/p4can/bluetooth/P4Link$CmdFrame;

    :cond_4
    :goto_0
    return-void
.end method

.method private pumpUpdate()V
    .locals 9

    .line 1140
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->update:Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;

    if-eqz v0, :cond_c

    .line 1141
    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link;->gatt:Landroid/bluetooth/BluetoothGatt;

    if-eqz v1, :cond_c

    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link;->updater:Landroid/bluetooth/BluetoothGattCharacteristic;

    if-eqz v1, :cond_c

    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link;->current:Llocal/p4can/bluetooth/P4Link$Request;

    if-nez v1, :cond_c

    iget-boolean v1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->paused:Z

    if-nez v1, :cond_c

    iget-boolean v1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->waitingForStatus:Z

    if-eqz v1, :cond_0

    goto/16 :goto_5

    .line 1144
    :cond_0
    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link;->cmdInFlight:Llocal/p4can/bluetooth/P4Link$CmdFrame;

    if-nez v1, :cond_c

    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link;->cmdQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_5

    .line 1145
    :cond_1
    iget-boolean v1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->primed:Z

    const/4 v2, 0x0

    if-nez v1, :cond_4

    .line 1146
    iget v1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->cursor:I

    const-wide/16 v3, 0xc8

    if-nez v1, :cond_3

    .line 1147
    iget v1, p0, Llocal/p4can/bluetooth/P4Link;->otaOutstanding:I

    if-nez v1, :cond_2

    .line 1148
    invoke-direct {p0, v0, v2}, Llocal/p4can/bluetooth/P4Link;->sendUpdateFrame(Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;I)Z

    .line 1149
    new-instance v0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda3;-><init>(Llocal/p4can/bluetooth/P4Link;)V

    const-wide/16 v1, 0x226

    invoke-direct {p0, v1, v2, v0}, Llocal/p4can/bluetooth/P4Link;->scheduleUpdate(JLjava/lang/Runnable;)V

    goto :goto_0

    .line 1151
    :cond_2
    new-instance v0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda4;-><init>(Llocal/p4can/bluetooth/P4Link;)V

    invoke-direct {p0, v3, v4, v0}, Llocal/p4can/bluetooth/P4Link;->scheduleUpdate(JLjava/lang/Runnable;)V

    goto :goto_0

    .line 1154
    :cond_3
    new-instance v0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda4;-><init>(Llocal/p4can/bluetooth/P4Link;)V

    invoke-direct {p0, v3, v4, v0}, Llocal/p4can/bluetooth/P4Link;->scheduleUpdate(JLjava/lang/Runnable;)V

    :goto_0
    return-void

    .line 1158
    :cond_4
    iget v1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->cursor:I

    iget-object v3, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->data:[B

    array-length v3, v3

    if-ne v1, v3, :cond_5

    const-wide/32 v3, 0xafc8

    goto :goto_1

    :cond_5
    const-wide/16 v3, 0x2ee0

    .line 1159
    :goto_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    iget-wide v7, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->lastProgress:J

    sub-long/2addr v5, v7

    cmp-long v1, v5, v3

    if-lez v1, :cond_6

    .line 1160
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->queryUpdate()V

    return-void

    :cond_6
    :goto_2
    const/16 v1, 0x18

    if-ge v2, v1, :cond_9

    .line 1163
    iget v1, p0, Llocal/p4can/bluetooth/P4Link;->otaOutstanding:I

    const/4 v3, 0x6

    if-ge v1, v3, :cond_9

    .line 1164
    iget v1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->chunk:I

    iget-object v3, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->data:[B

    array-length v3, v3

    iget v4, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->cursor:I

    sub-int/2addr v3, v4

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 1165
    iget v3, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->cursor:I

    iget v4, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->written:I

    sub-int/2addr v3, v4

    rsub-int v3, v3, 0x1000

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-gtz v1, :cond_7

    goto :goto_3

    .line 1167
    :cond_7
    invoke-direct {p0, v0, v1}, Llocal/p4can/bluetooth/P4Link;->sendUpdateFrame(Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;I)Z

    move-result v1

    if-nez v1, :cond_8

    goto :goto_3

    :cond_8
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 1169
    :cond_9
    :goto_3
    iget v1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->cursor:I

    iget-object v2, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->data:[B

    array-length v2, v2

    if-ne v1, v2, :cond_a

    const-string v1, "\u6587\u4ef6\u5df2\u53d1\u9001\uff0c\u7b49\u5f85\u56fa\u4ef6\u6821\u9a8c\u4e0e\u91cd\u542f"

    iput-object v1, p0, Llocal/p4can/bluetooth/P4Link;->otaMessage:Ljava/lang/String;

    .line 1170
    :cond_a
    iget v1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->cursor:I

    iget-object v0, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->data:[B

    array-length v0, v0

    if-ne v1, v0, :cond_b

    const-wide/16 v0, 0x1f4

    goto :goto_4

    :cond_b
    const-wide/16 v0, 0x4b

    :goto_4
    new-instance v2, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda4;-><init>(Llocal/p4can/bluetooth/P4Link;)V

    invoke-direct {p0, v0, v1, v2}, Llocal/p4can/bluetooth/P4Link;->scheduleUpdate(JLjava/lang/Runnable;)V

    :cond_c
    :goto_5
    return-void
.end method

.method private queryUpdate()V
    .locals 3

    .line 1132
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->update:Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;

    if-eqz v0, :cond_1

    .line 1133
    iget-boolean v1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->waitingForStatus:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    .line 1134
    iput-boolean v1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->waitingForStatus:Z

    const-string v0, "ota status"

    .line 1135
    invoke-direct {p0, v0}, Llocal/p4can/bluetooth/P4Link;->otaCommand(Ljava/lang/String;)V

    .line 1136
    new-instance v0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda9;-><init>(Llocal/p4can/bluetooth/P4Link;)V

    const-wide/16 v1, 0x1388

    invoke-direct {p0, v1, v2, v0}, Llocal/p4can/bluetooth/P4Link;->scheduleUpdate(JLjava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private raw(Llocal/p4can/bluetooth/P4Link$Kind;Ljava/lang/String;JLlocal/p4can/bluetooth/P4Link$Reply;)V
    .locals 8

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 834
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\n"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    invoke-static {p2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    move-object v0, p0

    move-object v1, p1

    move-wide v5, p3

    move-object v7, p5

    invoke-direct/range {v0 .. v7}, Llocal/p4can/bluetooth/P4Link;->start(Llocal/p4can/bluetooth/P4Link$Kind;IZLjava/util/List;JLlocal/p4can/bluetooth/P4Link$Reply;)V

    return-void
.end method

.method private receiveUpdate(Ljava/lang/String;)V
    .locals 10

    .line 1192
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->update:Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v1, "ok ota done"

    .line 1194
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    .line 1195
    iget p1, p0, Llocal/p4can/bluetooth/P4Link;->otaTotal:I

    iput p1, p0, Llocal/p4can/bluetooth/P4Link;->otaSent:I

    .line 1196
    invoke-direct {p0, v2, v3}, Llocal/p4can/bluetooth/P4Link;->finishUpdate(Ljava/lang/String;Z)V

    return-void

    :cond_1
    const-string v1, "err ota"

    .line 1199
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v4, 0x0

    if-eqz v1, :cond_6

    const-string v1, "expect="

    .line 1200
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_4

    add-int/lit8 v1, v1, 0x7

    .line 1202
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    move v1, v4

    .line 1204
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v5, 0x30

    if-lt v2, v5, :cond_2

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v5, 0x39

    if-gt v2, v5, :cond_2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, -0x1

    if-lez v1, :cond_3

    .line 1206
    :try_start_0
    invoke-virtual {p1, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move v2, p1

    :catch_0
    :cond_3
    if-ltz v2, :cond_5

    .line 1207
    iget p1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->cursor:I

    if-gt v2, p1, :cond_5

    iget-boolean p1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->primed:Z

    if-eqz p1, :cond_5

    .line 1208
    iput v2, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->cursor:I

    .line 1209
    iget p1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->written:I

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->written:I

    .line 1210
    iput-boolean v3, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->paused:Z

    .line 1211
    iget-boolean p1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->waitingForStatus:Z

    if-nez p1, :cond_5

    .line 1212
    new-instance p1, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0}, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda6;-><init>(Llocal/p4can/bluetooth/P4Link;)V

    const-wide/16 v0, 0xc8

    invoke-direct {p0, v0, v1, p1}, Llocal/p4can/bluetooth/P4Link;->scheduleUpdate(JLjava/lang/Runnable;)V

    goto :goto_1

    .line 1222
    :cond_4
    invoke-direct {p0, p1, v3}, Llocal/p4can/bluetooth/P4Link;->finishUpdate(Ljava/lang/String;Z)V

    :cond_5
    :goto_1
    return-void

    :cond_6
    const-string v1, "p ota "

    .line 1227
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const-string v5, "ok ota status "

    .line 1228
    invoke-virtual {p1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v1, :cond_7

    if-nez v5, :cond_7

    return-void

    :cond_7
    const-string v1, " "

    .line 1231
    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v1, p1

    move v6, v4

    :goto_2
    const-string v7, "/"

    if-ge v6, v1, :cond_9

    aget-object v8, p1, v6

    .line 1232
    invoke-virtual {v8, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_8

    move-object v2, v8

    goto :goto_3

    :cond_8
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_9
    :goto_3
    if-nez v2, :cond_a

    return-void

    .line 1235
    :cond_a
    invoke-virtual {v2, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1236
    array-length v1, p1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_b

    return-void

    .line 1239
    :cond_b
    :try_start_1
    aget-object v1, p1, v4

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 1240
    aget-object p1, p1, v3

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 1242
    iget-object v6, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->data:[B

    array-length v6, v6

    if-ne p1, v6, :cond_16

    if-ltz v1, :cond_16

    if-le v1, p1, :cond_c

    goto/16 :goto_7

    :cond_c
    if-eqz v5, :cond_13

    .line 1244
    iget-boolean v6, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->waitingForStatus:Z

    if-eqz v6, :cond_13

    .line 1245
    iget-object v5, p0, Llocal/p4can/bluetooth/P4Link;->otaTimer:Ljava/lang/Runnable;

    if-eqz v5, :cond_d

    iget-object v6, p0, Llocal/p4can/bluetooth/P4Link;->main:Landroid/os/Handler;

    invoke-virtual {v6, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1246
    :cond_d
    iput-boolean v4, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->waitingForStatus:Z

    .line 1247
    iput-boolean v4, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->paused:Z

    .line 1248
    iget-boolean v5, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->primed:Z

    if-nez v5, :cond_10

    if-nez v1, :cond_f

    .line 1250
    iget p1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->primeAttempts:I

    add-int/2addr p1, v3

    iput p1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->primeAttempts:I

    .line 1251
    iget p1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->primeAttempts:I

    const/4 v1, 0x4

    if-lt p1, v1, :cond_e

    const-string p1, "\u56fa\u4ef6\u6ca1\u6709\u5199\u5165\u9996\u5305"

    .line 1252
    invoke-direct {p0, p1, v3}, Llocal/p4can/bluetooth/P4Link;->finishUpdate(Ljava/lang/String;Z)V

    return-void

    .line 1255
    :cond_e
    iget p1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->chunk:I

    div-int/2addr p1, v2

    const/16 v1, 0x10

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->chunk:I

    .line 1256
    iput v4, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->cursor:I

    .line 1257
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->pumpUpdate()V

    return-void

    .line 1260
    :cond_f
    iput-boolean v3, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->primed:Z

    goto :goto_5

    .line 1261
    :cond_10
    iget v2, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->written:I

    if-gt v1, v2, :cond_12

    if-ne v1, p1, :cond_11

    const-string p1, "\u672a\u6536\u5230\u5347\u7ea7\u5b8c\u6210\u786e\u8ba4\uff0c\u8bf7\u91cd\u65b0\u8fde\u63a5\u68c0\u67e5\u56fa\u4ef6\u7248\u672c"

    goto :goto_4

    :cond_11
    const-string p1, "\u56fa\u4ef6\u5199\u5165\u8fdb\u5ea6\u505c\u6b62"

    .line 1262
    :goto_4
    invoke-direct {p0, p1, v3}, Llocal/p4can/bluetooth/P4Link;->finishUpdate(Ljava/lang/String;Z)V

    return-void

    .line 1265
    :cond_12
    :goto_5
    iput v1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->cursor:I

    goto :goto_6

    :cond_13
    if-eqz v5, :cond_14

    return-void

    .line 1270
    :cond_14
    :goto_6
    iget p1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->written:I

    if-le v1, p1, :cond_15

    .line 1271
    iput v1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->written:I

    .line 1272
    iput v1, p0, Llocal/p4can/bluetooth/P4Link;->otaSent:I

    .line 1273
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->lastProgress:J

    const-string p1, "\u6b63\u5728\u5199\u5165\u56fa\u4ef6"

    .line 1274
    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link;->otaMessage:Ljava/lang/String;

    .line 1276
    :cond_15
    iget-boolean p1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->primed:Z

    if-eqz p1, :cond_16

    iget-boolean p1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->waitingForStatus:Z

    if-nez p1, :cond_16

    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->pumpUpdate()V

    :catch_1
    :cond_16
    :goto_7
    return-void
.end method

.method private record(Ljava/lang/String;)V
    .locals 1

    .line 1363
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->log:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1364
    :goto_0
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link;->log:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/16 v0, 0x1e

    if-le p1, v0, :cond_0

    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link;->log:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method

.method private removeQueuedFrames(J)V
    .locals 5

    .line 825
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    .line 826
    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link;->cmdQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llocal/p4can/bluetooth/P4Link$CmdFrame;

    iget-wide v3, v2, Llocal/p4can/bluetooth/P4Link$CmdFrame;->owner:J

    cmp-long v3, v3, p1

    if-eqz v3, :cond_0

    invoke-virtual {v0, v2}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    goto :goto_0

    .line 827
    :cond_1
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link;->cmdQueue:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->clear()V

    .line 828
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link;->cmdQueue:Ljava/util/ArrayDeque;

    invoke-virtual {p1, v0}, Ljava/util/ArrayDeque;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method private resetTo(Ljava/lang/String;Z)V
    .locals 7

    .line 1299
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->adapter:Landroid/bluetooth/BluetoothAdapter;

    if-nez v0, :cond_0

    return-void

    .line 1300
    :cond_0
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->stopScanInternal()V

    .line 1301
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->clearPick()V

    const/4 v0, 0x0

    .line 1302
    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->preferredAddress:Ljava/lang/String;

    .line 1303
    iget-wide v1, p0, Llocal/p4can/bluetooth/P4Link;->linkEpoch:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Llocal/p4can/bluetooth/P4Link;->linkEpoch:J

    .line 1304
    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link;->update:Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-direct {p0, p1, v2}, Llocal/p4can/bluetooth/P4Link;->finishUpdate(Ljava/lang/String;Z)V

    .line 1305
    :cond_1
    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link;->gatt:Landroid/bluetooth/BluetoothGatt;

    if-eqz v1, :cond_2

    .line 1307
    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->gatt:Landroid/bluetooth/BluetoothGatt;

    .line 1308
    :try_start_0
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothGatt;->disconnect()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1309
    :catch_0
    :try_start_1
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothGatt;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 1311
    :catch_1
    :cond_2
    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->device:Landroid/bluetooth/BluetoothDevice;

    .line 1312
    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->writer:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 1313
    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->responseChar:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 1314
    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->updater:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 1315
    iput-boolean v2, p0, Llocal/p4can/bluetooth/P4Link;->connected:Z

    .line 1316
    iput-boolean v2, p0, Llocal/p4can/bluetooth/P4Link;->apiReady:Z

    const/4 v1, 0x1

    .line 1317
    iput-boolean v1, p0, Llocal/p4can/bluetooth/P4Link;->discoverCalled:Z

    .line 1318
    iget-object v5, p0, Llocal/p4can/bluetooth/P4Link;->status:Ljava/util/LinkedHashMap;

    invoke-virtual {v5}, Ljava/util/LinkedHashMap;->clear()V

    if-eqz p2, :cond_3

    move-object p2, p1

    goto :goto_0

    :cond_3
    const-string p2, ""

    .line 1319
    :goto_0
    iput-object p2, p0, Llocal/p4can/bluetooth/P4Link;->lastError:Ljava/lang/String;

    .line 1320
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->cancelLinkTimer()V

    .line 1321
    iget-object p2, p0, Llocal/p4can/bluetooth/P4Link;->requestTimer:Ljava/lang/Runnable;

    if-eqz p2, :cond_4

    iget-object v5, p0, Llocal/p4can/bluetooth/P4Link;->main:Landroid/os/Handler;

    invoke-virtual {v5, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->requestTimer:Ljava/lang/Runnable;

    .line 1322
    :cond_4
    iget-object p2, p0, Llocal/p4can/bluetooth/P4Link;->cmdPumpRetry:Ljava/lang/Runnable;

    if-eqz p2, :cond_5

    iget-object v5, p0, Llocal/p4can/bluetooth/P4Link;->main:Landroid/os/Handler;

    invoke-virtual {v5, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->cmdPumpRetry:Ljava/lang/Runnable;

    .line 1323
    :cond_5
    iget-object p2, p0, Llocal/p4can/bluetooth/P4Link;->cmdQueue:Ljava/util/ArrayDeque;

    invoke-virtual {p2}, Ljava/util/ArrayDeque;->clear()V

    .line 1324
    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->cmdInFlight:Llocal/p4can/bluetooth/P4Link$CmdFrame;

    .line 1325
    iput-boolean v2, p0, Llocal/p4can/bluetooth/P4Link;->cmdRetryHeld:Z

    .line 1326
    iget-wide v5, p0, Llocal/p4can/bluetooth/P4Link;->linkEpoch:J

    add-long/2addr v5, v3

    iput-wide v5, p0, Llocal/p4can/bluetooth/P4Link;->linkEpoch:J

    .line 1327
    iget p2, p0, Llocal/p4can/bluetooth/P4Link;->scanMode:I

    if-ne p2, v1, :cond_6

    .line 1328
    iget-object p2, p0, Llocal/p4can/bluetooth/P4Link;->browseReply:Llocal/p4can/bluetooth/P4Link$Reply;

    .line 1329
    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->browseReply:Llocal/p4can/bluetooth/P4Link$Reply;

    .line 1330
    iput v2, p0, Llocal/p4can/bluetooth/P4Link;->scanMode:I

    if-eqz p2, :cond_6

    .line 1331
    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-interface {p2, v1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    .line 1333
    :cond_6
    iput v2, p0, Llocal/p4can/bluetooth/P4Link;->scanMode:I

    .line 1334
    iget-object p2, p0, Llocal/p4can/bluetooth/P4Link;->connectReply:Llocal/p4can/bluetooth/P4Link$Reply;

    .line 1335
    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->connectReply:Llocal/p4can/bluetooth/P4Link$Reply;

    .line 1336
    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-direct {p0, v0}, Llocal/p4can/bluetooth/P4Link;->complete(Lorg/json/JSONObject;)V

    if-eqz p2, :cond_7

    .line 1337
    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {p2, v0}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    .line 1338
    :cond_7
    iget-object p2, p0, Llocal/p4can/bluetooth/P4Link;->adapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {p2}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result p2

    if-eqz p2, :cond_8

    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/P4Link;->record(Ljava/lang/String;)V

    .line 1339
    :cond_8
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link;->otaStateListener:Ljava/lang/Runnable;

    if-eqz p1, :cond_9

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_9
    return-void
.end method

.method private schedulePick()V
    .locals 4

    .line 492
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->pickWork:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    return-void

    .line 493
    :cond_0
    new-instance v0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0}, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda11;-><init>(Llocal/p4can/bluetooth/P4Link;)V

    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->pickWork:Ljava/lang/Runnable;

    .line 511
    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link;->main:Landroid/os/Handler;

    const-wide/16 v2, 0x640

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private scheduleUpdate(JLjava/lang/Runnable;)V
    .locals 2

    .line 1119
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->otaTimer:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link;->main:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1120
    :cond_0
    new-instance v0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p3}, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda2;-><init>(Llocal/p4can/bluetooth/P4Link;Ljava/lang/Runnable;)V

    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->otaTimer:Ljava/lang/Runnable;

    .line 1124
    iget-object p3, p0, Llocal/p4can/bluetooth/P4Link;->main:Landroid/os/Handler;

    invoke-virtual {p3, v0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private sendUpdateFrame(Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;I)Z
    .locals 7

    .line 1174
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->gatt:Landroid/bluetooth/BluetoothGatt;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->updater:Landroid/bluetooth/BluetoothGattCharacteristic;

    if-nez v0, :cond_0

    goto :goto_1

    .line 1175
    :cond_0
    iget v0, p1, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->cursor:I

    .line 1176
    iget-object v2, p1, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->data:[B

    array-length v2, v2

    if-lez p2, :cond_1

    goto :goto_0

    :cond_1
    iget p2, p1, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->chunk:I

    :goto_0
    add-int/2addr p2, v0

    invoke-static {v2, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    if-gt p2, v0, :cond_2

    return v1

    :cond_2
    sub-int v2, p2, v0

    add-int/lit8 v3, v2, 0x4

    .line 1178
    new-array v3, v3, [B

    and-int/lit16 v4, v0, 0xff

    int-to-byte v4, v4

    .line 1179
    aput-byte v4, v3, v1

    ushr-int/lit8 v4, v0, 0x8

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    const/4 v5, 0x1

    .line 1180
    aput-byte v4, v3, v5

    ushr-int/lit8 v4, v0, 0x10

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    const/4 v6, 0x2

    .line 1181
    aput-byte v4, v3, v6

    ushr-int/lit8 v4, v0, 0x18

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    const/4 v6, 0x3

    .line 1182
    aput-byte v4, v3, v6

    .line 1183
    iget-object v4, p1, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->data:[B

    const/4 v6, 0x4

    invoke-static {v4, v0, v3, v6, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1184
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->updater:Landroid/bluetooth/BluetoothGattCharacteristic;

    invoke-direct {p0, v0, v3, v5}, Llocal/p4can/bluetooth/P4Link;->writeChar(Landroid/bluetooth/BluetoothGattCharacteristic;[BI)I

    move-result v0

    if-eqz v0, :cond_3

    return v1

    .line 1186
    :cond_3
    iput p2, p1, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->cursor:I

    .line 1187
    iget p1, p0, Llocal/p4can/bluetooth/P4Link;->otaOutstanding:I

    add-int/2addr p1, v5

    iput p1, p0, Llocal/p4can/bluetooth/P4Link;->otaOutstanding:I

    return v5

    :cond_4
    :goto_1
    return v1
.end method

.method private start(Llocal/p4can/bluetooth/P4Link$Kind;IZLjava/util/List;JLlocal/p4can/bluetooth/P4Link$Reply;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Llocal/p4can/bluetooth/P4Link$Kind;",
            "IZ",
            "Ljava/util/List<",
            "[B>;J",
            "Llocal/p4can/bluetooth/P4Link$Reply;",
            ")V"
        }
    .end annotation

    .line 838
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->current:Llocal/p4can/bluetooth/P4Link$Request;

    if-nez v0, :cond_4

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->device:Landroid/bluetooth/BluetoothDevice;

    if-eqz v0, :cond_4

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->writer:Landroid/bluetooth/BluetoothGattCharacteristic;

    if-nez v0, :cond_0

    goto :goto_1

    .line 842
    :cond_0
    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 843
    array-length v1, v1

    iget v2, p0, Llocal/p4can/bluetooth/P4Link;->maxPacket:I

    if-le v1, v2, :cond_1

    const-string p1, "\u8bf7\u6c42\u8d85\u8fc7 P4 \u5f53\u524d\u84dd\u7259\u5355\u5305\u957f\u5ea6"

    .line 844
    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p7, p1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    return-void

    .line 848
    :cond_2
    new-instance v7, Llocal/p4can/bluetooth/P4Link$Request;

    iget-wide v0, p0, Llocal/p4can/bluetooth/P4Link;->requestSeq:J

    const-wide/16 v2, 0x1

    add-long v1, v0, v2

    iput-wide v1, p0, Llocal/p4can/bluetooth/P4Link;->requestSeq:J

    move-object v0, v7

    move-object v3, p1

    move-object v4, p7

    move v5, p2

    move v6, p3

    invoke-direct/range {v0 .. v6}, Llocal/p4can/bluetooth/P4Link$Request;-><init>(JLlocal/p4can/bluetooth/P4Link$Kind;Llocal/p4can/bluetooth/P4Link$Reply;IZ)V

    .line 849
    iput-object v7, p0, Llocal/p4can/bluetooth/P4Link;->current:Llocal/p4can/bluetooth/P4Link$Request;

    const/4 p1, 0x0

    .line 850
    iput p1, p0, Llocal/p4can/bluetooth/P4Link;->pairAttempts:I

    .line 851
    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [B

    .line 852
    new-instance p3, Llocal/p4can/bluetooth/P4Link$CmdFrame;

    iget-wide v0, v7, Llocal/p4can/bluetooth/P4Link$Request;->id:J

    new-instance p4, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda7;

    invoke-direct {p4, p0, v7}, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda7;-><init>(Llocal/p4can/bluetooth/P4Link;Llocal/p4can/bluetooth/P4Link$Request;)V

    invoke-direct {p3, p2, v0, v1, p4}, Llocal/p4can/bluetooth/P4Link$CmdFrame;-><init>([BJLlocal/p4can/bluetooth/P4Link$FrameDone;)V

    invoke-direct {p0, p3}, Llocal/p4can/bluetooth/P4Link;->enqueueCmd(Llocal/p4can/bluetooth/P4Link$CmdFrame;)V

    goto :goto_0

    .line 854
    :cond_3
    new-instance p1, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda8;

    invoke-direct {p1, p0, v7}, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda8;-><init>(Llocal/p4can/bluetooth/P4Link;Llocal/p4can/bluetooth/P4Link$Request;)V

    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link;->requestTimer:Ljava/lang/Runnable;

    .line 861
    iget-object p2, p0, Llocal/p4can/bluetooth/P4Link;->main:Landroid/os/Handler;

    invoke-virtual {p2, p1, p5, p6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_4
    :goto_1
    const-string p1, "\u84dd\u7259\u672a\u8fde\u63a5\u6216\u901a\u9053\u6b63\u5fd9"

    .line 839
    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p7, p1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    return-void
.end method

.method private stopScanInternal()V
    .locals 2

    .line 410
    iget-boolean v0, p0, Llocal/p4can/bluetooth/P4Link;->scanning:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->scanner:Landroid/bluetooth/le/BluetoothLeScanner;

    if-eqz v0, :cond_0

    .line 411
    :try_start_0
    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link;->scanCallback:Landroid/bluetooth/le/ScanCallback;

    invoke-virtual {v0, v1}, Landroid/bluetooth/le/BluetoothLeScanner;->stopScan(Landroid/bluetooth/le/ScanCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const/4 v0, 0x0

    .line 413
    iput-boolean v0, p0, Llocal/p4can/bluetooth/P4Link;->scanning:Z

    return-void
.end method

.method private static trimLine([B)Ljava/lang/String;
    .locals 4

    .line 957
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x20

    if-ge v1, v0, :cond_0

    .line 958
    aget-byte v3, p0, v1

    and-int/lit16 v3, v3, 0xff

    if-gt v3, v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    if-le v0, v1, :cond_1

    add-int/lit8 v3, v0, -0x1

    .line 959
    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    if-gt v3, v2, :cond_1

    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    .line 960
    :cond_1
    new-instance v2, Ljava/lang/String;

    sub-int/2addr v0, v1

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p0, v1, v0, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v2
.end method

.method private writeChar(Landroid/bluetooth/BluetoothGattCharacteristic;[BI)I
    .locals 4

    .line 578
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->gatt:Landroid/bluetooth/BluetoothGatt;

    const/4 v1, -0x1

    if-eqz v0, :cond_2

    if-eqz p1, :cond_2

    if-nez p2, :cond_0

    goto :goto_0

    .line 581
    :cond_0
    :try_start_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-lt v2, v3, :cond_1

    .line 582
    invoke-virtual {v0, p1, p2, p3}, Landroid/bluetooth/BluetoothGatt;->writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;[BI)I

    move-result p1

    return p1

    .line 584
    :cond_1
    invoke-virtual {p1, p3}, Landroid/bluetooth/BluetoothGattCharacteristic;->setWriteType(I)V

    .line 585
    invoke-virtual {p1, p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->setValue([B)Z

    .line 586
    invoke-virtual {v0, p1}, Landroid/bluetooth/BluetoothGatt;->writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_2

    const/4 v1, 0x0

    :catch_0
    :cond_2
    :goto_0
    return v1
.end method


# virtual methods
.method adapterEnabled()Z
    .locals 1

    .line 239
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->adapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method beginUpdate([BLlocal/p4can/bluetooth/P4Link$Reply;)V
    .locals 8

    .line 1068
    invoke-virtual {p0}, Llocal/p4can/bluetooth/P4Link;->canUpdate()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->device:Landroid/bluetooth/BluetoothDevice;

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 1069
    :cond_0
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->current:Llocal/p4can/bluetooth/P4Link$Request;

    if-eqz v0, :cond_1

    iget-object v0, v0, Llocal/p4can/bluetooth/P4Link$Request;->kind:Llocal/p4can/bluetooth/P4Link$Kind;

    sget-object v1, Llocal/p4can/bluetooth/P4Link$Kind;->STATUS:Llocal/p4can/bluetooth/P4Link$Kind;

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->statusWaiter:Ljava/lang/Runnable;

    if-nez v0, :cond_1

    .line 1070
    new-instance v0, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0, p1, p2}, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda20;-><init>(Llocal/p4can/bluetooth/P4Link;[BLlocal/p4can/bluetooth/P4Link$Reply;)V

    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->statusWaiter:Ljava/lang/Runnable;

    return-void

    .line 1073
    :cond_1
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->current:Llocal/p4can/bluetooth/P4Link$Request;

    if-eqz v0, :cond_2

    const-string p1, "\u84dd\u7259\u6b63\u5fd9\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p2, p1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    return-void

    .line 1075
    :cond_2
    new-instance v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;

    invoke-direct {v0, p1}, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;-><init>([B)V

    .line 1076
    iget v1, p0, Llocal/p4can/bluetooth/P4Link;->negotiatedMtu:I

    add-int/lit8 v1, v1, -0x3

    const/16 v2, 0x14

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/lit8 v1, v1, -0x4

    const/16 v2, 0x1e0

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->chunk:I

    .line 1077
    iget v1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->chunk:I

    const/16 v2, 0x10

    if-ge v1, v2, :cond_3

    const-string p1, "\u84dd\u7259\u5199\u5165\u957f\u5ea6\u4e0d\u8db3"

    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p2, p1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    return-void

    :cond_3
    const/4 v1, 0x0

    .line 1079
    iput-boolean v1, p0, Llocal/p4can/bluetooth/P4Link;->otaFinished:Z

    .line 1080
    iput v1, p0, Llocal/p4can/bluetooth/P4Link;->otaSent:I

    .line 1081
    array-length v2, p1

    iput v2, p0, Llocal/p4can/bluetooth/P4Link;->otaTotal:I

    const-string v2, "\u6b63\u5728\u51c6\u5907\u5347\u7ea7"

    .line 1082
    iput-object v2, p0, Llocal/p4can/bluetooth/P4Link;->otaMessage:Ljava/lang/String;

    .line 1083
    iput v1, p0, Llocal/p4can/bluetooth/P4Link;->otaOutstanding:I

    .line 1084
    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->update:Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;

    .line 1085
    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link;->otaStateListener:Ljava/lang/Runnable;

    if-eqz v1, :cond_4

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 1087
    :cond_4
    new-instance v1, Ljava/util/zip/CRC32;

    invoke-direct {v1}, Ljava/util/zip/CRC32;-><init>()V

    .line 1088
    invoke-virtual {v1, p1}, Ljava/util/zip/CRC32;->update([B)V

    .line 1089
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "%08X"

    invoke-static {v2, v3, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 1091
    sget-object v3, Llocal/p4can/bluetooth/P4Link$Kind;->OTA_BEGIN:Llocal/p4can/bluetooth/P4Link$Kind;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "ota begin size="

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p1, p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " crc="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-wide/16 v5, 0x1388

    new-instance v7, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda21;

    invoke-direct {v7, p0, v0, p2}, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda21;-><init>(Llocal/p4can/bluetooth/P4Link;Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;Llocal/p4can/bluetooth/P4Link$Reply;)V

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Llocal/p4can/bluetooth/P4Link;->raw(Llocal/p4can/bluetooth/P4Link$Kind;Ljava/lang/String;JLlocal/p4can/bluetooth/P4Link$Reply;)V

    return-void

    :cond_5
    :goto_0
    const-string p1, "\u84dd\u7259 OTA \u901a\u9053\u672a\u5c31\u7eea"

    .line 1068
    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p2, p1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    return-void
.end method

.method canUpdate()Z
    .locals 1

    .line 1063
    iget-boolean v0, p0, Llocal/p4can/bluetooth/P4Link;->connected:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->updater:Landroid/bluetooth/BluetoothGattCharacteristic;

    if-eqz v0, :cond_0

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->update:Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method close()V
    .locals 2

    .line 214
    :try_start_0
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->context:Landroid/content/Context;

    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link;->adapterReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 215
    :catch_0
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->cancelAllTimers()V

    .line 216
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->stopScanInternal()V

    .line 217
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->gatt:Landroid/bluetooth/BluetoothGatt;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 218
    :try_start_1
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGatt;->disconnect()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 219
    :catch_1
    :try_start_2
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->gatt:Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGatt;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 220
    :catch_2
    iput-object v1, p0, Llocal/p4can/bluetooth/P4Link;->gatt:Landroid/bluetooth/BluetoothGatt;

    .line 222
    :cond_0
    iput-object v1, p0, Llocal/p4can/bluetooth/P4Link;->current:Llocal/p4can/bluetooth/P4Link$Request;

    .line 223
    iput-object v1, p0, Llocal/p4can/bluetooth/P4Link;->update:Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;

    .line 224
    iput-object v1, p0, Llocal/p4can/bluetooth/P4Link;->device:Landroid/bluetooth/BluetoothDevice;

    const/4 v0, 0x0

    .line 225
    iput-boolean v0, p0, Llocal/p4can/bluetooth/P4Link;->connected:Z

    return-void
.end method

.method hasPermissions()Z
    .locals 4

    .line 231
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lt v0, v1, :cond_1

    .line 232
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->context:Landroid/content/Context;

    const-string v1, "android.permission.BLUETOOTH_SCAN"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->context:Landroid/content/Context;

    const-string v1, "android.permission.BLUETOOTH_CONNECT"

    .line 233
    invoke-virtual {v0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    return v2

    .line 235
    :cond_1
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->context:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    move v2, v3

    :goto_1
    return v2
.end method

.method synthetic lambda$api$15$local-p4can-bluetooth-P4Link(Llocal/p4can/bluetooth/P4Link$Reply;Ljava/util/List;ILjava/lang/String;)V
    .locals 8

    .line 935
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->current:Llocal/p4can/bluetooth/P4Link$Request;

    if-nez v0, :cond_3

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->device:Landroid/bluetooth/BluetoothDevice;

    if-eqz v0, :cond_3

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->writer:Landroid/bluetooth/BluetoothGattCharacteristic;

    if-nez v0, :cond_0

    goto :goto_0

    .line 939
    :cond_0
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 940
    array-length v1, v1

    iget v2, p0, Llocal/p4can/bluetooth/P4Link;->maxPacket:I

    if-le v1, v2, :cond_1

    const-string p2, "\u8bf7\u6c42\u8d85\u8fc7 P4 \u5f53\u524d\u84dd\u7259\u5355\u5305\u957f\u5ea6"

    .line 941
    invoke-static {p2}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-interface {p1, p2}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    return-void

    .line 945
    :cond_2
    sget-object v1, Llocal/p4can/bluetooth/P4Link$Kind;->API:Llocal/p4can/bluetooth/P4Link$Kind;

    const-string v0, "/api/system/boot-capture.csv"

    invoke-virtual {p4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-wide/16 v5, 0x61a8

    move-object v0, p0

    move v2, p3

    move-object v4, p2

    move-object v7, p1

    invoke-direct/range {v0 .. v7}, Llocal/p4can/bluetooth/P4Link;->start(Llocal/p4can/bluetooth/P4Link$Kind;IZLjava/util/List;JLlocal/p4can/bluetooth/P4Link$Reply;)V

    return-void

    :cond_3
    :goto_0
    const-string p2, "\u84dd\u7259\u672a\u8fde\u63a5\u6216\u901a\u9053\u6b63\u5fd9"

    .line 936
    invoke-static {p2}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-interface {p1, p2}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$beginUpdate$16$local-p4can-bluetooth-P4Link([BLlocal/p4can/bluetooth/P4Link$Reply;)V
    .locals 0

    .line 1070
    invoke-virtual {p0, p1, p2}, Llocal/p4can/bluetooth/P4Link;->beginUpdate([BLlocal/p4can/bluetooth/P4Link$Reply;)V

    return-void
.end method

.method synthetic lambda$beginUpdate$17$local-p4can-bluetooth-P4Link(Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;Llocal/p4can/bluetooth/P4Link$Reply;Lorg/json/JSONObject;)V
    .locals 4

    .line 1092
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->update:Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;

    if-eq v0, p1, :cond_1

    .line 1093
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link;->otaMessage:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "\u5347\u7ea7\u5df2\u4e2d\u6b62"

    goto :goto_0

    :cond_0
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link;->otaMessage:Ljava/lang/String;

    :goto_0
    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p2, p1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    return-void

    :cond_1
    const-string v0, "reply"

    const/4 v1, 0x0

    .line 1096
    invoke-virtual {p3, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    const-string p1, "error"

    const-string v0, "\u56fa\u4ef6\u62d2\u7edd\u5347\u7ea7"

    .line 1098
    invoke-virtual {p3, p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x1

    .line 1099
    invoke-direct {p0, p1, p3}, Llocal/p4can/bluetooth/P4Link;->finishUpdate(Ljava/lang/String;Z)V

    .line 1100
    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p2, p1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    return-void

    :cond_2
    const-string p3, " "

    .line 1103
    invoke-virtual {v0, p3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p3

    array-length v0, p3

    const/4 v1, 0x0

    :goto_1
    if-ge v1, v0, :cond_4

    aget-object v2, p3, v1

    const-string v3, "mtu="

    .line 1104
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    const/4 v3, 0x4

    .line 1106
    :try_start_0
    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/16 v3, 0x17

    if-lt v2, v3, :cond_3

    .line 1107
    iget v3, p1, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->chunk:I

    add-int/lit8 v2, v2, -0x7

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    iput v2, p1, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->chunk:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_4
    const-string p1, "\u5f00\u59cb\u84dd\u7259 OTA"

    .line 1111
    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/P4Link;->record(Ljava/lang/String;)V

    const-string p1, "\u6b63\u5728\u68c0\u67e5\u9996\u5305"

    .line 1112
    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link;->otaMessage:Ljava/lang/String;

    .line 1113
    invoke-static {}, Llocal/p4can/bluetooth/P4Link;->ok()Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p2, p1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    .line 1114
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->pumpUpdate()V

    return-void
.end method

.method synthetic lambda$connect$6$local-p4can-bluetooth-P4Link(Landroid/bluetooth/BluetoothDevice;)V
    .locals 1

    .line 564
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->device:Landroid/bluetooth/BluetoothDevice;

    if-ne v0, p1, :cond_0

    const-string p1, "\u8fde\u63a5\u8d85\u65f6\uff0c\u8bf7\u786e\u8ba4 F50 \u5df2\u65ad\u5f00\u84dd\u7259"

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Llocal/p4can/bluetooth/P4Link;->resetTo(Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method

.method synthetic lambda$handleCmdWrite$11$local-p4can-bluetooth-P4Link(JLlocal/p4can/bluetooth/P4Link$CmdFrame;)V
    .locals 2

    .line 0
    const/4 v0, 0x0

    .line 808
    iput-boolean v0, p0, Llocal/p4can/bluetooth/P4Link;->cmdRetryHeld:Z

    .line 809
    iget-wide v0, p0, Llocal/p4can/bluetooth/P4Link;->linkEpoch:J

    cmp-long p1, p1, v0

    if-nez p1, :cond_1

    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link;->gatt:Landroid/bluetooth/BluetoothGatt;

    if-eqz p1, :cond_1

    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link;->writer:Landroid/bluetooth/BluetoothGattCharacteristic;

    if-nez p1, :cond_0

    goto :goto_0

    .line 810
    :cond_0
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link;->cmdQueue:Ljava/util/ArrayDeque;

    invoke-virtual {p1, p3}, Ljava/util/ArrayDeque;->addFirst(Ljava/lang/Object;)V

    .line 811
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->pumpCmd()V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$handleConnectionState$7$local-p4can-bluetooth-P4Link(Landroid/bluetooth/BluetoothGatt;)V
    .locals 1

    .line 651
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->gatt:Landroid/bluetooth/BluetoothGatt;

    if-ne v0, p1, :cond_0

    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->discoverServicesNow()V

    :cond_0
    return-void
.end method

.method synthetic lambda$handleConnectionState$8$local-p4can-bluetooth-P4Link()V
    .locals 2

    .line 667
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->adapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Llocal/p4can/bluetooth/P4Link;->hasPermissions()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Llocal/p4can/bluetooth/P4Link;->scanMode:I

    if-nez v0, :cond_0

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->device:Landroid/bluetooth/BluetoothDevice;

    if-nez v0, :cond_0

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 669
    invoke-direct {p0, v0, v1}, Llocal/p4can/bluetooth/P4Link;->beginScan(ILlocal/p4can/bluetooth/P4Link$Reply;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$handleDescriptorWrite$10$local-p4can-bluetooth-P4Link(Lorg/json/JSONObject;)V
    .locals 5

    .line 0
    const-string v0, "reply"

    const/4 v1, 0x0

    .line 717
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    const-string v0, "error"

    const-string v1, "\u56fa\u4ef6\u63e1\u624b\u5931\u8d25"

    .line 719
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 720
    invoke-direct {p0, p1, v2}, Llocal/p4can/bluetooth/P4Link;->resetTo(Ljava/lang/String;Z)V

    return-void

    .line 723
    :cond_0
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->cancelLinkTimer()V

    .line 724
    iput-boolean v2, p0, Llocal/p4can/bluetooth/P4Link;->connected:Z

    const-string p1, "api=1"

    .line 725
    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    iput-boolean p1, p0, Llocal/p4can/bluetooth/P4Link;->apiReady:Z

    const-string p1, " "

    .line 726
    invoke-virtual {v0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    aget-object v3, p1, v2

    const-string v4, "mtu="

    .line 727
    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 v4, 0x4

    .line 729
    :try_start_0
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    const/16 v4, 0x17

    if-lt v3, v4, :cond_1

    add-int/lit8 v3, v3, -0x3

    const/16 v4, 0x14

    .line 730
    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/16 v4, 0xbf

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, p0, Llocal/p4can/bluetooth/P4Link;->maxPacket:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const-wide/16 v2, 0x0

    .line 734
    iput-wide v2, p0, Llocal/p4can/bluetooth/P4Link;->nextStatus:J

    const-string p1, "\u5df2\u76f4\u8fde P4-CAN"

    .line 735
    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/P4Link;->record(Ljava/lang/String;)V

    .line 736
    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link;->connectReply:Llocal/p4can/bluetooth/P4Link$Reply;

    .line 737
    iput-object v1, p0, Llocal/p4can/bluetooth/P4Link;->connectReply:Llocal/p4can/bluetooth/P4Link$Reply;

    if-eqz p1, :cond_3

    .line 739
    invoke-static {}, Llocal/p4can/bluetooth/P4Link;->ok()Lorg/json/JSONObject;

    move-result-object v0

    .line 741
    :try_start_1
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "address"

    const-string v3, "P4-CAN"

    .line 742
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "link"

    .line 743
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 745
    :catch_1
    invoke-interface {p1, v0}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    :cond_3
    return-void
.end method

.method synthetic lambda$handleDescriptorWrite$9$local-p4can-bluetooth-P4Link()V
    .locals 2

    .line 0
    const-string v0, "\u84dd\u7259\u914d\u5bf9\u8d85\u65f6\uff0c\u8bf7\u91cd\u65b0\u8fde\u63a5"

    const/4 v1, 0x1

    .line 715
    invoke-direct {p0, v0, v1}, Llocal/p4can/bluetooth/P4Link;->resetTo(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$onRequestFrameDone$14$local-p4can-bluetooth-P4Link(Llocal/p4can/bluetooth/P4Link$Request;)V
    .locals 4

    .line 872
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->current:Llocal/p4can/bluetooth/P4Link$Request;

    if-ne v0, p1, :cond_0

    iget-object p1, p1, Llocal/p4can/bluetooth/P4Link$Request;->kind:Llocal/p4can/bluetooth/P4Link$Kind;

    sget-object v0, Llocal/p4can/bluetooth/P4Link$Kind;->HELLO:Llocal/p4can/bluetooth/P4Link$Kind;

    if-ne p1, v0, :cond_0

    .line 873
    new-instance p1, Llocal/p4can/bluetooth/P4Link$CmdFrame;

    const-string v0, "who\n"

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-wide/16 v1, -0x1

    const/4 v3, 0x0

    invoke-direct {p1, v0, v1, v2, v3}, Llocal/p4can/bluetooth/P4Link$CmdFrame;-><init>([BJLlocal/p4can/bluetooth/P4Link$FrameDone;)V

    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/P4Link;->enqueueCmd(Llocal/p4can/bluetooth/P4Link$CmdFrame;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$queryUpdate$19$local-p4can-bluetooth-P4Link()V
    .locals 2

    .line 0
    const-string v0, "\u6ca1\u6709\u6536\u5230\u56fa\u4ef6\u5347\u7ea7\u72b6\u6001\uff0c\u5347\u7ea7\u4e2d\u6b62"

    const/4 v1, 0x1

    .line 1136
    invoke-direct {p0, v0, v1}, Llocal/p4can/bluetooth/P4Link;->finishUpdate(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$receiveUpdate$20$local-p4can-bluetooth-P4Link()V
    .locals 2

    .line 1213
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->update:Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 1215
    iput-boolean v1, v0, Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;->paused:Z

    .line 1216
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->pumpUpdate()V

    return-void
.end method

.method synthetic lambda$route$1$local-p4can-bluetooth-P4Link(Llocal/p4can/bluetooth/P4Link$Reply;Lorg/json/JSONObject;)V
    .locals 3

    .line 0
    const-string v0, "ok"

    const/4 v1, 0x0

    .line 317
    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 318
    invoke-static {}, Llocal/p4can/bluetooth/P4Link;->ok()Lorg/json/JSONObject;

    move-result-object p2

    :try_start_0
    const-string v0, "status"

    .line 319
    new-instance v1, Lorg/json/JSONObject;

    iget-object v2, p0, Llocal/p4can/bluetooth/P4Link;->status:Ljava/util/LinkedHashMap;

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 320
    :catch_0
    invoke-interface {p1, p2}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    goto :goto_0

    :cond_0
    const-string p2, "\u547d\u4ee4\u5df2\u53d1\u9001\uff0c\u4f46\u672a\u8bfb\u5230\u56fa\u4ef6\u72b6\u6001"

    .line 322
    invoke-static {p2}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-interface {p1, p2}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$route$2$local-p4can-bluetooth-P4Link(Llocal/p4can/bluetooth/P4Link$Reply;Lorg/json/JSONObject;)V
    .locals 8

    .line 0
    const-string v0, "ok"

    const/4 v1, 0x0

    .line 314
    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p1, p2}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    return-void

    .line 315
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0xbb8

    add-long/2addr v0, v2

    iput-wide v0, p0, Llocal/p4can/bluetooth/P4Link;->nextStatus:J

    .line 316
    sget-object v3, Llocal/p4can/bluetooth/P4Link$Kind;->STATUS:Llocal/p4can/bluetooth/P4Link$Kind;

    const-string v4, "st"

    const-wide/16 v5, 0x1388

    new-instance v7, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda22;

    invoke-direct {v7, p0, p1}, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda22;-><init>(Llocal/p4can/bluetooth/P4Link;Llocal/p4can/bluetooth/P4Link$Reply;)V

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Llocal/p4can/bluetooth/P4Link;->raw(Llocal/p4can/bluetooth/P4Link$Kind;Ljava/lang/String;JLlocal/p4can/bluetooth/P4Link$Reply;)V

    return-void
.end method

.method synthetic lambda$route$3$local-p4can-bluetooth-P4Link(Ljava/lang/String;Llocal/p4can/bluetooth/P4Link$Reply;)V
    .locals 6

    .line 313
    sget-object v1, Llocal/p4can/bluetooth/P4Link$Kind;->LINE:Llocal/p4can/bluetooth/P4Link$Kind;

    const-wide/16 v3, 0x1388

    new-instance v5, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda23;

    invoke-direct {v5, p0, p2}, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda23;-><init>(Llocal/p4can/bluetooth/P4Link;Llocal/p4can/bluetooth/P4Link$Reply;)V

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Llocal/p4can/bluetooth/P4Link;->raw(Llocal/p4can/bluetooth/P4Link$Kind;Ljava/lang/String;JLlocal/p4can/bluetooth/P4Link$Reply;)V

    return-void
.end method

.method synthetic lambda$schedulePick$5$local-p4can-bluetooth-P4Link()V
    .locals 6

    .line 0
    const/4 v0, 0x0

    .line 494
    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->pickWork:Ljava/lang/Runnable;

    .line 495
    iget v1, p0, Llocal/p4can/bluetooth/P4Link;->scanMode:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_0

    return-void

    .line 496
    :cond_0
    iget-object v1, p0, Llocal/p4can/bluetooth/P4Link;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "lastPeripheralIdentifier"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 497
    iget-object v2, p0, Llocal/p4can/bluetooth/P4Link;->preferredAddress:Ljava/lang/String;

    if-eqz v2, :cond_1

    move-object v1, v2

    :cond_1
    if-eqz v1, :cond_2

    .line 498
    iget-object v2, p0, Llocal/p4can/bluetooth/P4Link;->found:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llocal/p4can/bluetooth/P4Link$Candidate;

    goto :goto_0

    :cond_2
    move-object v1, v0

    :goto_0
    if-nez v1, :cond_5

    .line 500
    iget-object v2, p0, Llocal/p4can/bluetooth/P4Link;->found:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Llocal/p4can/bluetooth/P4Link$Candidate;

    if-eqz v1, :cond_4

    .line 501
    iget v4, v3, Llocal/p4can/bluetooth/P4Link$Candidate;->rssi:I

    iget v5, v1, Llocal/p4can/bluetooth/P4Link$Candidate;->rssi:I

    if-le v4, v5, :cond_3

    :cond_4
    move-object v1, v3

    goto :goto_1

    .line 504
    :cond_5
    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->preferredAddress:Ljava/lang/String;

    if-nez v1, :cond_6

    return-void

    :cond_6
    const/4 v0, 0x0

    .line 506
    iput v0, p0, Llocal/p4can/bluetooth/P4Link;->scanMode:I

    .line 507
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->stopScanInternal()V

    .line 508
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->cancelLinkTimer()V

    .line 509
    iget-object v0, v1, Llocal/p4can/bluetooth/P4Link$Candidate;->device:Landroid/bluetooth/BluetoothDevice;

    invoke-direct {p0, v0}, Llocal/p4can/bluetooth/P4Link;->connect(Landroid/bluetooth/BluetoothDevice;)V

    return-void
.end method

.method synthetic lambda$scheduleUpdate$18$local-p4can-bluetooth-P4Link(Ljava/lang/Runnable;)V
    .locals 1

    .line 1121
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->update:Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;

    if-nez v0, :cond_0

    return-void

    .line 1122
    :cond_0
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method synthetic lambda$start$12$local-p4can-bluetooth-P4Link(Llocal/p4can/bluetooth/P4Link$Request;I)V
    .locals 0

    .line 852
    invoke-direct {p0, p1, p2}, Llocal/p4can/bluetooth/P4Link;->onRequestFrameDone(Llocal/p4can/bluetooth/P4Link$Request;I)V

    return-void
.end method

.method synthetic lambda$start$13$local-p4can-bluetooth-P4Link(Llocal/p4can/bluetooth/P4Link$Request;)V
    .locals 4

    .line 855
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->current:Llocal/p4can/bluetooth/P4Link$Request;

    if-eq v0, p1, :cond_0

    return-void

    .line 856
    :cond_0
    iget-object v0, p1, Llocal/p4can/bluetooth/P4Link$Request;->kind:Llocal/p4can/bluetooth/P4Link$Kind;

    sget-object v1, Llocal/p4can/bluetooth/P4Link$Kind;->API:Llocal/p4can/bluetooth/P4Link$Kind;

    if-ne v0, v1, :cond_1

    .line 857
    new-instance v0, Llocal/p4can/bluetooth/P4Link$CmdFrame;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "apic "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Llocal/p4can/bluetooth/P4Link$Request;->apiId:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "\n"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const-wide/16 v1, -0x1

    const/4 v3, 0x0

    invoke-direct {v0, p1, v1, v2, v3}, Llocal/p4can/bluetooth/P4Link$CmdFrame;-><init>([BJLlocal/p4can/bluetooth/P4Link$FrameDone;)V

    invoke-direct {p0, v0}, Llocal/p4can/bluetooth/P4Link;->enqueueCmd(Llocal/p4can/bluetooth/P4Link$CmdFrame;)V

    :cond_1
    const-string p1, "\u56fa\u4ef6\u54cd\u5e94\u8d85\u65f6"

    .line 859
    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/P4Link;->complete(Lorg/json/JSONObject;)V

    return-void
.end method

.method onHostResume()V
    .locals 1

    .line 249
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->adapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Llocal/p4can/bluetooth/P4Link;->hasPermissions()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->adapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, ""

    .line 250
    iput-object v0, p0, Llocal/p4can/bluetooth/P4Link;->lastError:Ljava/lang/String;

    .line 251
    iget-boolean v0, p0, Llocal/p4can/bluetooth/P4Link;->didTryStartup:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 252
    iput-boolean v0, p0, Llocal/p4can/bluetooth/P4Link;->didTryStartup:Z

    const/4 v0, 0x2

    .line 253
    invoke-direct {p0, v0}, Llocal/p4can/bluetooth/P4Link;->beginScan(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method otaActive()Z
    .locals 1

    .line 1065
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->update:Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method otaPeerIdentifier()Ljava/lang/String;
    .locals 1

    .line 367
    iget-boolean v0, p0, Llocal/p4can/bluetooth/P4Link;->connected:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->device:Landroid/bluetooth/BluetoothDevice;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method route(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Llocal/p4can/bluetooth/P4Link$Reply;)V
    .locals 6

    .line 260
    iget-object v0, p0, Llocal/p4can/bluetooth/P4Link;->update:Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;

    const-string v1, "/api/state"

    const-string v2, "GET"

    if-eqz v0, :cond_1

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const-string p1, "\u56fa\u4ef6\u5347\u7ea7\u4e2d\uff0c\u8bf7\u4fdd\u6301\u84dd\u7259\u8fde\u63a5"

    .line 261
    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p4, p1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    return-void

    .line 264
    :cond_1
    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 265
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->okState()Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p4, p1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    .line 266
    iget-boolean p1, p0, Llocal/p4can/bluetooth/P4Link;->connected:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link;->update:Llocal/p4can/bluetooth/P4Link$FirmwareUpdate;

    if-nez p1, :cond_2

    iget-object p1, p0, Llocal/p4can/bluetooth/P4Link;->current:Llocal/p4can/bluetooth/P4Link$Request;

    if-nez p1, :cond_2

    .line 267
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iget-wide p3, p0, Llocal/p4can/bluetooth/P4Link;->nextStatus:J

    cmp-long p1, p1, p3

    if-ltz p1, :cond_2

    .line 268
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    const-wide/16 p3, 0xbb8

    add-long/2addr p1, p3

    iput-wide p1, p0, Llocal/p4can/bluetooth/P4Link;->nextStatus:J

    .line 269
    sget-object v1, Llocal/p4can/bluetooth/P4Link$Kind;->STATUS:Llocal/p4can/bluetooth/P4Link$Kind;

    const-string v2, "st"

    const-wide/16 v3, 0x1388

    new-instance v5, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda13;

    invoke-direct {v5}, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda13;-><init>()V

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Llocal/p4can/bluetooth/P4Link;->raw(Llocal/p4can/bluetooth/P4Link$Kind;Ljava/lang/String;JLlocal/p4can/bluetooth/P4Link$Reply;)V

    :cond_2
    return-void

    .line 273
    :cond_3
    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    const-string v0, "/api/scan?"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 274
    invoke-direct {p0, v1, p4}, Llocal/p4can/bluetooth/P4Link;->beginScan(ILlocal/p4can/bluetooth/P4Link$Reply;)V

    return-void

    :cond_4
    const-string v0, "POST"

    .line 277
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-eqz v2, :cond_e

    const-string v2, "/api/connect"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 279
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p2, "address"

    invoke-virtual {p1, p2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-object p1, v4

    .line 280
    :goto_0
    invoke-virtual {p0}, Llocal/p4can/bluetooth/P4Link;->adapterEnabled()Z

    move-result p2

    if-nez p2, :cond_5

    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->bleError()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p4, p1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    return-void

    .line 281
    :cond_5
    iget-boolean p2, p0, Llocal/p4can/bluetooth/P4Link;->connected:Z

    if-eqz p2, :cond_6

    const-string p1, "\u84dd\u7259\u5df2\u8fde\u63a5"

    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p4, p1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    return-void

    .line 282
    :cond_6
    iget-object p2, p0, Llocal/p4can/bluetooth/P4Link;->device:Landroid/bluetooth/BluetoothDevice;

    if-nez p2, :cond_b

    iget p2, p0, Llocal/p4can/bluetooth/P4Link;->scanMode:I

    if-eqz p2, :cond_7

    goto :goto_3

    .line 288
    :cond_7
    iput-object p4, p0, Llocal/p4can/bluetooth/P4Link;->connectReply:Llocal/p4can/bluetooth/P4Link$Reply;

    if-eqz p1, :cond_8

    .line 289
    iget-object p2, p0, Llocal/p4can/bluetooth/P4Link;->found:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Llocal/p4can/bluetooth/P4Link$Candidate;

    goto :goto_1

    :cond_8
    move-object p2, v4

    :goto_1
    if-eqz p2, :cond_9

    .line 291
    iput-object v4, p0, Llocal/p4can/bluetooth/P4Link;->preferredAddress:Ljava/lang/String;

    .line 292
    iget-object p1, p2, Llocal/p4can/bluetooth/P4Link$Candidate;->device:Landroid/bluetooth/BluetoothDevice;

    invoke-direct {p0, p1}, Llocal/p4can/bluetooth/P4Link;->connect(Landroid/bluetooth/BluetoothDevice;)V

    goto :goto_2

    .line 294
    :cond_9
    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link;->preferredAddress:Ljava/lang/String;

    .line 295
    invoke-direct {p0}, Llocal/p4can/bluetooth/P4Link;->attachKnown()Z

    move-result p1

    if-nez p1, :cond_a

    invoke-direct {p0, v3, v4}, Llocal/p4can/bluetooth/P4Link;->beginScan(ILlocal/p4can/bluetooth/P4Link$Reply;)V

    :cond_a
    :goto_2
    return-void

    .line 283
    :cond_b
    :goto_3
    iget p2, p0, Llocal/p4can/bluetooth/P4Link;->scanMode:I

    if-ne p2, v1, :cond_c

    const-string p1, "\u6b63\u5728\u626b\u63cf\u8bbe\u5907\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p4, p1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    return-void

    :cond_c
    if-eqz p1, :cond_d

    .line 284
    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link;->preferredAddress:Ljava/lang/String;

    .line 285
    :cond_d
    iput-object p4, p0, Llocal/p4can/bluetooth/P4Link;->connectReply:Llocal/p4can/bluetooth/P4Link$Reply;

    return-void

    .line 299
    :cond_e
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    const-string v1, "/api/disconnect"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    const-string p1, "\u5df2\u65ad\u5f00"

    const/4 p2, 0x0

    .line 300
    invoke-direct {p0, p1, p2}, Llocal/p4can/bluetooth/P4Link;->resetTo(Ljava/lang/String;Z)V

    .line 301
    invoke-static {}, Llocal/p4can/bluetooth/P4Link;->ok()Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p4, p1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    return-void

    .line 304
    :cond_f
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    const-string v0, "/api/cmd"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 306
    :try_start_1
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p2, "line"

    invoke-virtual {p1, p2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    if-eqz v4, :cond_12

    const-string p1, "^(set ((hs|fog|amb|perm|ash)=[01]|ambp=[0-9]+)( ((hs|fog|amb|perm|ash)=[01]|ambp=[0-9]+))*)$"

    .line 307
    invoke-virtual {v4, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_10

    goto :goto_5

    .line 313
    :cond_10
    new-instance p1, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda14;

    invoke-direct {p1, p0, v4, p4}, Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda14;-><init>(Llocal/p4can/bluetooth/P4Link;Ljava/lang/String;Llocal/p4can/bluetooth/P4Link$Reply;)V

    .line 326
    iget-object p2, p0, Llocal/p4can/bluetooth/P4Link;->current:Llocal/p4can/bluetooth/P4Link$Request;

    if-eqz p2, :cond_11

    iget-object p2, p2, Llocal/p4can/bluetooth/P4Link$Request;->kind:Llocal/p4can/bluetooth/P4Link$Kind;

    sget-object p3, Llocal/p4can/bluetooth/P4Link$Kind;->STATUS:Llocal/p4can/bluetooth/P4Link$Kind;

    if-ne p2, p3, :cond_11

    iget-object p2, p0, Llocal/p4can/bluetooth/P4Link;->statusWaiter:Ljava/lang/Runnable;

    if-nez p2, :cond_11

    .line 327
    iput-object p1, p0, Llocal/p4can/bluetooth/P4Link;->statusWaiter:Ljava/lang/Runnable;

    goto :goto_4

    .line 329
    :cond_11
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :goto_4
    return-void

    :cond_12
    :goto_5
    const-string p1, "\u4e0d\u652f\u6301\u8be5\u547d\u4ee4"

    .line 309
    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p4, p1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    return-void

    :cond_13
    const-string v0, "/b/api/"

    .line 333
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 334
    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p2, p1, p3, p4}, Llocal/p4can/bluetooth/P4Link;->api(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Llocal/p4can/bluetooth/P4Link$Reply;)V

    return-void

    :cond_14
    const-string p1, "\u8be5\u64cd\u4f5c\u4e0d\u9002\u7528\u4e8e\u84dd\u7259\u76f4\u8fde"

    .line 337
    invoke-static {p1}, Llocal/p4can/bluetooth/P4Link;->failure(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {p4, p1}, Llocal/p4can/bluetooth/P4Link$Reply;->reply(Lorg/json/JSONObject;)V

    return-void
.end method
