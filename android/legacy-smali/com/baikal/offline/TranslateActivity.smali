.class public final Lcom/baikal/offline/TranslateActivity;
.super Lcom/baikal/offline/TravelUi;
.source "TranslateActivity.java"


# instance fields
.field final ORIGIN:Ljava/lang/String;

.field audio:Ljava/util/concurrent/ExecutorService;

.field dead:Z

.field engineReady:Z

.field fromLabel:Landroid/widget/TextView;

.field generation:I

.field handler:Landroid/os/Handler;

.field input:Landroid/widget/EditText;

.field mic:Landroid/widget/TextView;

.field volatile recording:Z

.field result:Landroid/widget/TextView;

.field speak:Landroid/widget/TextView;

.field status:Landroid/widget/TextView;

.field volatile stopRequested:Z

.field toLabel:Landroid/widget/TextView;

.field translate:Landroid/widget/TextView;

.field tts:Landroid/speech/tts/TextToSpeech;

.field ttsReady:Z

.field web:Landroid/webkit/WebView;

.field working:Z

.field zhToRu:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 22
    invoke-direct {p0}, Lcom/baikal/offline/TravelUi;-><init>()V

    .line 24
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/baikal/offline/TranslateActivity;->engineReady:Z

    iput-boolean v0, p0, Lcom/baikal/offline/TranslateActivity;->dead:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/baikal/offline/TranslateActivity;->zhToRu:Z

    iput-boolean v0, p0, Lcom/baikal/offline/TranslateActivity;->working:Z

    iput-boolean v0, p0, Lcom/baikal/offline/TranslateActivity;->ttsReady:Z

    .line 25
    iput v0, p0, Lcom/baikal/offline/TranslateActivity;->generation:I

    iput-boolean v0, p0, Lcom/baikal/offline/TranslateActivity;->recording:Z

    iput-boolean v0, p0, Lcom/baikal/offline/TranslateActivity;->stopRequested:Z

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/baikal/offline/TranslateActivity;->audio:Ljava/util/concurrent/ExecutorService;

    .line 26
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/baikal/offline/TranslateActivity;->handler:Landroid/os/Handler;

    .line 27
    const-string v0, "https://baikal.local.invalid/"

    iput-object v0, p0, Lcom/baikal/offline/TranslateActivity;->ORIGIN:Ljava/lang/String;

    .line 22
    return-void
.end method


