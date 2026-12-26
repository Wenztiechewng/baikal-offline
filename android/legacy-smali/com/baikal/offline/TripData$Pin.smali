.class Lcom/baikal/offline/TripData$Pin;
.super Ljava/lang/Object;
.source "TripData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/baikal/offline/TripData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Pin"
.end annotation


# instance fields
.field final address:Ljava/lang/String;

.field final en:Ljava/lang/String;

.field final index:I

.field final lat:D

.field final lon:D

.field final phone:Ljava/lang/String;

.field final ru:Ljava/lang/String;

.field final site:Ljava/lang/String;

.field final zh:Ljava/lang/String;


# direct methods
.method constructor <init>(IDDLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/baikal/offline/TripData$Pin;->index:I

    iput-wide p2, p0, Lcom/baikal/offline/TripData$Pin;->lat:D

    iput-wide p4, p0, Lcom/baikal/offline/TripData$Pin;->lon:D

    iput-object p6, p0, Lcom/baikal/offline/TripData$Pin;->zh:Ljava/lang/String;

    iput-object p7, p0, Lcom/baikal/offline/TripData$Pin;->en:Ljava/lang/String;

    iput-object p8, p0, Lcom/baikal/offline/TripData$Pin;->ru:Ljava/lang/String;

    iput-object p9, p0, Lcom/baikal/offline/TripData$Pin;->address:Ljava/lang/String;

    iput-object p10, p0, Lcom/baikal/offline/TripData$Pin;->phone:Ljava/lang/String;

    iput-object p11, p0, Lcom/baikal/offline/TripData$Pin;->site:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method label(I)Ljava/lang/String;
    .locals 1

    .line 8
    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/baikal/offline/TripData$Pin;->zh:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    iget-object p1, p0, Lcom/baikal/offline/TripData$Pin;->en:Ljava/lang/String;

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/baikal/offline/TripData$Pin;->ru:Ljava/lang/String;

    :goto_0
    return-object p1
.end method

.method poi()Lcom/baikal/offline/MainActivity$Poi;
    .locals 11

    .line 9
    new-instance v10, Lcom/baikal/offline/MainActivity$Poi;

    iget v0, p0, Lcom/baikal/offline/TripData$Pin;->index:I

    rsub-int v0, v0, -0x3e8

    int-to-long v1, v0

    invoke-virtual {p0}, Lcom/baikal/offline/TripData$Pin;->x()F

    move-result v3

    invoke-virtual {p0}, Lcom/baikal/offline/TripData$Pin;->y()F

    move-result v4

    iget v0, p0, Lcom/baikal/offline/TripData$Pin;->index:I

    if-nez v0, :cond_0

    const-string v0, "transport"

    :goto_0
    move-object v5, v0

    goto :goto_1

    :cond_0
    iget v0, p0, Lcom/baikal/offline/TripData$Pin;->index:I

    const/4 v5, 0x3

    if-ge v0, v5, :cond_1

    const-string v0, "stay"

    goto :goto_0

    :cond_1
    const-string v0, "sight"

    goto :goto_0

    :goto_1
    iget-object v6, p0, Lcom/baikal/offline/TripData$Pin;->ru:Ljava/lang/String;

    iget-object v7, p0, Lcom/baikal/offline/TripData$Pin;->en:Ljava/lang/String;

    iget-object v8, p0, Lcom/baikal/offline/TripData$Pin;->zh:Ljava/lang/String;

    const/16 v9, 0xa

    move-object v0, v10

    invoke-direct/range {v0 .. v9}, Lcom/baikal/offline/MainActivity$Poi;-><init>(JFFLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-object v10
.end method

.method x()F
    .locals 2

    .line 6
    iget-wide v0, p0, Lcom/baikal/offline/TripData$Pin;->lon:D

    invoke-static {v0, v1}, Lcom/baikal/offline/MainActivity;->mx(D)F

    move-result v0

    return v0
.end method

.method y()F
    .locals 2

    .line 7
    iget-wide v0, p0, Lcom/baikal/offline/TripData$Pin;->lat:D

    invoke-static {v0, v1}, Lcom/baikal/offline/MainActivity;->my(D)F

    move-result v0

    return v0
.end method
