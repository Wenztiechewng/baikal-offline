.class public final synthetic Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda30;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/baikal/offline/MainActivity;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/baikal/offline/MainActivity;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda30;->f$0:Lcom/baikal/offline/MainActivity;

    iput p2, p0, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda30;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda30;->f$0:Lcom/baikal/offline/MainActivity;

    iget v1, p0, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda30;->f$1:I

    invoke-virtual {v0, v1}, Lcom/baikal/offline/MainActivity;->lambda$21$com-baikal-offline-MainActivity(I)V

    return-void
.end method
