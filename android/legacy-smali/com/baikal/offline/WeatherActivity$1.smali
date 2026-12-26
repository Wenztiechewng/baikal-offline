.class Lcom/baikal/offline/WeatherActivity$1;
.super Ljava/lang/Object;
.source "WeatherActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/baikal/offline/WeatherActivity;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/baikal/offline/WeatherActivity;


# direct methods
.method constructor <init>(Lcom/baikal/offline/WeatherActivity;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/baikal/offline/WeatherActivity$1;->this$0:Lcom/baikal/offline/WeatherActivity;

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

    .line 63
    iget-object p1, p0, Lcom/baikal/offline/WeatherActivity$1;->this$0:Lcom/baikal/offline/WeatherActivity;

    iget p1, p1, Lcom/baikal/offline/WeatherActivity;->place:I

    if-eq p3, p1, :cond_0

    iget-object p1, p0, Lcom/baikal/offline/WeatherActivity$1;->this$0:Lcom/baikal/offline/WeatherActivity;

    const/4 p2, 0x1

    invoke-virtual {p1, p3, p2}, Lcom/baikal/offline/WeatherActivity;->selectPlace(IZ)V

    :cond_0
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

    .line 63
    return-void
.end method
