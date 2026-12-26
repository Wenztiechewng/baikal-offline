.class public final synthetic Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/baikal/offline/WeatherActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Lorg/json/JSONObject;

.field public final synthetic f$5:J


# direct methods
.method public synthetic constructor <init>(Lcom/baikal/offline/WeatherActivity;IILjava/lang/String;Lorg/json/JSONObject;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda4;->f$0:Lcom/baikal/offline/WeatherActivity;

    iput p2, p0, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda4;->f$1:I

    iput p3, p0, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda4;->f$2:I

    iput-object p4, p0, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda4;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda4;->f$4:Lorg/json/JSONObject;

    iput-wide p6, p0, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda4;->f$5:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda4;->f$0:Lcom/baikal/offline/WeatherActivity;

    iget v1, p0, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda4;->f$1:I

    iget v2, p0, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda4;->f$2:I

    iget-object v3, p0, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda4;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda4;->f$4:Lorg/json/JSONObject;

    iget-wide v5, p0, Lcom/baikal/offline/WeatherActivity$$ExternalSyntheticLambda4;->f$5:J

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/WeatherActivity;->lambda$7$com-baikal-offline-WeatherActivity(IILjava/lang/String;Lorg/json/JSONObject;J)V

    return-void
.end method
