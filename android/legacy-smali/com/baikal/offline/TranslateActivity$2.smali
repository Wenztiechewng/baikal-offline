.class Lcom/baikal/offline/TranslateActivity$2;
.super Landroid/webkit/WebViewClient;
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

    .line 57
    iput-object p1, p0, Lcom/baikal/offline/TranslateActivity$2;->this$0:Lcom/baikal/offline/TranslateActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onRenderProcessGone(Landroid/webkit/WebView;Landroid/webkit/RenderProcessGoneDetail;)Z
    .locals 3

    .line 68
    iget-object p2, p0, Lcom/baikal/offline/TranslateActivity$2;->this$0:Lcom/baikal/offline/TranslateActivity;

    const/4 v0, 0x0

    iput-boolean v0, p2, Lcom/baikal/offline/TranslateActivity;->working:Z

    iget-object p2, p0, Lcom/baikal/offline/TranslateActivity$2;->this$0:Lcom/baikal/offline/TranslateActivity;

    iput-boolean v0, p2, Lcom/baikal/offline/TranslateActivity;->engineReady:Z

    iget-object p2, p0, Lcom/baikal/offline/TranslateActivity$2;->this$0:Lcom/baikal/offline/TranslateActivity;

    iget-object p2, p2, Lcom/baikal/offline/TranslateActivity;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    invoke-virtual {p1}, Landroid/webkit/WebView;->destroy()V

    iget-object p1, p0, Lcom/baikal/offline/TranslateActivity$2;->this$0:Lcom/baikal/offline/TranslateActivity;

    const/4 p2, 0x0

    iput-object p2, p1, Lcom/baikal/offline/TranslateActivity;->web:Landroid/webkit/WebView;

    iget-object p1, p0, Lcom/baikal/offline/TranslateActivity$2;->this$0:Lcom/baikal/offline/TranslateActivity;

    iget-object p1, p1, Lcom/baikal/offline/TranslateActivity;->status:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/baikal/offline/TranslateActivity$2;->this$0:Lcom/baikal/offline/TranslateActivity;

    const-string v0, "Local engine stopped. Reopen translation."

    const-string v1, "\u041b\u043e\u043a\u0430\u043b\u044c\u043d\u044b\u0439 \u0434\u0432\u0438\u0436\u043e\u043a \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d. \u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u043f\u0435\u0440\u0435\u0432\u043e\u0434 \u0441\u043d\u043e\u0432\u0430."

    const-string v2, "\u672c\u5730\u5f15\u64ce\u9700\u8981\u91cd\u542f\uff1b\u8bf7\u91cd\u65b0\u6253\u5f00\u7ffb\u8bd1\u9875\u3002"

    invoke-virtual {p2, v2, v0, v1}, Lcom/baikal/offline/TranslateActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    return p1
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .locals 4

    .line 60
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "https://baikal.local.invalid/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_b

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getMethod()Ljava/lang/String;

    move-result-object p1

    const-string v0, "GET"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto/16 :goto_4

    .line 61
    :cond_0
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_a

    const-string p2, ".."

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_a

    const-string p2, "\\"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_1

    goto/16 :goto_3

    .line 62
    :cond_1
    const-string p2, "/"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 63
    :cond_2
    const-string p2, "translate/"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_3

    iget-object p1, p0, Lcom/baikal/offline/TranslateActivity$2;->this$0:Lcom/baikal/offline/TranslateActivity;

    invoke-virtual {p1}, Lcom/baikal/offline/TranslateActivity;->blocked()Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1

    .line 64
    :cond_3
    const-string p2, ".js"

    invoke-virtual {p1, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const-string v1, ".json"

    const-string v2, ".html"

    if-eqz v0, :cond_4

    const-string v0, "application/javascript"

    goto :goto_0

    :cond_4
    invoke-virtual {p1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "text/html"

    goto :goto_0

    :cond_5
    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "application/json"

    goto :goto_0

    :cond_6
    const-string v0, ".wasm"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "application/wasm"

    goto :goto_0

    :cond_7
    const-string v0, "application/octet-stream"

    .line 65
    :goto_0
    :try_start_0
    new-instance v3, Landroid/webkit/WebResourceResponse;

    invoke-virtual {p1, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_9

    invoke-virtual {p1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_9

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_8

    goto :goto_1

    :cond_8
    const/4 p2, 0x0

    goto :goto_2

    :cond_9
    :goto_1
    const-string p2, "UTF-8"

    :goto_2
    iget-object v1, p0, Lcom/baikal/offline/TranslateActivity$2;->this$0:Lcom/baikal/offline/TranslateActivity;

    invoke-virtual {v1}, Lcom/baikal/offline/TranslateActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v3, v0, p2, p1}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v3

    .line 66
    :catch_0
    move-exception p1

    iget-object p1, p0, Lcom/baikal/offline/TranslateActivity$2;->this$0:Lcom/baikal/offline/TranslateActivity;

    invoke-virtual {p1}, Lcom/baikal/offline/TranslateActivity;->blocked()Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1

    .line 61
    :cond_a
    :goto_3
    iget-object p1, p0, Lcom/baikal/offline/TranslateActivity$2;->this$0:Lcom/baikal/offline/TranslateActivity;

    invoke-virtual {p1}, Lcom/baikal/offline/TranslateActivity;->blocked()Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1

    .line 60
    :cond_b
    :goto_4
    iget-object p1, p0, Lcom/baikal/offline/TranslateActivity$2;->this$0:Lcom/baikal/offline/TranslateActivity;

    invoke-virtual {p1}, Lcom/baikal/offline/TranslateActivity;->blocked()Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 0

    .line 58
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "https://baikal.local.invalid/"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method
