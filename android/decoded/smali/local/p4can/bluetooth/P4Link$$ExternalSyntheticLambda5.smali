.class public final synthetic Llocal/p4can/bluetooth/P4Link$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Llocal/p4can/bluetooth/P4Link$Candidate;

    check-cast p2, Llocal/p4can/bluetooth/P4Link$Candidate;

    invoke-static {p1, p2}, Llocal/p4can/bluetooth/P4Link;->lambda$finishScan$4(Llocal/p4can/bluetooth/P4Link$Candidate;Llocal/p4can/bluetooth/P4Link$Candidate;)I

    move-result p1

    return p1
.end method
