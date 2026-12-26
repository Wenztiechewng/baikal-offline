.class Lcom/baikal/offline/Router$Result;
.super Ljava/lang/Object;
.source "Router.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/baikal/offline/Router;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Result"
.end annotation


# instance fields
.field km:F

.field minutes:F

.field points:[F


# direct methods
.method constructor <init>([FFF)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/baikal/offline/Router$Result;->points:[F

    iput p2, p0, Lcom/baikal/offline/Router$Result;->km:F

    iput p3, p0, Lcom/baikal/offline/Router$Result;->minutes:F

    return-void
.end method
