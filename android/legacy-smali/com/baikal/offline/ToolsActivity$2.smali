.class Lcom/baikal/offline/ToolsActivity$2;
.super Ljava/lang/Object;
.source "ToolsActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/baikal/offline/ToolsActivity;->currency()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/baikal/offline/ToolsActivity;


# direct methods
.method constructor <init>(Lcom/baikal/offline/ToolsActivity;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/baikal/offline/ToolsActivity$2;->this$0:Lcom/baikal/offline/ToolsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 48
    iget-object p1, p0, Lcom/baikal/offline/ToolsActivity$2;->this$0:Lcom/baikal/offline/ToolsActivity;

    iput p3, p1, Lcom/baikal/offline/ToolsActivity;->rateType:I

    iget-object p1, p0, Lcom/baikal/offline/ToolsActivity$2;->this$0:Lcom/baikal/offline/ToolsActivity;

    invoke-virtual {p1}, Lcom/baikal/offline/ToolsActivity;->calc()V

    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    .line 48
    return-void
.end method
