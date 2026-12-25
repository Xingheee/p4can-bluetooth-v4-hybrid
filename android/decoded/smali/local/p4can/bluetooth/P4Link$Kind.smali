.class final enum Llocal/p4can/bluetooth/P4Link$Kind;
.super Ljava/lang/Enum;
.source "P4Link.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llocal/p4can/bluetooth/P4Link;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "Kind"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Llocal/p4can/bluetooth/P4Link$Kind;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Llocal/p4can/bluetooth/P4Link$Kind;

.field public static final enum API:Llocal/p4can/bluetooth/P4Link$Kind;

.field public static final enum HELLO:Llocal/p4can/bluetooth/P4Link$Kind;

.field public static final enum LINE:Llocal/p4can/bluetooth/P4Link$Kind;

.field public static final enum OTA_BEGIN:Llocal/p4can/bluetooth/P4Link$Kind;

.field public static final enum STATUS:Llocal/p4can/bluetooth/P4Link$Kind;


# direct methods
.method private static synthetic $values()[Llocal/p4can/bluetooth/P4Link$Kind;
    .locals 5

    .line 136
    sget-object v0, Llocal/p4can/bluetooth/P4Link$Kind;->HELLO:Llocal/p4can/bluetooth/P4Link$Kind;

    sget-object v1, Llocal/p4can/bluetooth/P4Link$Kind;->STATUS:Llocal/p4can/bluetooth/P4Link$Kind;

    sget-object v2, Llocal/p4can/bluetooth/P4Link$Kind;->LINE:Llocal/p4can/bluetooth/P4Link$Kind;

    sget-object v3, Llocal/p4can/bluetooth/P4Link$Kind;->OTA_BEGIN:Llocal/p4can/bluetooth/P4Link$Kind;

    sget-object v4, Llocal/p4can/bluetooth/P4Link$Kind;->API:Llocal/p4can/bluetooth/P4Link$Kind;

    filled-new-array {v0, v1, v2, v3, v4}, [Llocal/p4can/bluetooth/P4Link$Kind;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 136
    new-instance v0, Llocal/p4can/bluetooth/P4Link$Kind;

    const-string v1, "HELLO"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Llocal/p4can/bluetooth/P4Link$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Llocal/p4can/bluetooth/P4Link$Kind;->HELLO:Llocal/p4can/bluetooth/P4Link$Kind;

    new-instance v0, Llocal/p4can/bluetooth/P4Link$Kind;

    const-string v1, "STATUS"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Llocal/p4can/bluetooth/P4Link$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Llocal/p4can/bluetooth/P4Link$Kind;->STATUS:Llocal/p4can/bluetooth/P4Link$Kind;

    new-instance v0, Llocal/p4can/bluetooth/P4Link$Kind;

    const-string v1, "LINE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Llocal/p4can/bluetooth/P4Link$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Llocal/p4can/bluetooth/P4Link$Kind;->LINE:Llocal/p4can/bluetooth/P4Link$Kind;

    new-instance v0, Llocal/p4can/bluetooth/P4Link$Kind;

    const-string v1, "OTA_BEGIN"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Llocal/p4can/bluetooth/P4Link$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Llocal/p4can/bluetooth/P4Link$Kind;->OTA_BEGIN:Llocal/p4can/bluetooth/P4Link$Kind;

    new-instance v0, Llocal/p4can/bluetooth/P4Link$Kind;

    const-string v1, "API"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Llocal/p4can/bluetooth/P4Link$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Llocal/p4can/bluetooth/P4Link$Kind;->API:Llocal/p4can/bluetooth/P4Link$Kind;

    invoke-static {}, Llocal/p4can/bluetooth/P4Link$Kind;->$values()[Llocal/p4can/bluetooth/P4Link$Kind;

    move-result-object v0

    sput-object v0, Llocal/p4can/bluetooth/P4Link$Kind;->$VALUES:[Llocal/p4can/bluetooth/P4Link$Kind;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 136
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Llocal/p4can/bluetooth/P4Link$Kind;
    .locals 1

    .line 136
    const-class v0, Llocal/p4can/bluetooth/P4Link$Kind;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Llocal/p4can/bluetooth/P4Link$Kind;

    return-object p0
.end method

.method public static values()[Llocal/p4can/bluetooth/P4Link$Kind;
    .locals 1

    .line 136
    sget-object v0, Llocal/p4can/bluetooth/P4Link$Kind;->$VALUES:[Llocal/p4can/bluetooth/P4Link$Kind;

    invoke-virtual {v0}, [Llocal/p4can/bluetooth/P4Link$Kind;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Llocal/p4can/bluetooth/P4Link$Kind;

    return-object v0
.end method
