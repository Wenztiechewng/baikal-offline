.class Lcom/baikal/offline/MainActivity$MapView$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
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

    .line 177
    iput-object p1, p0, Lcom/baikal/offline/MainActivity$MapView$1;->this$1:Lcom/baikal/offline/MainActivity$MapView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 6

    .line 177
    iget-object v0, p0, Lcom/baikal/offline/MainActivity$MapView$1;->this$1:Lcom/baikal/offline/MainActivity$MapView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/baikal/offline/MainActivity$MapView;->wx(F)F

    move-result v0

    iget-object v1, p0, Lcom/baikal/offline/MainActivity$MapView$1;->this$1:Lcom/baikal/offline/MainActivity$MapView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/baikal/offline/MainActivity$MapView;->wy(F)F

    move-result v1

    iget-object v2, p0, Lcom/baikal/offline/MainActivity$MapView$1;->this$1:Lcom/baikal/offline/MainActivity$MapView;

    iget-object v3, p0, Lcom/baikal/offline/MainActivity$MapView$1;->this$1:Lcom/baikal/offline/MainActivity$MapView;

    iget-object v4, p0, Lcom/baikal/offline/MainActivity$MapView$1;->this$1:Lcom/baikal/offline/MainActivity$MapView;

    iget v4, v4, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v5

    div-float/2addr v4, v5

    invoke-virtual {v3, v4}, Lcom/baikal/offline/MainActivity$MapView;->clamp(F)F

    move-result v3

    iput v3, v2, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    iget-object v2, p0, Lcom/baikal/offline/MainActivity$MapView$1;->this$1:Lcom/baikal/offline/MainActivity$MapView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v3

    iget-object v4, p0, Lcom/baikal/offline/MainActivity$MapView$1;->this$1:Lcom/baikal/offline/MainActivity$MapView;

    invoke-virtual {v4}, Lcom/baikal/offline/MainActivity$MapView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    sub-float/2addr v3, v4

    iget-object v4, p0, Lcom/baikal/offline/MainActivity$MapView$1;->this$1:Lcom/baikal/offline/MainActivity$MapView;

    iget v4, v4, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    mul-float/2addr v3, v4

    sub-float/2addr v0, v3

    iput v0, v2, Lcom/baikal/offline/MainActivity$MapView;->cx:F

    iget-object v0, p0, Lcom/baikal/offline/MainActivity$MapView$1;->this$1:Lcom/baikal/offline/MainActivity$MapView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result p1

    iget-object v2, p0, Lcom/baikal/offline/MainActivity$MapView$1;->this$1:Lcom/baikal/offline/MainActivity$MapView;

    invoke-virtual {v2}, Lcom/baikal/offline/MainActivity$MapView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v5

    sub-float/2addr p1, v2

    iget-object v2, p0, Lcom/baikal/offline/MainActivity$MapView$1;->this$1:Lcom/baikal/offline/MainActivity$MapView;

    iget v2, v2, Lcom/baikal/offline/MainActivity$MapView;->mpp:F

    mul-float/2addr p1, v2

    add-float/2addr v1, p1

    iput v1, v0, Lcom/baikal/offline/MainActivity$MapView;->cy:F

    iget-object p1, p0, Lcom/baikal/offline/MainActivity$MapView$1;->this$1:Lcom/baikal/offline/MainActivity$MapView;

    invoke-virtual {p1}, Lcom/baikal/offline/MainActivity$MapView;->limit()V

    iget-object p1, p0, Lcom/baikal/offline/MainActivity$MapView$1;->this$1:Lcom/baikal/offline/MainActivity$MapView;

    invoke-virtual {p1}, Lcom/baikal/offline/MainActivity$MapView;->invalidate()V

    iget-object p1, p0, Lcom/baikal/offline/MainActivity$MapView$1;->this$1:Lcom/baikal/offline/MainActivity$MapView;

    invoke-virtual {p1}, Lcom/baikal/offline/MainActivity$MapView;->schedule()V

    const/4 p1, 0x1

    return p1
.end method

.method public onScaleBegin(Landroid/view/ScaleGestureDetector;)Z
    .locals 1

    .line 177
    iget-object p1, p0, Lcom/baikal/offline/MainActivity$MapView$1;->this$1:Lcom/baikal/offline/MainActivity$MapView;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/baikal/offline/MainActivity$MapView;->scaling:Z

    return v0
.end method

.method public onScaleEnd(Landroid/view/ScaleGestureDetector;)V
    .locals 1

    .line 177
    iget-object p1, p0, Lcom/baikal/offline/MainActivity$MapView$1;->this$1:Lcom/baikal/offline/MainActivity$MapView;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/baikal/offline/MainActivity$MapView;->scaling:Z

    iget-object p1, p0, Lcom/baikal/offline/MainActivity$MapView$1;->this$1:Lcom/baikal/offline/MainActivity$MapView;

    invoke-virtual {p1}, Lcom/baikal/offline/MainActivity$MapView;->schedule()V

    return-void
.end method