# virtual methods
.method append(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 130
    if-eqz p2, :cond_3

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "zh"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    const-string p3, " "

    const-string v0, ""

    invoke-virtual {p2, p3, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p3

    const/16 v0, 0x20

    if-lez p3, :cond_2

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3
    :goto_0
    return-void
.end method

.method beginSpeech()V
    .locals 6

    .line 103
    iget-boolean v0, p0, Lcom/baikal/offline/TranslateActivity;->recording:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/baikal/offline/TranslateActivity;->working:Z

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/baikal/offline/TranslateActivity;->recording:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/baikal/offline/TranslateActivity;->stopRequested:Z

    iget-boolean v1, p0, Lcom/baikal/offline/TranslateActivity;->zhToRu:Z

    if-eqz v1, :cond_1

    const-string v1, "zh"

    goto :goto_0

    :cond_1
    const-string v1, "ru"

    :goto_0
    iget-object v2, p0, Lcom/baikal/offline/TranslateActivity;->mic:Landroid/widget/TextView;

    const-string v3, "Stop"

    const-string v4, "\u0421\u0442\u043e\u043f"

    const-string v5, "\u505c\u6b62"

    invoke-virtual {p0, v5, v3, v4}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, p0, Lcom/baikal/offline/TranslateActivity;->translate:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->status:Landroid/widget/TextView;

    const-string v2, "Loading bundled speech model\u2026"

    const-string v3, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043c\u043e\u0434\u0435\u043b\u0438 \u0440\u0435\u0447\u0438\u2026"

    const-string v4, "\u8f7d\u5165\u5185\u7f6e\u8bed\u97f3\u6a21\u578b\u2026"

    invoke-virtual {p0, v4, v2, v3}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 104
    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->audio:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/baikal/offline/TranslateActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v1}, Lcom/baikal/offline/TranslateActivity$$ExternalSyntheticLambda0;-><init>(Lcom/baikal/offline/TranslateActivity;Ljava/lang/String;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 129
    return-void

    .line 103
    :cond_2
    :goto_1
    return-void
.end method

.method blocked()Landroid/webkit/WebResourceResponse;
    .locals 8

    .line 73
    new-instance v7, Landroid/webkit/WebResourceResponse;

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v5

    new-instance v6, Ljava/io/ByteArrayInputStream;

    const/4 v0, 0x0

    new-array v0, v0, [B

    invoke-direct {v6, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    const-string v1, "text/plain"

    const-string v2, "UTF-8"

    const/16 v3, 0x193

    const-string v4, "Blocked"

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V

    return-object v7
.end method

.method doTranslate()V
    .locals 6

    .line 75
    iget-boolean v0, p0, Lcom/baikal/offline/TranslateActivity;->recording:Z

    if-nez v0, :cond_5

    iget-boolean v0, p0, Lcom/baikal/offline/TranslateActivity;->working:Z

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, "Enter some text"

    const-string v1, "\u0412\u0432\u0435\u0434\u0438\u0442\u0435 \u0442\u0435\u043a\u0441\u0442"

    const-string v2, "\u8bf7\u8f93\u5165\u6587\u5b57"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/baikal/offline/TranslateActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 76
    :cond_1
    iget-boolean v1, p0, Lcom/baikal/offline/TranslateActivity;->engineReady:Z

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/baikal/offline/TranslateActivity;->web:Landroid/webkit/WebView;

    if-nez v1, :cond_2

    goto :goto_1

    .line 77
    :cond_2
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/baikal/offline/TranslateActivity;->working:Z

    iget v2, p0, Lcom/baikal/offline/TranslateActivity;->generation:I

    add-int/2addr v2, v1

    iput v2, p0, Lcom/baikal/offline/TranslateActivity;->generation:I

    iget-object v1, p0, Lcom/baikal/offline/TranslateActivity;->result:Landroid/widget/TextView;

    const-string v3, "\u2014"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/baikal/offline/TranslateActivity;->translate:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object v1, p0, Lcom/baikal/offline/TranslateActivity;->mic:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object v1, p0, Lcom/baikal/offline/TranslateActivity;->status:Landroid/widget/TextView;

    const-string v3, "Translating on device\u2026"

    const-string v4, "\u041b\u043e\u043a\u0430\u043b\u044c\u043d\u044b\u0439 \u043f\u0435\u0440\u0435\u0432\u043e\u0434\u2026"

    const-string v5, "\u6b63\u5728\u624b\u673a\u672c\u5730\u7ffb\u8bd1\u2026"

    invoke-virtual {p0, v5, v3, v4}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 78
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "window.translateOffline("

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v3, p0, Lcom/baikal/offline/TranslateActivity;->zhToRu:Z

    if-eqz v3, :cond_3

    const-string v3, "\'zh\',\'ru\'"

    goto :goto_0

    :cond_3
    const-string v3, "\'ru\',\'zh\'"

    :goto_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ");"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 79
    iget-object v1, p0, Lcom/baikal/offline/TranslateActivity;->web:Landroid/webkit/WebView;

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 80
    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/baikal/offline/TranslateActivity$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0, v2}, Lcom/baikal/offline/TranslateActivity$$ExternalSyntheticLambda11;-><init>(Lcom/baikal/offline/TranslateActivity;I)V

    const-wide/32 v2, 0x15f90

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 81
    return-void

    .line 76
    :cond_4
    :goto_1
    const-string v0, "Engine not ready"

    const-string v1, "\u0414\u0432\u0438\u0436\u043e\u043a \u043d\u0435 \u0433\u043e\u0442\u043e\u0432"

    const-string v2, "\u7ffb\u8bd1\u5f15\u64ce\u672a\u5c31\u7eea"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/baikal/offline/TranslateActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 75
    :cond_5
    :goto_2
    return-void
.end method

.method initWeb()V
    .locals 4

    .line 51
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/baikal/offline/TranslateActivity;->web:Landroid/webkit/WebView;

    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->web:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptCanOpenWindowsAutomatically(Z)V

    .line 52
    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Lcom/baikal/offline/TranslateActivity$1;

    invoke-direct {v1, p0}, Lcom/baikal/offline/TranslateActivity$1;-><init>(Lcom/baikal/offline/TranslateActivity;)V

    .line 56
    nop

    .line 52
    const-string v3, "BaikalNative"

    invoke-virtual {v0, v1, v3}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 57
    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Lcom/baikal/offline/TranslateActivity$2;

    invoke-direct {v1, p0}, Lcom/baikal/offline/TranslateActivity$2;-><init>(Lcom/baikal/offline/TranslateActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 70
    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Lcom/baikal/offline/TranslateActivity$3;

    invoke-direct {v1, p0}, Lcom/baikal/offline/TranslateActivity$3;-><init>(Lcom/baikal/offline/TranslateActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 71
    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->root:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/baikal/offline/TranslateActivity;->web:Landroid/webkit/WebView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->web:Landroid/webkit/WebView;

    const-string v1, "https://baikal.local.invalid/translate/engine.html"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 72
    return-void
.end method

.method synthetic lambda$0$com-baikal-offline-TranslateActivity()V
    .locals 0

    .line 32
    invoke-virtual {p0}, Lcom/baikal/offline/TranslateActivity;->swap()V

    return-void
.end method

.method synthetic lambda$1$com-baikal-offline-TranslateActivity()V
    .locals 0

    .line 36
    invoke-virtual {p0}, Lcom/baikal/offline/TranslateActivity;->micPressed()V

    return-void
.end method

.method synthetic lambda$10$com-baikal-offline-TranslateActivity(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 119
    iget-boolean v0, p0, Lcom/baikal/offline/TranslateActivity;->dead:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/baikal/offline/TranslateActivity;->recording:Z

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->input:Landroid/widget/EditText;

    const-string v1, "zh"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const-string p2, " "

    const-string v1, ""

    invoke-virtual {p1, p2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method synthetic lambda$11$com-baikal-offline-TranslateActivity(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 124
    iget-boolean v0, p0, Lcom/baikal/offline/TranslateActivity;->dead:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/baikal/offline/TranslateActivity;->recording:Z

    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->mic:Landroid/widget/TextView;

    const-string v1, "Microphone"

    const-string v2, "\u041c\u0438\u043a\u0440\u043e\u0444\u043e\u043d"

    const-string v3, "\u8bed\u97f3\u8f93\u5165"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->translate:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 125
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p1, p0, Lcom/baikal/offline/TranslateActivity;->status:Landroid/widget/TextView;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_1

    const-string p2, "No speech recognized; try again."

    const-string v0, "\u0420\u0435\u0447\u044c \u043d\u0435 \u0440\u0430\u0441\u043f\u043e\u0437\u043d\u0430\u043d\u0430."

    const-string v1, "\u6ca1\u6709\u8bc6\u522b\u5230\u6587\u5b57\uff0c\u8bf7\u91cd\u8bd5\u3002"

    goto :goto_0

    :cond_1
    const-string p2, "Voice input did not finish; check microphone."

    const-string v0, "\u0420\u0430\u0441\u043f\u043e\u0437\u043d\u0430\u0432\u0430\u043d\u0438\u0435 \u043d\u0435 \u0437\u0430\u0432\u0435\u0440\u0448\u0435\u043d\u043e; \u043f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u043c\u0438\u043a\u0440\u043e\u0444\u043e\u043d."

    const-string v1, "\u8bed\u97f3\u672a\u5b8c\u6210\uff0c\u8bf7\u68c0\u67e5\u9ea6\u514b\u98ce\u540e\u91cd\u8bd5\u3002"

    :goto_0
    invoke-virtual {p0, v1, p2, v0}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 126
    :cond_2
    iget-object p2, p0, Lcom/baikal/offline/TranslateActivity;->input:Landroid/widget/EditText;

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/baikal/offline/TranslateActivity;->status:Landroid/widget/TextView;

    const-string p2, "Recognized, translating\u2026"

    const-string v0, "\u0420\u0430\u0441\u043f\u043e\u0437\u043d\u0430\u043d\u043e, \u043f\u0435\u0440\u0435\u0432\u043e\u0434\u2026"

    const-string v1, "\u8bc6\u522b\u5b8c\u6bd5\uff0c\u5f00\u59cb\u7ffb\u8bd1\u2026"

    invoke-virtual {p0, v1, p2, v0}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Lcom/baikal/offline/TranslateActivity;->doTranslate()V

    .line 127
    return-void
.end method

.method synthetic lambda$2$com-baikal-offline-TranslateActivity()V
    .locals 0

    .line 37
    invoke-virtual {p0}, Lcom/baikal/offline/TranslateActivity;->doTranslate()V

    return-void
.end method

.method synthetic lambda$3$com-baikal-offline-TranslateActivity()V
    .locals 2

    .line 41
    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->result:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u2014"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0, v0}, Lcom/baikal/offline/TranslateActivity;->copy(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$4$com-baikal-offline-TranslateActivity()V
    .locals 4

    .line 42
    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->result:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u2014"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "Translation"

    const-string v2, "\u041f\u0435\u0440\u0435\u0432\u043e\u0434"

    const-string v3, "\u8bd1\u6587"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/baikal/offline/TranslateActivity;->full(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$5$com-baikal-offline-TranslateActivity()V
    .locals 0

    .line 43
    invoke-virtual {p0}, Lcom/baikal/offline/TranslateActivity;->speak()V

    return-void
.end method

.method synthetic lambda$6$com-baikal-offline-TranslateActivity(I)V
    .locals 0

    .line 46
    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/baikal/offline/TranslateActivity;->ttsReady:Z

    return-void
.end method

.method synthetic lambda$7$com-baikal-offline-TranslateActivity(I)V
    .locals 4

    .line 80
    iget-boolean v0, p0, Lcom/baikal/offline/TranslateActivity;->dead:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/baikal/offline/TranslateActivity;->working:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/baikal/offline/TranslateActivity;->generation:I

    if-ne v0, p1, :cond_1

    iget p1, p0, Lcom/baikal/offline/TranslateActivity;->generation:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lcom/baikal/offline/TranslateActivity;->generation:I

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/baikal/offline/TranslateActivity;->working:Z

    iget-object p1, p0, Lcom/baikal/offline/TranslateActivity;->web:Landroid/webkit/WebView;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/baikal/offline/TranslateActivity;->web:Landroid/webkit/WebView;

    const-string v1, "window.cancelOffline()"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_0
    iget-object p1, p0, Lcom/baikal/offline/TranslateActivity;->status:Landroid/widget/TextView;

    const-string v1, "Translation timed out; try a shorter sentence."

    const-string v2, "\u0412\u0440\u0435\u043c\u044f \u0438\u0441\u0442\u0435\u043a\u043b\u043e; \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u043a\u043e\u0440\u043e\u0442\u043a\u0443\u044e \u0444\u0440\u0430\u0437\u0443."

    const-string v3, "\u7ffb\u8bd1\u8d85\u65f6\uff0c\u8bf7\u7f29\u77ed\u53e5\u5b50\u518d\u8bd5\u3002"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/baikal/offline/TranslateActivity;->translate:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object p1, p0, Lcom/baikal/offline/TranslateActivity;->mic:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    :cond_1
    return-void
.end method

.method synthetic lambda$8$com-baikal-offline-TranslateActivity(Ljava/lang/String;)V
    .locals 19

    .line 105
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 107
    const/4 v3, 0x0

    :try_start_0
    invoke-virtual/range {p0 .. p1}, Lcom/baikal/offline/TranslateActivity;->modelFolder(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    iget-boolean v5, v1, Lcom/baikal/offline/TranslateActivity;->stopRequested:Z

    if-nez v5, :cond_9

    iget-boolean v5, v1, Lcom/baikal/offline/TranslateActivity;->dead:Z

    if-nez v5, :cond_9

    .line 108
    new-instance v5, Lorg/vosk/Model;

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v4}, Lorg/vosk/Model;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    :try_start_1
    new-instance v4, Lorg/vosk/Recognizer;

    const/high16 v6, 0x467a0000    # 16000.0f

    invoke-direct {v4, v5, v6}, Lorg/vosk/Recognizer;-><init>(Lorg/vosk/Model;F)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 109
    const/16 v6, 0x10

    const/4 v7, 0x2

    const/16 v8, 0x3e80

    :try_start_2
    invoke-static {v8, v6, v7}, Landroid/media/AudioRecord;->getMinBufferSize(III)I

    move-result v6

    .line 110
    const/4 v7, 0x1

    if-lt v6, v7, :cond_8

    .line 111
    new-instance v14, Landroid/media/AudioRecord;

    const/16 v8, 0x2000

    invoke-static {v6, v8}, Ljava/lang/Math;->max(II)I

    move-result v13

    const/4 v9, 0x6

    const/16 v10, 0x3e80

    const/16 v11, 0x10

    const/4 v12, 0x2

    move-object v8, v14

    invoke-direct/range {v8 .. v13}, Landroid/media/AudioRecord;-><init>(IIIII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 112
    :try_start_3
    invoke-virtual {v14}, Landroid/media/AudioRecord;->getState()I

    move-result v3

    if-ne v3, v7, :cond_7

    .line 113
    invoke-virtual {v14}, Landroid/media/AudioRecord;->startRecording()V

    invoke-virtual {v14}, Landroid/media/AudioRecord;->getRecordingState()I

    move-result v3

    const/4 v6, 0x3

    if-ne v3, v6, :cond_6

    .line 114
    new-instance v3, Lcom/baikal/offline/TranslateActivity$$ExternalSyntheticLambda1;

    invoke-direct {v3, v1}, Lcom/baikal/offline/TranslateActivity$$ExternalSyntheticLambda1;-><init>(Lcom/baikal/offline/TranslateActivity;)V

    invoke-virtual {v1, v3}, Lcom/baikal/offline/TranslateActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 115
    const/16 v3, 0x800

    new-array v6, v3, [S

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    .line 116
    const-wide/16 v9, 0x0

    :cond_0
    :goto_0
    iget-boolean v11, v1, Lcom/baikal/offline/TranslateActivity;->stopRequested:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const-string v12, "text"

    if-nez v11, :cond_5

    :try_start_4
    iget-boolean v11, v1, Lcom/baikal/offline/TranslateActivity;->dead:Z

    if-nez v11, :cond_5

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v15

    sub-long/2addr v15, v7

    const-wide/32 v17, 0xea60

    cmp-long v11, v15, v17

    if-ltz v11, :cond_1

    goto :goto_1

    .line 117
    :cond_1
    const/4 v11, 0x0

    invoke-virtual {v14, v6, v11, v3}, Landroid/media/AudioRecord;->read([SII)I

    move-result v11

    if-ltz v11, :cond_4

    if-nez v11, :cond_2

    goto :goto_0

    .line 118
    :cond_2
    invoke-virtual {v4, v6, v11}, Lorg/vosk/Recognizer;->acceptWaveForm([SI)Z

    move-result v11

    if-eqz v11, :cond_3

    new-instance v11, Lorg/json/JSONObject;

    invoke-virtual {v4}, Lorg/vosk/Recognizer;->getResult()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v11, v13}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v2, v11, v0}, Lcom/baikal/offline/TranslateActivity;->append(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 119
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    sub-long/2addr v11, v9

    const-wide/16 v15, 0x1f4

    cmp-long v11, v11, v15

    if-lez v11, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    new-instance v11, Lorg/json/JSONObject;

    invoke-virtual {v4}, Lorg/vosk/Recognizer;->getPartialResult()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v12}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v12, "partial"

    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Lcom/baikal/offline/TranslateActivity$$ExternalSyntheticLambda2;

    invoke-direct {v12, v1, v11, v0}, Lcom/baikal/offline/TranslateActivity$$ExternalSyntheticLambda2;-><init>(Lcom/baikal/offline/TranslateActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v12}, Lcom/baikal/offline/TranslateActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 117
    :cond_4
    new-instance v0, Ljava/io/IOException;

    const-string v3, "Microphone read failed"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 121
    :cond_5
    :goto_1
    new-instance v3, Lorg/json/JSONObject;

    invoke-virtual {v4}, Lorg/vosk/Recognizer;->getFinalResult()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v3, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/baikal/offline/TranslateActivity;->append(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 122
    nop

    .line 123
    :try_start_5
    invoke-virtual {v14}, Landroid/media/AudioRecord;->stop()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    :goto_2
    invoke-virtual {v14}, Landroid/media/AudioRecord;->release()V

    :try_start_6
    invoke-virtual {v4}, Lorg/vosk/Recognizer;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    goto :goto_3

    :catch_1
    move-exception v0

    :goto_3
    :try_start_7
    invoke-virtual {v5}, Lorg/vosk/Model;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2

    goto :goto_4

    :catch_2
    move-exception v0

    .line 124
    :goto_4
    const-string v0, ""

    goto :goto_9

    .line 113
    :cond_6
    :try_start_8
    new-instance v0, Ljava/io/IOException;

    const-string v3, "Mic not recording"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 112
    :cond_7
    new-instance v0, Ljava/io/IOException;

    const-string v3, "Microphone unavailable"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 122
    :catchall_0
    move-exception v0

    move-object v3, v14

    goto :goto_5

    .line 110
    :cond_8
    :try_start_9
    new-instance v0, Ljava/io/IOException;

    const-string v6, "Microphone initialization"

    invoke-direct {v0, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 122
    :catchall_1
    move-exception v0

    goto :goto_5

    :catchall_2
    move-exception v0

    move-object v4, v3

    goto :goto_5

    .line 107
    :cond_9
    :try_start_a
    new-instance v0, Ljava/io/IOException;

    const-string v4, "Cancelled"

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 122
    :catchall_3
    move-exception v0

    move-object v4, v3

    move-object v5, v4

    :goto_5
    :try_start_b
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "BaikalSpeech"

    const-string v8, "Offline voice"

    invoke-static {v7, v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 123
    if-eqz v3, :cond_a

    :try_start_c
    invoke-virtual {v3}, Landroid/media/AudioRecord;->stop()V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_3

    goto :goto_6

    :catch_3
    move-exception v0

    :goto_6
    invoke-virtual {v3}, Landroid/media/AudioRecord;->release()V

    :cond_a
    if-eqz v4, :cond_b

    :try_start_d
    invoke-virtual {v4}, Lorg/vosk/Recognizer;->close()V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_4

    goto :goto_7

    :catch_4
    move-exception v0

    :cond_b
    :goto_7
    if-eqz v5, :cond_c

    :try_start_e
    invoke-virtual {v5}, Lorg/vosk/Model;->close()V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_5

    goto :goto_8

    :catch_5
    move-exception v0

    .line 124
    :cond_c
    :goto_8
    move-object v0, v6

    :goto_9
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/baikal/offline/TranslateActivity$$ExternalSyntheticLambda3;

    invoke-direct {v3, v1, v2, v0}, Lcom/baikal/offline/TranslateActivity$$ExternalSyntheticLambda3;-><init>(Lcom/baikal/offline/TranslateActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Lcom/baikal/offline/TranslateActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 128
    return-void

    .line 123
    :catchall_4
    move-exception v0

    move-object v2, v0

    if-eqz v3, :cond_d

    :try_start_f
    invoke-virtual {v3}, Landroid/media/AudioRecord;->stop()V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_6

    goto :goto_a

    :catch_6
    move-exception v0

    :goto_a
    invoke-virtual {v3}, Landroid/media/AudioRecord;->release()V

    :cond_d
    if-eqz v4, :cond_e

    :try_start_10
    invoke-virtual {v4}, Lorg/vosk/Recognizer;->close()V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_7

    goto :goto_b

    :catch_7
    move-exception v0

    :cond_e
    :goto_b
    if-eqz v5, :cond_f

    :try_start_11
    invoke-virtual {v5}, Lorg/vosk/Model;->close()V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_8

    goto :goto_c

    :catch_8
    move-exception v0

    :cond_f
    :goto_c
    throw v2
.end method

.method synthetic lambda$9$com-baikal-offline-TranslateActivity()V
    .locals 4

    .line 114
    iget-boolean v0, p0, Lcom/baikal/offline/TranslateActivity;->dead:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->status:Landroid/widget/TextView;

    const-string v1, "Listening offline; tap Stop when done"

    const-string v2, "\u0421\u043b\u0443\u0448\u0430\u044e \u043e\u0444\u043b\u0430\u0439\u043d; \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u0421\u0442\u043e\u043f"

    const-string v3, "\u6b63\u5728\u79bb\u7ebf\u8046\u542c\uff1b\u8bf4\u5b8c\u6309\u505c\u6b62"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method micPressed()V
    .locals 4

    .line 83
    iget-boolean v0, p0, Lcom/baikal/offline/TranslateActivity;->working:Z

    if-eqz v0, :cond_0

    return-void

    .line 84
    :cond_0
    iget-boolean v0, p0, Lcom/baikal/offline/TranslateActivity;->recording:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/baikal/offline/TranslateActivity;->stopRequested:Z

    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->mic:Landroid/widget/TextView;

    const-string v1, "Stopping\u2026"

    const-string v2, "\u0417\u0430\u0432\u0435\u0440\u0448\u0435\u043d\u0438\u0435\u2026"

    const-string v3, "\u7ed3\u675f\u5f55\u97f3\u2026"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 85
    :cond_1
    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, v0}, Lcom/baikal/offline/TranslateActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_2

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x14

    invoke-virtual {p0, v0, v1}, Lcom/baikal/offline/TranslateActivity;->requestPermissions([Ljava/lang/String;I)V

    return-void

    .line 86
    :cond_2
    invoke-virtual {p0}, Lcom/baikal/offline/TranslateActivity;->beginSpeech()V

    .line 87
    return-void
.end method

.method modelFolder(Ljava/lang/String;)Ljava/io/File;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 90
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/baikal/offline/TranslateActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "speech-v1/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v1, "zh"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "vosk-model-small-cn-0.22"

    goto :goto_0

    :cond_0
    const-string v1, "vosk-model-small-ru-0.22"

    .line 91
    :goto_0
    new-instance v2, Ljava/io/File;

    const-string v3, ".complete"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 92
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v1

    const-string v4, "am/final.mdl"

    if-eqz v1, :cond_1

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v3

    .line 93
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    const/4 v1, 0x0

    :try_start_0
    new-instance v5, Ljava/util/zip/ZipInputStream;

    new-instance v6, Ljava/io/BufferedInputStream;

    invoke-virtual {p0}, Lcom/baikal/offline/TranslateActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "speech/"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v8, ".zip"

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v7, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v6, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v5, v6}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 94
    :try_start_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {p1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v6, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/high16 v6, 0x10000

    new-array v6, v6, [B

    .line 95
    nop

    :goto_1
    invoke-virtual {v5}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-nez v7, :cond_3

    .line 98
    :try_start_2
    invoke-virtual {v5}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 99
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 100
    invoke-virtual {v2}, Ljava/io/File;->createNewFile()Z

    return-object v3

    .line 99
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Missing speech model"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 95
    :cond_3
    :try_start_3
    new-instance v8, Ljava/io/File;

    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v0, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_9

    .line 96
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-virtual {v8}, Ljava/io/File;->mkdirs()Z

    goto :goto_1

    :cond_4
    invoke-virtual {v8}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v7

    if-eqz v7, :cond_5

    invoke-virtual {v7}, Ljava/io/File;->mkdirs()Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :cond_5
    :try_start_4
    new-instance v7, Ljava/io/BufferedOutputStream;

    new-instance v9, Ljava/io/FileOutputStream;

    invoke-direct {v9, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v7, v9}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :goto_2
    :try_start_5
    invoke-virtual {v5, v6}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v8
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    const/4 v9, -0x1

    if-ne v8, v9, :cond_6

    :try_start_6
    invoke-virtual {v7}, Ljava/io/OutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_1

    :cond_6
    const/4 v9, 0x0

    :try_start_7
    invoke-virtual {v7, v6, v9, v8}, Ljava/io/OutputStream;->write([BII)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    move-object v1, p1

    :try_start_8
    invoke-virtual {v7}, Ljava/io/OutputStream;->close()V

    throw v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    :catchall_1
    move-exception p1

    if-eqz v1, :cond_8

    if-eq v1, p1, :cond_7

    :try_start_9
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    move-object p1, v1

    :cond_8
    throw p1

    .line 95
    :cond_9
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Invalid model archive"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 98
    :catchall_2
    move-exception p1

    move-object v1, p1

    :try_start_a
    invoke-virtual {v5}, Ljava/util/zip/ZipInputStream;->close()V

    throw v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    :catchall_3
    move-exception p1

    if-eqz v1, :cond_b

    if-eq v1, p1, :cond_a

    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a
    move-object p1, v1

    :cond_b
    throw p1
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 17

    .line 29
    move-object/from16 v8, p0

    invoke-super/range {p0 .. p1}, Lcom/baikal/offline/TravelUi;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/TranslateActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "lang"

    const/4 v9, 0x0

    invoke-virtual {v0, v1, v9}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, v8, Lcom/baikal/offline/TranslateActivity;->lang:I

    .line 30
    const-string v0, "Chinese \u2194 Russian"

    const-string v1, "\u041a\u0438\u0442\u0430\u0439\u0441\u043a\u0438\u0439 \u2194 \u0440\u0443\u0441\u0441\u043a\u0438\u0439"

    const-string v2, "\u4e2d\u4fc4\u79bb\u7ebf\u7ffb\u8bd1"

    invoke-virtual {v8, v2, v0, v1}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Models included \u00b7 text/audio stay on device"

    const-string v2, "\u041c\u043e\u0434\u0435\u043b\u0438 \u0432\u0441\u0442\u0440\u043e\u0435\u043d\u044b \u00b7 \u0434\u0430\u043d\u043d\u044b\u0435 \u043d\u0430 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0435"

    const-string v3, "\u8bed\u8a00\u6a21\u578b\u5df2\u5185\u7f6e \u00b7 \u4e0d\u53d1\u9001\u6587\u5b57\u548c\u5f55\u97f3"

    invoke-virtual {v8, v3, v1, v2}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v0, v1}, Lcom/baikal/offline/TranslateActivity;->layout(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    iget-object v0, v8, Lcom/baikal/offline/TranslateActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v0}, Lcom/baikal/offline/TranslateActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/TranslateActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v10

    const-string v11, ""

    const/high16 v12, 0x41880000    # 17.0f

    const v13, -0xe7c4b9

    invoke-virtual {v8, v11, v12, v13}, Lcom/baikal/offline/TranslateActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v8, Lcom/baikal/offline/TranslateActivity;->fromLabel:Landroid/widget/TextView;

    iget-object v1, v8, Lcom/baikal/offline/TranslateActivity;->fromLabel:Landroid/widget/TextView;

    const/16 v14, 0x11

    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v3, v8, Lcom/baikal/offline/TranslateActivity;->fromLabel:Landroid/widget/TextView;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x4

    const/4 v4, 0x0

    const/16 v5, 0x2a

    move-object/from16 v1, p0

    move-object v2, v10

    invoke-virtual/range {v1 .. v7}, Lcom/baikal/offline/TranslateActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 32
    new-instance v1, Lcom/baikal/offline/TranslateActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, v8}, Lcom/baikal/offline/TranslateActivity$$ExternalSyntheticLambda4;-><init>(Lcom/baikal/offline/TranslateActivity;)V

    const-string v2, "\u21c4"

    const v15, -0x1e1115

    const v7, -0xff8b88

    invoke-virtual {v8, v2, v15, v7, v1}, Lcom/baikal/offline/TranslateActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    const/4 v6, 0x0

    const/16 v16, 0x4

    const/16 v4, 0x30

    move-object/from16 v1, p0

    move-object v2, v10

    move/from16 v7, v16

    invoke-virtual/range {v1 .. v7}, Lcom/baikal/offline/TranslateActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 33
    invoke-virtual {v8, v11, v12, v13}, Lcom/baikal/offline/TranslateActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v8, Lcom/baikal/offline/TranslateActivity;->toLabel:Landroid/widget/TextView;

    iget-object v1, v8, Lcom/baikal/offline/TranslateActivity;->toLabel:Landroid/widget/TextView;

    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v3, v8, Lcom/baikal/offline/TranslateActivity;->toLabel:Landroid/widget/TextView;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    const/4 v4, 0x0

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v7}, Lcom/baikal/offline/TranslateActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 34
    iget-object v0, v8, Lcom/baikal/offline/TranslateActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v0}, Lcom/baikal/offline/TranslateActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "Type or speak"

    const-string v2, "\u0412\u0432\u0435\u0434\u0438\u0442\u0435 \u0438\u043b\u0438 \u0441\u043a\u0430\u0436\u0438\u0442\u0435"

    const-string v3, "\u8f93\u5165\u6216\u8bf4\u8bdd"

    invoke-virtual {v8, v3, v1, v2}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1, v12, v13}, Lcom/baikal/offline/TranslateActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 35
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, v8}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v1, v8, Lcom/baikal/offline/TranslateActivity;->input:Landroid/widget/EditText;

    iget-object v1, v8, Lcom/baikal/offline/TranslateActivity;->input:Landroid/widget/EditText;

    const/high16 v2, 0x41980000    # 19.0f

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextSize(F)V

    iget-object v1, v8, Lcom/baikal/offline/TranslateActivity;->input:Landroid/widget/EditText;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setMinLines(I)V

    iget-object v1, v8, Lcom/baikal/offline/TranslateActivity;->input:Landroid/widget/EditText;

    const/4 v2, 0x6

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setMaxLines(I)V

    iget-object v1, v8, Lcom/baikal/offline/TranslateActivity;->input:Landroid/widget/EditText;

    const/16 v10, 0x30

    invoke-virtual {v1, v10}, Landroid/widget/EditText;->setGravity(I)V

    iget-object v1, v8, Lcom/baikal/offline/TranslateActivity;->input:Landroid/widget/EditText;

    const v2, -0x62444a

    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    iget-object v1, v8, Lcom/baikal/offline/TranslateActivity;->input:Landroid/widget/EditText;

    const v2, 0x20001

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    iget-object v1, v8, Lcom/baikal/offline/TranslateActivity;->input:Landroid/widget/EditText;

    const/4 v11, 0x1

    new-array v2, v11, [Landroid/text/InputFilter;

    new-instance v3, Landroid/text/InputFilter$LengthFilter;

    const/16 v4, 0x1f4

    invoke-direct {v3, v4}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v3, v2, v9

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    iget-object v1, v8, Lcom/baikal/offline/TranslateActivity;->input:Landroid/widget/EditText;

    const/4 v2, 0x5

    invoke-virtual {v8, v0, v1, v2}, Lcom/baikal/offline/TranslateActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 36
    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/TranslateActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v9

    const-string v1, "Microphone"

    const-string v2, "\u041c\u0438\u043a\u0440\u043e\u0444\u043e\u043d"

    const-string v3, "\u8bed\u97f3\u8f93\u5165"

    invoke-virtual {v8, v3, v1, v2}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/baikal/offline/TranslateActivity$$ExternalSyntheticLambda5;

    invoke-direct {v2, v8}, Lcom/baikal/offline/TranslateActivity$$ExternalSyntheticLambda5;-><init>(Lcom/baikal/offline/TranslateActivity;)V

    const v14, -0xff8b88

    invoke-virtual {v8, v1, v15, v14, v2}, Lcom/baikal/offline/TranslateActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v8, Lcom/baikal/offline/TranslateActivity;->mic:Landroid/widget/TextView;

    iget-object v3, v8, Lcom/baikal/offline/TranslateActivity;->mic:Landroid/widget/TextView;

    const/4 v7, 0x7

    const/4 v4, 0x0

    const/16 v5, 0x2c

    move-object/from16 v1, p0

    move-object v2, v9

    invoke-virtual/range {v1 .. v7}, Lcom/baikal/offline/TranslateActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 37
    const-string v1, "Translate"

    const-string v2, "\u041f\u0435\u0440\u0435\u0432\u0435\u0441\u0442\u0438"

    const-string v3, "\u7ffb\u8bd1"

    invoke-virtual {v8, v3, v1, v2}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/baikal/offline/TranslateActivity$$ExternalSyntheticLambda6;

    invoke-direct {v2, v8}, Lcom/baikal/offline/TranslateActivity$$ExternalSyntheticLambda6;-><init>(Lcom/baikal/offline/TranslateActivity;)V

    const/4 v3, -0x1

    invoke-virtual {v8, v1, v14, v3, v2}, Lcom/baikal/offline/TranslateActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v8, Lcom/baikal/offline/TranslateActivity;->translate:Landroid/widget/TextView;

    iget-object v3, v8, Lcom/baikal/offline/TranslateActivity;->translate:Landroid/widget/TextView;

    const/4 v7, 0x0

    move-object/from16 v1, p0

    move-object v2, v9

    invoke-virtual/range {v1 .. v7}, Lcom/baikal/offline/TranslateActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    const/16 v1, 0xa

    invoke-virtual {v8, v0, v9, v1}, Lcom/baikal/offline/TranslateActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 38
    const-string v2, "Starting local translation engine\u2026"

    const-string v3, "\u0417\u0430\u043f\u0443\u0441\u043a \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0433\u043e \u043f\u0435\u0440\u0435\u0432\u043e\u0434\u0430\u2026"

    const-string v4, "\u6b63\u5728\u521d\u59cb\u5316\u672c\u5730\u7ffb\u8bd1\u5f15\u64ce\u2026"

    invoke-virtual {v8, v4, v2, v3}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41500000    # 13.0f

    const v9, -0xa68b85

    invoke-virtual {v8, v2, v3, v9}, Lcom/baikal/offline/TranslateActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v8, Lcom/baikal/offline/TranslateActivity;->status:Landroid/widget/TextView;

    iget-object v2, v8, Lcom/baikal/offline/TranslateActivity;->status:Landroid/widget/TextView;

    const/16 v7, 0x8

    invoke-virtual {v8, v0, v2, v7}, Lcom/baikal/offline/TranslateActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 39
    iget-object v0, v8, Lcom/baikal/offline/TranslateActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v0}, Lcom/baikal/offline/TranslateActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v2, "Translation"

    const-string v3, "\u041f\u0435\u0440\u0435\u0432\u043e\u0434"

    const-string v4, "\u8bd1\u6587"

    invoke-virtual {v8, v4, v2, v3}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2, v12, v13}, Lcom/baikal/offline/TranslateActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 40
    const-string v2, "\u2014"

    const/high16 v3, 0x41b80000    # 23.0f

    invoke-virtual {v8, v2, v3, v13}, Lcom/baikal/offline/TranslateActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v8, Lcom/baikal/offline/TranslateActivity;->result:Landroid/widget/TextView;

    iget-object v2, v8, Lcom/baikal/offline/TranslateActivity;->result:Landroid/widget/TextView;

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    iget-object v2, v8, Lcom/baikal/offline/TranslateActivity;->result:Landroid/widget/TextView;

    const/high16 v3, 0x42aa0000    # 85.0f

    invoke-virtual {v8, v3}, Lcom/baikal/offline/TranslateActivity;->dp(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMinHeight(I)V

    iget-object v2, v8, Lcom/baikal/offline/TranslateActivity;->result:Landroid/widget/TextView;

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v2, v8, Lcom/baikal/offline/TranslateActivity;->result:Landroid/widget/TextView;

    invoke-virtual {v8, v0, v2, v1}, Lcom/baikal/offline/TranslateActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 41
    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/TranslateActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v10

    const-string v1, "Copy"

    const-string v2, "\u041a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c"

    const-string v3, "\u590d\u5236"

    invoke-virtual {v8, v3, v1, v2}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/baikal/offline/TranslateActivity$$ExternalSyntheticLambda7;

    invoke-direct {v2, v8}, Lcom/baikal/offline/TranslateActivity$$ExternalSyntheticLambda7;-><init>(Lcom/baikal/offline/TranslateActivity;)V

    invoke-virtual {v8, v1, v15, v14, v2}, Lcom/baikal/offline/TranslateActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    const/4 v11, 0x5

    const/4 v4, 0x0

    const/16 v5, 0x28

    move-object/from16 v1, p0

    move-object v2, v10

    move v12, v7

    move v7, v11

    invoke-virtual/range {v1 .. v7}, Lcom/baikal/offline/TranslateActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 42
    const-string v1, "Show large"

    const-string v2, "\u041a\u0440\u0443\u043f\u043d\u044b\u0439 \u0442\u0435\u043a\u0441\u0442"

    const-string v3, "\u5927\u5b57\u5c55\u793a"

    invoke-virtual {v8, v3, v1, v2}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/baikal/offline/TranslateActivity$$ExternalSyntheticLambda8;

    invoke-direct {v2, v8}, Lcom/baikal/offline/TranslateActivity$$ExternalSyntheticLambda8;-><init>(Lcom/baikal/offline/TranslateActivity;)V

    invoke-virtual {v8, v1, v15, v14, v2}, Lcom/baikal/offline/TranslateActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    const/4 v7, 0x5

    move-object/from16 v1, p0

    move-object v2, v10

    invoke-virtual/range {v1 .. v7}, Lcom/baikal/offline/TranslateActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    .line 43
    const-string v1, "Speak"

    const-string v2, "\u041e\u0437\u0432\u0443\u0447\u0438\u0442\u044c"

    const-string v3, "\u6717\u8bfb"

    invoke-virtual {v8, v3, v1, v2}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/baikal/offline/TranslateActivity$$ExternalSyntheticLambda9;

    invoke-direct {v2, v8}, Lcom/baikal/offline/TranslateActivity$$ExternalSyntheticLambda9;-><init>(Lcom/baikal/offline/TranslateActivity;)V

    invoke-virtual {v8, v1, v15, v14, v2}, Lcom/baikal/offline/TranslateActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v8, Lcom/baikal/offline/TranslateActivity;->speak:Landroid/widget/TextView;

    iget-object v3, v8, Lcom/baikal/offline/TranslateActivity;->speak:Landroid/widget/TextView;

    const/4 v7, 0x0

    move-object/from16 v1, p0

    move-object v2, v10

    invoke-virtual/range {v1 .. v7}, Lcom/baikal/offline/TranslateActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    invoke-virtual {v8, v0, v10, v12}, Lcom/baikal/offline/TranslateActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 44
    const-string v0, "First translation may take several seconds. Uses English as a pivot; verify names, places and fares. Read-aloud requires an installed offline voice; no online TTS."

    const-string v1, "\u041f\u0435\u0440\u0432\u044b\u0439 \u043f\u0435\u0440\u0435\u0432\u043e\u0434 \u043c\u043e\u0436\u0435\u0442 \u0437\u0430\u043d\u044f\u0442\u044c \u043d\u0435\u0441\u043a\u043e\u043b\u044c\u043a\u043e \u0441\u0435\u043a\u0443\u043d\u0434. \u041f\u0435\u0440\u0435\u0432\u043e\u0434 \u0447\u0435\u0440\u0435\u0437 \u0430\u043d\u0433\u043b\u0438\u0439\u0441\u043a\u0438\u0439; \u043f\u0440\u043e\u0432\u0435\u0440\u044f\u0439\u0442\u0435 \u0438\u043c\u0435\u043d\u0430, \u043c\u0435\u0441\u0442\u0430 \u0438 \u0446\u0435\u043d\u044b. \u041e\u0437\u0432\u0443\u0447\u043a\u0430 \u0442\u0440\u0435\u0431\u0443\u0435\u0442 \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e\u0433\u043e \u0433\u043e\u043b\u043e\u0441\u0430."

    const-string v2, "\u9996\u6b21\u8ba1\u7b97\u53ef\u80fd\u9700\u51e0\u79d2\u5230\u51e0\u5341\u79d2\u3002\u7ffb\u8bd1\u7ecf\u82f1\u8bed\u4e2d\u8f6c\uff0c\u6ce8\u610f\u4eba\u540d\u3001\u5730\u70b9\u548c\u7968\u4ef7\u7b49\u7ec6\u8282\u3002\u6717\u8bfb\u4f9d\u8d56\u624b\u673a\u5df2\u5b89\u88c5\u7684\u79bb\u7ebf\u8bed\u97f3\uff0c\u4e0d\u4f1a\u8c03\u7528\u5728\u7ebf\u8bed\u97f3\u3002"

    invoke-virtual {v8, v2, v0, v1}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v8, v0, v1, v9}, Lcom/baikal/offline/TranslateActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, v8, Lcom/baikal/offline/TranslateActivity;->body:Landroid/widget/LinearLayout;

    const/16 v2, 0xc

    invoke-virtual {v8, v1, v0, v2}, Lcom/baikal/offline/TranslateActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 45
    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/TranslateActivity;->updateDirection()V

    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/TranslateActivity;->initWeb()V

    .line 46
    :try_start_0
    new-instance v0, Landroid/speech/tts/TextToSpeech;

    new-instance v1, Lcom/baikal/offline/TranslateActivity$$ExternalSyntheticLambda10;

    invoke-direct {v1, v8}, Lcom/baikal/offline/TranslateActivity$$ExternalSyntheticLambda10;-><init>(Lcom/baikal/offline/TranslateActivity;)V

    invoke-direct {v0, v8, v1}, Landroid/speech/tts/TextToSpeech;-><init>(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;)V

    iput-object v0, v8, Lcom/baikal/offline/TranslateActivity;->tts:Landroid/speech/tts/TextToSpeech;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 47
    :goto_0
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 137
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/baikal/offline/TranslateActivity;->dead:Z

    iput-boolean v0, p0, Lcom/baikal/offline/TranslateActivity;->stopRequested:Z

    iget v1, p0, Lcom/baikal/offline/TranslateActivity;->generation:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/baikal/offline/TranslateActivity;->generation:I

    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->web:Landroid/webkit/WebView;

    const-string v1, "BaikalNative"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->removeJavascriptInterface(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->root:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/baikal/offline/TranslateActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/baikal/offline/TranslateActivity;->web:Landroid/webkit/WebView;

    :cond_0
    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->audio:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->tts:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->stop()I

    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->shutdown()V

    :cond_1
    invoke-super {p0}, Lcom/baikal/offline/TravelUi;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 136
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/baikal/offline/TranslateActivity;->stopRequested:Z

    invoke-super {p0}, Lcom/baikal/offline/TravelUi;->onPause()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 88
    invoke-super {p0, p1, p2, p3}, Lcom/baikal/offline/TravelUi;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0x14

    if-ne p1, p2, :cond_0

    array-length p1, p3

    if-lez p1, :cond_0

    const/4 p1, 0x0

    aget p1, p3, p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/baikal/offline/TranslateActivity;->beginSpeech()V

    :cond_0
    return-void
.end method

.method speak()V
    .locals 8

    .line 131
    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->result:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u2014"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget-boolean v1, p0, Lcom/baikal/offline/TranslateActivity;->ttsReady:Z

    if-eqz v1, :cond_8

    iget-object v1, p0, Lcom/baikal/offline/TranslateActivity;->tts:Landroid/speech/tts/TextToSpeech;

    if-nez v1, :cond_1

    goto/16 :goto_3

    .line 132
    :cond_1
    iget-boolean v1, p0, Lcom/baikal/offline/TranslateActivity;->zhToRu:Z

    if-eqz v1, :cond_2

    new-instance v1, Ljava/util/Locale;

    const-string v2, "ru"

    const-string v3, "RU"

    invoke-direct {v1, v2, v3}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    sget-object v1, Ljava/util/Locale;->SIMPLIFIED_CHINESE:Ljava/util/Locale;

    :goto_0
    const/4 v2, 0x0

    :try_start_0
    iget-object v3, p0, Lcom/baikal/offline/TranslateActivity;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v3}, Landroid/speech/tts/TextToSpeech;->getVoices()Ljava/util/Set;

    move-result-object v3

    if-eqz v3, :cond_6

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    move-object v4, v2

    :cond_3
    :goto_1
    :try_start_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_4

    goto :goto_2

    :cond_4
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/speech/tts/Voice;

    invoke-virtual {v5}, Landroid/speech/tts/Voice;->isNetworkConnectionRequired()Z

    move-result v6

    if-nez v6, :cond_3

    invoke-virtual {v5}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-virtual {v5}, Landroid/speech/tts/Voice;->getFeatures()Ljava/util/Set;

    move-result-object v6

    const-string v7, "notInstalled"

    invoke-interface {v6, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    if-nez v6, :cond_3

    :try_start_2
    invoke-virtual {v5}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    if-eqz v4, :cond_5

    move-object v4, v5

    goto :goto_2

    :cond_5
    move-object v4, v5

    goto :goto_1

    :catch_0
    move-exception v1

    move-object v4, v5

    goto :goto_2

    :catch_1
    move-exception v1

    goto :goto_2

    :cond_6
    move-object v4, v2

    goto :goto_2

    :catch_2
    move-exception v1

    move-object v4, v2

    .line 133
    :goto_2
    if-nez v4, :cond_7

    const-string v0, "Install a matching offline voice in system settings"

    const-string v1, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0435 \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u044b\u0439 \u0433\u043e\u043b\u043e\u0441 \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445"

    const-string v2, "\u8bf7\u5148\u5728\u7cfb\u7edf\u8bed\u97f3\u8bbe\u7f6e\u5b89\u88c5\u5bf9\u5e94\u79bb\u7ebf\u8bed\u97f3"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/baikal/offline/TranslateActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 134
    :cond_7
    iget-object v1, p0, Lcom/baikal/offline/TranslateActivity;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v1, v4}, Landroid/speech/tts/TextToSpeech;->setVoice(Landroid/speech/tts/Voice;)I

    iget-object v1, p0, Lcom/baikal/offline/TranslateActivity;->tts:Landroid/speech/tts/TextToSpeech;

    const v3, 0x3f68f5c3    # 0.91f

    invoke-virtual {v1, v3}, Landroid/speech/tts/TextToSpeech;->setSpeechRate(F)I

    iget-object v1, p0, Lcom/baikal/offline/TranslateActivity;->tts:Landroid/speech/tts/TextToSpeech;

    const/4 v3, 0x0

    const-string v4, "baikal-tts"

    invoke-virtual {v1, v0, v3, v2, v4}, Landroid/speech/tts/TextToSpeech;->speak(Ljava/lang/CharSequence;ILandroid/os/Bundle;Ljava/lang/String;)I

    .line 135
    return-void

    .line 131
    :cond_8
    :goto_3
    const-string v0, "Offline voice unavailable"

    const-string v1, "\u041e\u0444\u043b\u0430\u0439\u043d-\u043e\u0437\u0432\u0443\u0447\u043a\u0430 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u0430"

    const-string v2, "\u672a\u5b89\u88c5\u79bb\u7ebf\u6717\u8bfb\u5f15\u64ce"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/baikal/offline/TranslateActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method swap()V
    .locals 4

    .line 49
    iget-boolean v0, p0, Lcom/baikal/offline/TranslateActivity;->recording:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/baikal/offline/TranslateActivity;->working:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->result:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iget-boolean v1, p0, Lcom/baikal/offline/TranslateActivity;->zhToRu:Z

    xor-int/lit8 v1, v1, 0x1

    iput-boolean v1, p0, Lcom/baikal/offline/TranslateActivity;->zhToRu:Z

    iget-object v1, p0, Lcom/baikal/offline/TranslateActivity;->input:Landroid/widget/EditText;

    const-string v2, "\u2014"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v0, ""

    :cond_1
    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->result:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Lcom/baikal/offline/TranslateActivity;->updateDirection()V

    return-void

    :cond_2
    :goto_0
    const-string v0, "Finish the current action first"

    const-string v1, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0437\u0430\u0432\u0435\u0440\u0448\u0438\u0442\u0435 \u0434\u0435\u0439\u0441\u0442\u0432\u0438\u0435"

    const-string v2, "\u8bf7\u5148\u7ed3\u675f\u5f53\u524d\u64cd\u4f5c"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/baikal/offline/TranslateActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method updateDirection()V
    .locals 4

    .line 48
    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->fromLabel:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/baikal/offline/TranslateActivity;->zhToRu:Z

    const-string v2, "\u4e2d\u6587"

    const-string v3, "\u0420\u0443\u0441\u0441\u043a\u0438\u0439"

    if-eqz v1, :cond_0

    move-object v1, v2

    goto :goto_0

    :cond_0
    move-object v1, v3

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->toLabel:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/baikal/offline/TranslateActivity;->zhToRu:Z

    if-eqz v1, :cond_1

    move-object v2, v3

    :cond_1
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/baikal/offline/TranslateActivity;->input:Landroid/widget/EditText;

    iget-boolean v1, p0, Lcom/baikal/offline/TranslateActivity;->zhToRu:Z

    if-eqz v1, :cond_2

    const-string v1, "\u8f93\u5165\u4e2d\u6587\u2026"

    goto :goto_1

    :cond_2
    const-string v1, "\u0412\u0432\u0435\u0434\u0438\u0442\u0435 \u0442\u0435\u043a\u0441\u0442\u2026"

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    return-void
.end method
