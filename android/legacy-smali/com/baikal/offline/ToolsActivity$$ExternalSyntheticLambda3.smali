.class public final synthetic Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/baikal/offline/ToolsActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lcom/baikal/offline/ToolsActivity;ILjava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda3;->f$0:Lcom/baikal/offline/ToolsActivity;

    iput p2, p0, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda3;->f$1:I

    iput-object p3, p0, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda3;->f$2:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda3;->f$0:Lcom/baikal/offline/ToolsActivity;

    iget v1, p0, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda3;->f$1:I

    iget-object v2, p0, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda3;->f$2:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/baikal/offline/ToolsActivity;->lambda$21$com-baikal-offline-ToolsActivity(ILjava/lang/Runnable;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
