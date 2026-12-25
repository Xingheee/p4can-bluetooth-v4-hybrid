.class final Llocal/p4can/bluetooth/PageVerify;
.super Ljava/lang/Object;
.source "PageVerify.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Llocal/p4can/bluetooth/PageVerify$Update;
    }
.end annotation


# static fields
.field static final MAX_ENVELOPE:I = 0x800000

.field static final MAX_HTML:I = 0x3d0900

.field private static final PUBLIC_KEYS_B64:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "BK6bJLjpNDaEZLza9kRYBO+MQGBzV0vlcA1FkLFFAkH/zCoD1LGFWLzKIyseUKuPouBuiNYuDnXgCxWX5G+MbPo="

    const-string v1, "BB89ZET6eiBtGdh5UV8eJVjzPo2GtqeGL3yAMJ4oH9aitJQ06NSd3XofDgOTPJq5Ox04HrJxIiVMrQ0ZHD2VfU0="

    .line 26
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Llocal/p4can/bluetooth/PageVerify;->PUBLIC_KEYS_B64:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static derInteger([BII)[B
    .locals 4

    add-int/2addr p2, p1

    :goto_0
    add-int/lit8 v0, p2, -0x1

    if-ge p1, v0, :cond_0

    .line 106
    aget-byte v0, p0, p1

    if-nez v0, :cond_0

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 107
    :cond_0
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0x80

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    sub-int/2addr p2, p1

    .line 109
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/4 v3, 0x2

    .line 110
    invoke-virtual {v2, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    add-int v3, p2, v0

    .line 111
    invoke-static {v2, v3}, Llocal/p4can/bluetooth/PageVerify;->writeDerLength(Ljava/io/ByteArrayOutputStream;I)V

    if-eqz v0, :cond_2

    .line 112
    invoke-virtual {v2, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 113
    :cond_2
    invoke-virtual {v2, p0, p1, p2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 114
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static publicKeyFromUncompressed([B)Ljava/security/PublicKey;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 128
    array-length v0, p0

    const/16 v1, 0x41

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    aget-byte v2, p0, v0

    const/4 v3, 0x4

    if-ne v2, v3, :cond_0

    const/16 v2, 0x15

    new-array v3, v2, [B

    .line 129
    fill-array-data v3, :array_0

    .line 134
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 135
    invoke-virtual {v4, v3, v0, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    const/4 v2, 0x3

    .line 136
    invoke-virtual {v4, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    const/16 v2, 0x42

    .line 137
    invoke-static {v4, v2}, Llocal/p4can/bluetooth/PageVerify;->writeDerLength(Ljava/io/ByteArrayOutputStream;I)V

    .line 138
    invoke-virtual {v4, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 139
    invoke-virtual {v4, p0, v0, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 140
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    .line 141
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v2, 0x30

    .line 142
    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 143
    array-length v2, p0

    invoke-static {v1, v2}, Llocal/p4can/bluetooth/PageVerify;->writeDerLength(Ljava/io/ByteArrayOutputStream;I)V

    .line 144
    array-length v2, p0

    invoke-virtual {v1, p0, v0, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 145
    new-instance p0, Ljava/security/spec/X509EncodedKeySpec;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    const-string v0, "EC"

    .line 146
    invoke-static {v0}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    move-result-object p0

    return-object p0

    .line 128
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "bad ec point"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    nop

    :array_0
    .array-data 1
        0x30t
        0x13t
        0x6t
        0x7t
        0x2at
        -0x7at
        0x48t
        -0x32t
        0x3dt
        0x2t
        0x1t
        0x6t
        0x8t
        0x2at
        -0x7at
        0x48t
        -0x32t
        0x3dt
        0x3t
        0x1t
        0x7t
    .end array-data
.end method

.method private static rawToDer([B)[B
    .locals 5

    const/4 v0, 0x0

    const/16 v1, 0x20

    .line 93
    invoke-static {p0, v0, v1}, Llocal/p4can/bluetooth/PageVerify;->derInteger([BII)[B

    move-result-object v2

    .line 94
    invoke-static {p0, v1, v1}, Llocal/p4can/bluetooth/PageVerify;->derInteger([BII)[B

    move-result-object p0

    .line 95
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v3, 0x30

    .line 96
    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 97
    array-length v3, v2

    array-length v4, p0

    add-int/2addr v3, v4

    invoke-static {v1, v3}, Llocal/p4can/bluetooth/PageVerify;->writeDerLength(Ljava/io/ByteArrayOutputStream;I)V

    .line 98
    array-length v3, v2

    invoke-virtual {v1, v2, v0, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 99
    array-length v2, p0

    invoke-virtual {v1, p0, v0, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 100
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method static verify([B)Llocal/p4can/bluetooth/PageVerify$Update;
    .locals 14

    const-string v0, "signature"

    const-string v1, "payload"

    const-string v2, "html"

    const-string v3, "minShell"

    const-string v4, "logTitle"

    const-string v5, "version"

    const/4 v6, 0x0

    if-eqz p0, :cond_e

    .line 43
    array-length v7, p0

    if-eqz v7, :cond_e

    array-length v7, p0

    const/high16 v8, 0x800000

    if-le v7, v8, :cond_0

    goto/16 :goto_2

    .line 45
    :cond_0
    :try_start_0
    new-instance v7, Lorg/json/JSONObject;

    new-instance v8, Ljava/lang/String;

    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v8, p0, v9}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v7, v8}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 46
    invoke-virtual {v7, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_e

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    goto/16 :goto_2

    .line 47
    :cond_1
    invoke-virtual {v7, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v8, 0x0

    invoke-static {v1, v8}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v1

    .line 48
    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v8}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    .line 49
    array-length v7, v0

    const/16 v9, 0x40

    if-eq v7, v9, :cond_2

    return-object v6

    .line 50
    :cond_2
    invoke-static {v0}, Llocal/p4can/bluetooth/PageVerify;->rawToDer([B)[B

    move-result-object v0

    .line 52
    sget-object v7, Llocal/p4can/bluetooth/PageVerify;->PUBLIC_KEYS_B64:[Ljava/lang/String;

    array-length v9, v7

    move v10, v8

    :goto_0
    const/4 v11, 0x1

    if-ge v10, v9, :cond_4

    aget-object v12, v7, v10
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 54
    :try_start_1
    invoke-static {v12, v8}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v12

    invoke-static {v12}, Llocal/p4can/bluetooth/PageVerify;->publicKeyFromUncompressed([B)Ljava/security/PublicKey;

    move-result-object v12

    const-string v13, "SHA256withECDSA"

    .line 55
    invoke-static {v13}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    move-result-object v13

    .line 56
    invoke-virtual {v13, v12}, Ljava/security/Signature;->initVerify(Ljava/security/PublicKey;)V

    .line 57
    invoke-virtual {v13, v1}, Ljava/security/Signature;->update([B)V

    .line 58
    invoke-virtual {v13, v0}, Ljava/security/Signature;->verify([B)Z

    move-result v12
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    if-eqz v12, :cond_3

    move v0, v11

    goto :goto_1

    :catch_0
    :cond_3
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_4
    move v0, v8

    :goto_1
    if-nez v0, :cond_5

    return-object v6

    .line 63
    :cond_5
    :try_start_2
    new-instance v0, Lorg/json/JSONObject;

    new-instance v7, Ljava/lang/String;

    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v7, v1, v9}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v0, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 64
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    goto/16 :goto_2

    .line 65
    :cond_6
    new-instance v1, Llocal/p4can/bluetooth/PageVerify$Update;

    invoke-direct {v1}, Llocal/p4can/bluetooth/PageVerify$Update;-><init>()V

    .line 66
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    iput v5, v1, Llocal/p4can/bluetooth/PageVerify$Update;->version:I

    .line 67
    iget v5, v1, Llocal/p4can/bluetooth/PageVerify$Update;->version:I

    if-gtz v5, :cond_7

    return-object v6

    .line 68
    :cond_7
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_e

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_8

    goto/16 :goto_2

    .line 69
    :cond_8
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Llocal/p4can/bluetooth/PageVerify$Update;->logTitle:Ljava/lang/String;

    .line 70
    iget-object v4, v1, Llocal/p4can/bluetooth/PageVerify$Update;->logTitle:Ljava/lang/String;

    iget-object v5, v1, Llocal/p4can/bluetooth/PageVerify$Update;->logTitle:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v4, v8, v5}, Ljava/lang/String;->codePointCount(II)I

    move-result v4

    if-lt v4, v11, :cond_e

    const/16 v5, 0x28

    if-le v4, v5, :cond_9

    goto :goto_2

    :cond_9
    const-string v4, "compactLink"

    .line 72
    invoke-virtual {v0, v4, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, v1, Llocal/p4can/bluetooth/PageVerify$Update;->compactLink:Z

    .line 73
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_a

    .line 74
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iput-object v3, v1, Llocal/p4can/bluetooth/PageVerify$Update;->minShell:Ljava/lang/Integer;

    .line 76
    :cond_a
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_d

    .line 77
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v8}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    iput-object v0, v1, Llocal/p4can/bluetooth/PageVerify$Update;->html:[B

    .line 78
    iget-object v0, v1, Llocal/p4can/bluetooth/PageVerify$Update;->html:[B

    array-length v0, v0

    const v2, 0x3d0900

    if-le v0, v2, :cond_b

    return-object v6

    .line 79
    :cond_b
    new-instance v0, Ljava/lang/String;

    iget-object v2, v1, Llocal/p4can/bluetooth/PageVerify$Update;->html:[B

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 80
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "<!doctype html>"

    .line 81
    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c

    return-object v6

    .line 82
    :cond_c
    iget-object v0, v1, Llocal/p4can/bluetooth/PageVerify$Update;->minShell:Ljava/lang/Integer;

    if-nez v0, :cond_d

    return-object v6

    .line 84
    :cond_d
    iput-object p0, v1, Llocal/p4can/bluetooth/PageVerify$Update;->envelope:[B
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    return-object v1

    :catch_1
    :cond_e
    :goto_2
    return-object v6
.end method

.method private static writeDerLength(Ljava/io/ByteArrayOutputStream;I)V
    .locals 1

    const/16 v0, 0x80

    if-ge p1, v0, :cond_0

    .line 119
    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_0

    :cond_0
    const/16 v0, 0x81

    .line 121
    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 122
    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    :goto_0
    return-void
.end method
