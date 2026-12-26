.class Lcom/baikal/offline/ToolsActivity$3;
.super Ljava/lang/Object;
.source "ToolsActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/baikal/offline/ToolsActivity;->phrases()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/baikal/offline/ToolsActivity;

.field private final synthetic val$filter:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/baikal/offline/ToolsActivity;Ljava/lang/Runnable;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lcom/baikal/offline/ToolsActivity$3;->this$0:Lcom/baikal/offline/ToolsActivity;

    iput-object p2, p0, Lcom/baikal/offline/ToolsActivity$3;->val$filter:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    .line 100
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 100
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 100
    iget-object p1, p0, Lcom/baikal/offline/ToolsActivity$3;->val$filter:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
