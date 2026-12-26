.class Lcom/baikal/offline/MainActivity$Poi;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/baikal/offline/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Poi"
.end annotation


# instance fields
.field cat:Ljava/lang/String;

.field en:Ljava/lang/String;

.field id:J

.field rank:I

.field ru:Ljava/lang/String;

.field x:F

.field y:F

.field zh:Ljava/lang/String;


# direct methods
.method constructor <init>(JFFLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/baikal/offline/MainActivity$Poi;->id:J

    iput p3, p0, Lcom/baikal/offline/MainActivity$Poi;->x:F

    iput p4, p0, Lcom/baikal/offline/MainActivity$Poi;->y:F

    iput-object p5, p0, Lcom/baikal/offline/MainActivity$Poi;->cat:Ljava/lang/String;

    iput-object p6, p0, Lcom/baikal/offline/MainActivity$Poi;->ru:Ljava/lang/String;

    iput-object p7, p0, Lcom/baikal/offline/MainActivity$Poi;->en:Ljava/lang/String;

    iput-object p8, p0, Lcom/baikal/offline/MainActivity$Poi;->zh:Ljava/lang/String;

    iput p9, p0, Lcom/baikal/offline/MainActivity$Poi;->rank:I

    return-void
.end method
