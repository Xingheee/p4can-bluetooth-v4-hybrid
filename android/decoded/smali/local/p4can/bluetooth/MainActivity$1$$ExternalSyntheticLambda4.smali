.class public final synthetic Llocal/p4can/bluetooth/MainActivity$1$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Llocal/p4can/bluetooth/MainActivity$1;

.field public final synthetic f$1:[Z

.field public final synthetic f$2:Landroid/webkit/JsResult;


# direct methods
.method public synthetic constructor <init>(Llocal/p4can/bluetooth/MainActivity$1;[ZLandroid/webkit/JsResult;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity$1$$ExternalSyntheticLambda4;->f$0:Llocal/p4can/bluetooth/MainActivity$1;

    iput-object p2, p0, Llocal/p4can/bluetooth/MainActivity$1$$ExternalSyntheticLambda4;->f$1:[Z

    iput-object p3, p0, Llocal/p4can/bluetooth/MainActivity$1$$ExternalSyntheticLambda4;->f$2:Landroid/webkit/JsResult;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 3

    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity$1$$ExternalSyntheticLambda4;->f$0:Llocal/p4can/bluetooth/MainActivity$1;

    iget-object v1, p0, Llocal/p4can/bluetooth/MainActivity$1$$ExternalSyntheticLambda4;->f$1:[Z

    iget-object v2, p0, Llocal/p4can/bluetooth/MainActivity$1$$ExternalSyntheticLambda4;->f$2:Landroid/webkit/JsResult;

    invoke-virtual {v0, v1, v2, p1}, Llocal/p4can/bluetooth/MainActivity$1;->lambda$onJsConfirm$2$local-p4can-bluetooth-MainActivity$1([ZLandroid/webkit/JsResult;Landroid/content/DialogInterface;)V

    return-void
.end method
