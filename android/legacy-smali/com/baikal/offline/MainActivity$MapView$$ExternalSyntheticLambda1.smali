.class public final synthetic Lcom/baikal/offline/MainActivity$MapView$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/baikal/offline/MainActivity$MapView;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/baikal/offline/MainActivity$Layer;


# direct methods
.method public synthetic constructor <init>(Lcom/baikal/offline/MainActivity$MapView;ILcom/baikal/offline/MainActivity$Layer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/baikal/offline/MainActivity$MapView$$ExternalSyntheticLambda1;->f$0:Lcom/baikal/offline/MainActivity$MapView;

    iput p2, p0, Lcom/baikal/offline/MainActivity$MapView$$ExternalSyntheticLambda1;->f$1:I

    iput-object p3, p0, Lcom/baikal/offline/MainActivity$MapView$$ExternalSyntheticLambda1;->f$2:Lcom/baikal/offline/MainActivity$Layer;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/baikal/offline/MainActivity$MapView$$ExternalSyntheticLambda1;->f$0:Lcom/baikal/offline/MainActivity$MapView;

    iget v1, p0, Lcom/baikal/offline/MainActivity$MapView$$ExternalSyntheticLambda1;->f$1:I

    iget-object v2, p0, Lcom/baikal/offline/MainActivity$MapView$$ExternalSyntheticLambda1;->f$2:Lcom/baikal/offline/MainActivity$Layer;

    invoke-virtual {v0, v1, v2}, Lcom/baikal/offline/MainActivity$MapView;->lambda$2$com-baikal-offline-MainActivity$MapView(ILcom/baikal/offline/MainActivity$Layer;)V

    return-void
.end method
