.class Lcom/baikal/offline/ToolsActivity$1;
.super Ljava/lang/Object;
.source "ToolsActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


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

    .line 47
    iput-object p1, p0, Lcom/baikal/offline/ToolsActivity$1;->this$0:Lcom/baikal/offline/ToolsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    .line 47
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 47
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 47
    iget-object p1, p0, Lcom/baikal/offline/ToolsActivity$1;->this$0:Lcom/baikal/offline/ToolsActivity;

    invoke-virtual {p1}, Lcom/baikal/offline/ToolsActivity;->calc()V

    return-void
.end method
