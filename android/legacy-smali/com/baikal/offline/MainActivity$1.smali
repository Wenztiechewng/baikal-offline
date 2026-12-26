.class Lcom/baikal/offline/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/baikal/offline/MainActivity;->search(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/baikal/offline/MainActivity;

.field private final synthetic val$run:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/baikal/offline/MainActivity;Ljava/lang/Runnable;)V
    .locals 0

    .line 135
    iput-object p1, p0, Lcom/baikal/offline/MainActivity$1;->this$0:Lcom/baikal/offline/MainActivity;

    iput-object p2, p0, Lcom/baikal/offline/MainActivity$1;->val$run:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    .line 135
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 135
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 135
    iget-object p1, p0, Lcom/baikal/offline/MainActivity$1;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object p1, p1, Lcom/baikal/offline/MainActivity;->handler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/baikal/offline/MainActivity$1;->val$run:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lcom/baikal/offline/MainActivity$1;->this$0:Lcom/baikal/offline/MainActivity;

    iget-object p1, p1, Lcom/baikal/offline/MainActivity;->handler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/baikal/offline/MainActivity$1;->val$run:Ljava/lang/Runnable;

    const-wide/16 p3, 0xb4

    invoke-virtual {p1, p2, p3, p4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
