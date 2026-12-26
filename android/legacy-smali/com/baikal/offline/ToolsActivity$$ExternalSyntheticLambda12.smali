.class public final synthetic Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/baikal/offline/ToolsActivity;

.field public final synthetic f$1:Landroid/widget/LinearLayout;

.field public final synthetic f$2:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lcom/baikal/offline/ToolsActivity;Landroid/widget/LinearLayout;Landroid/widget/EditText;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda12;->f$0:Lcom/baikal/offline/ToolsActivity;

    iput-object p2, p0, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda12;->f$1:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda12;->f$2:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda12;->f$0:Lcom/baikal/offline/ToolsActivity;

    iget-object v1, p0, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda12;->f$1:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda12;->f$2:Landroid/widget/EditText;

    invoke-virtual {v0, v1, v2}, Lcom/baikal/offline/ToolsActivity;->lambda$14$com-baikal-offline-ToolsActivity(Landroid/widget/LinearLayout;Landroid/widget/EditText;)V

    return-void
.end method
