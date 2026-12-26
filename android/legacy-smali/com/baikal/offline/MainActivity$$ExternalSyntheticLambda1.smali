.class public final synthetic Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/baikal/offline/MainActivity;

.field public final synthetic f$1:D

.field public final synthetic f$2:D

.field public final synthetic f$3:F


# direct methods
.method public synthetic constructor <init>(Lcom/baikal/offline/MainActivity;DDF)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda1;->f$0:Lcom/baikal/offline/MainActivity;

    iput-wide p2, p0, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda1;->f$1:D

    iput-wide p4, p0, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda1;->f$2:D

    iput p6, p0, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda1;->f$3:F

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda1;->f$0:Lcom/baikal/offline/MainActivity;

    iget-wide v1, p0, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda1;->f$1:D

    iget-wide v3, p0, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda1;->f$2:D

    iget v5, p0, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda1;->f$3:F

    invoke-virtual/range {v0 .. v5}, Lcom/baikal/offline/MainActivity;->lambda$14$com-baikal-offline-MainActivity(DDF)V

    return-void
.end method
