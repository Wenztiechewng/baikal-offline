.class public final synthetic Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic f$0:Lcom/baikal/offline/MainActivity;

.field public final synthetic f$1:Landroid/app/AlertDialog;

.field public final synthetic f$2:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(Lcom/baikal/offline/MainActivity;Landroid/app/AlertDialog;Ljava/util/ArrayList;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda20;->f$0:Lcom/baikal/offline/MainActivity;

    iput-object p2, p0, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda20;->f$1:Landroid/app/AlertDialog;

    iput-object p3, p0, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda20;->f$2:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda20;->f$0:Lcom/baikal/offline/MainActivity;

    iget-object v1, p0, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda20;->f$1:Landroid/app/AlertDialog;

    iget-object v2, p0, Lcom/baikal/offline/MainActivity$$ExternalSyntheticLambda20;->f$2:Ljava/util/ArrayList;

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move-wide v6, p4

    invoke-virtual/range {v0 .. v7}, Lcom/baikal/offline/MainActivity;->lambda$25$com-baikal-offline-MainActivity(Landroid/app/AlertDialog;Ljava/util/ArrayList;Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method
