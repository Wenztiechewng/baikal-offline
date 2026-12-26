.class Lcom/baikal/offline/TranslateActivity$1;
.super Ljava/lang/Object;
.source "TranslateActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/baikal/offline/TranslateActivity;->initWeb()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/baikal/offline/TranslateActivity;


# direct methods
.method constructor <init>(Lcom/baikal/offline/TranslateActivity;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/baikal/offline/TranslateActivity$1;->this$0:Lcom/baikal/offline/TranslateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public engineReady()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 53
    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity$1;->this$0:Lcom/baikal/offline/TranslateActivity;

    new-instance v1, Lcom/baikal/offline/TranslateActivity$1$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/baikal/offline/TranslateActivity$1$$ExternalSyntheticLambda2;-><init>(Lcom/baikal/offline/TranslateActivity$1;)V

    invoke-virtual {v0, v1}, Lcom/baikal/offline/TranslateActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$0$com-baikal-offline-TranslateActivity$1()V
    .locals 5

    .line 53
    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity$1;->this$0:Lcom/baikal/offline/TranslateActivity;

    iget-boolean v0, v0, Lcom/baikal/offline/TranslateActivity;->dead:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity$1;->this$0:Lcom/baikal/offline/TranslateActivity;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/baikal/offline/TranslateActivity;->engineReady:Z

    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity$1;->this$0:Lcom/baikal/offline/TranslateActivity;

    iget-object v0, v0, Lcom/baikal/offline/TranslateActivity;->status:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/baikal/offline/TranslateActivity$1;->this$0:Lcom/baikal/offline/TranslateActivity;

    const-string v2, "Offline translation ready"

    const-string v3, "\u041e\u0444\u043b\u0430\u0439\u043d-\u043f\u0435\u0440\u0435\u0432\u043e\u0434 \u0433\u043e\u0442\u043e\u0432"

    const-string v4, "\u79bb\u7ebf\u7ffb\u8bd1\u5df2\u5c31\u7eea"

    invoke-virtual {v1, v4, v2, v3}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$1$com-baikal-offline-TranslateActivity$1(ILjava/lang/String;)V
    .locals 3

    .line 54
    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity$1;->this$0:Lcom/baikal/offline/TranslateActivity;

    iget-boolean v0, v0, Lcom/baikal/offline/TranslateActivity;->dead:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity$1;->this$0:Lcom/baikal/offline/TranslateActivity;

    iget v0, v0, Lcom/baikal/offline/TranslateActivity;->generation:I

    if-eq p1, v0, :cond_0

    goto :goto_2

    :cond_0
    iget-object p1, p0, Lcom/baikal/offline/TranslateActivity$1;->this$0:Lcom/baikal/offline/TranslateActivity;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/baikal/offline/TranslateActivity;->working:Z

    iget-object p1, p0, Lcom/baikal/offline/TranslateActivity$1;->this$0:Lcom/baikal/offline/TranslateActivity;

    iget-object p1, p1, Lcom/baikal/offline/TranslateActivity;->result:Landroid/widget/TextView;

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_2
    :goto_0
    const-string p2, "\u2014"

    :goto_1
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/baikal/offline/TranslateActivity$1;->this$0:Lcom/baikal/offline/TranslateActivity;

    iget-object p1, p1, Lcom/baikal/offline/TranslateActivity;->status:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/baikal/offline/TranslateActivity$1;->this$0:Lcom/baikal/offline/TranslateActivity;

    const-string v0, "Translated on device"

    const-string v1, "\u041f\u0435\u0440\u0435\u0432\u0435\u0434\u0435\u043d\u043e \u043d\u0430 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0435"

    const-string v2, "\u672c\u5730\u7ffb\u8bd1\u5b8c\u6210"

    invoke-virtual {p2, v2, v0, v1}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/baikal/offline/TranslateActivity$1;->this$0:Lcom/baikal/offline/TranslateActivity;

    iget-object p1, p1, Lcom/baikal/offline/TranslateActivity;->translate:Landroid/widget/TextView;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object p1, p0, Lcom/baikal/offline/TranslateActivity$1;->this$0:Lcom/baikal/offline/TranslateActivity;

    iget-object p1, p1, Lcom/baikal/offline/TranslateActivity;->mic:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEnabled(Z)V

    :cond_3
    :goto_2
    return-void
.end method

.method synthetic lambda$2$com-baikal-offline-TranslateActivity$1(I)V
    .locals 4

    .line 55
    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity$1;->this$0:Lcom/baikal/offline/TranslateActivity;

    iget-boolean v0, v0, Lcom/baikal/offline/TranslateActivity;->dead:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity$1;->this$0:Lcom/baikal/offline/TranslateActivity;

    iget v0, v0, Lcom/baikal/offline/TranslateActivity;->generation:I

    if-eq p1, v0, :cond_0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/baikal/offline/TranslateActivity$1;->this$0:Lcom/baikal/offline/TranslateActivity;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/baikal/offline/TranslateActivity;->working:Z

    iget-object p1, p0, Lcom/baikal/offline/TranslateActivity$1;->this$0:Lcom/baikal/offline/TranslateActivity;

    iget-object p1, p1, Lcom/baikal/offline/TranslateActivity;->status:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity$1;->this$0:Lcom/baikal/offline/TranslateActivity;

    const-string v1, "Local translation failed. Try a shorter sentence."

    const-string v2, "\u041e\u0448\u0438\u0431\u043a\u0430 \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0433\u043e \u043f\u0435\u0440\u0435\u0432\u043e\u0434\u0430. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u043a\u043e\u0440\u043e\u0442\u043a\u0443\u044e \u0444\u0440\u0430\u0437\u0443."

    const-string v3, "\u672c\u5730\u7ffb\u8bd1\u5931\u8d25\uff0c\u8bf7\u91cd\u8bd5\u8f83\u77ed\u53e5\u5b50\u3002"

    invoke-virtual {v0, v3, v1, v2}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/baikal/offline/TranslateActivity$1;->this$0:Lcom/baikal/offline/TranslateActivity;

    iget-object p1, p1, Lcom/baikal/offline/TranslateActivity;->translate:Landroid/widget/TextView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object p1, p0, Lcom/baikal/offline/TranslateActivity$1;->this$0:Lcom/baikal/offline/TranslateActivity;

    iget-object p1, p1, Lcom/baikal/offline/TranslateActivity;->mic:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method public translationError(ILjava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 55
    iget-object p2, p0, Lcom/baikal/offline/TranslateActivity$1;->this$0:Lcom/baikal/offline/TranslateActivity;

    new-instance v0, Lcom/baikal/offline/TranslateActivity$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/baikal/offline/TranslateActivity$1$$ExternalSyntheticLambda0;-><init>(Lcom/baikal/offline/TranslateActivity$1;I)V

    invoke-virtual {p2, v0}, Lcom/baikal/offline/TranslateActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public translationResult(ILjava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 54
    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity$1;->this$0:Lcom/baikal/offline/TranslateActivity;

    new-instance v1, Lcom/baikal/offline/TranslateActivity$1$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2}, Lcom/baikal/offline/TranslateActivity$1$$ExternalSyntheticLambda1;-><init>(Lcom/baikal/offline/TranslateActivity$1;ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/baikal/offline/TranslateActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
