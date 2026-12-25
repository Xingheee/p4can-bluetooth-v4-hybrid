.class public final synthetic Llocal/p4can/bluetooth/MainActivity$1$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:[Z

.field public final synthetic f$1:Landroid/webkit/JsResult;


# direct methods
.method public synthetic constructor <init>([ZLandroid/webkit/JsResult;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llocal/p4can/bluetooth/MainActivity$1$$ExternalSyntheticLambda2;->f$0:[Z

    iput-object p2, p0, Llocal/p4can/bluetooth/MainActivity$1$$ExternalSyntheticLambda2;->f$1:Landroid/webkit/JsResult;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    iget-object v0, p0, Llocal/p4can/bluetooth/MainActivity$1$$ExternalSyntheticLambda2;->f$0:[Z

    iget-object v1, p0, Llocal/p4can/bluetooth/MainActivity$1$$ExternalSyntheticLambda2;->f$1:Landroid/webkit/JsResult;

    invoke-static {v0, v1, p1, p2}, Llocal/p4can/bluetooth/MainActivity$1;->lambda$onJsConfirm$0([ZLandroid/webkit/JsResult;Landroid/content/DialogInterface;I)V

    return-void
.end method
