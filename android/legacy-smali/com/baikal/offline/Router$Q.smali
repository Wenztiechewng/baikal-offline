.class Lcom/baikal/offline/Router$Q;
.super Ljava/lang/Object;
.source "Router.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/baikal/offline/Router;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Q"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/baikal/offline/Router$Q;",
        ">;"
    }
.end annotation


# instance fields
.field f:F

.field i:I


# direct methods
.method constructor <init>(IF)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/baikal/offline/Router$Q;->i:I

    iput p2, p0, Lcom/baikal/offline/Router$Q;->f:F

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/baikal/offline/Router$Q;)I
    .locals 1

    .line 18
    iget v0, p0, Lcom/baikal/offline/Router$Q;->f:F

    iget p1, p1, Lcom/baikal/offline/Router$Q;->f:F

    invoke-static {v0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 1
    check-cast p1, Lcom/baikal/offline/Router$Q;

    invoke-virtual {p0, p1}, Lcom/baikal/offline/Router$Q;->compareTo(Lcom/baikal/offline/Router$Q;)I

    move-result p1

    return p1
.end method
