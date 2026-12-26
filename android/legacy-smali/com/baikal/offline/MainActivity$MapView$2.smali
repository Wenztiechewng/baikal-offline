.class Lcom/baikal/offline/MainActivity$MapView$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/baikal/offline/MainActivity$MapView;-><init>(Lcom/baikal/offline/MainActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/baikal/offline/MainActivity$MapView;


# direct methods
.method constructor <init>(Lcom/baikal/offline/MainActivity$MapView;)V
    .locals 0

    .line 178
    iput-object p1, p0, Lcom/baikal/offline/MainActivity$MapView$2;->this$1:Lcom/baikal/offline/MainActivity$MapView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 178
    iget-object v0, p0, Lcom/baikal/offline/MainActivity$MapView$2;->this$1:Lcom/baikal/offline/MainActivity$MapView;

    iget-object v1, p0, Lcom/baikal/offline/MainActivity$MapView$2;->this$1:Lcom/baikal/offline/MainActivity$MapView;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/baikal/offline/MainActivity$MapView;->wx(F)F

    move-result v1

    iget-object v2, p0, Lcom/baikal/offline/MainActivity$MapView$2;->this$1:Lcom/baikal/offline/MainActivity$MapView;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v2, p1}, Lcom/baikal/offline/MainActivity$MapView;->wy(F)F

    move-result p1

    iget-object v2, p0, Lcom/baikal/offline/MainActivity$MapView$2;->this$1:Lcom/baikal/offline/MainActivity$MapView;

    iget v2, v2, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    const v3, 0x3fe66666    # 1.8f

    div-float/2addr v2, v3

    invoke-virtual {v0, v1, p1, v2}, Lcom/baikal/offline/MainActivity$MapView;->move(FFF)V

    const/4 p1, 0x1

    return p1
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 178
    const/4 p1, 0x1

    return p1
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 178
    iget-object v0, p0, Lcom/baikal/offline/MainActivity$MapView$2;->this$1:Lcom/baikal/offline/MainActivity$MapView;

    iget-boolean v0, v0, Lcom/baikal/offline/MainActivity$MapView;->scaling:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/baikal/offline/MainActivity$MapView$2;->this$1:Lcom/baikal/offline/MainActivity$MapView;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v0, v1, p1}, Lcom/baikal/offline/MainActivity$MapView;->select(FF)V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
