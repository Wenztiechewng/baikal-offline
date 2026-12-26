.class final Lcom/baikal/offline/TripData;
.super Ljava/lang/Object;
.source "TripData.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/baikal/offline/TripData$Pin;
    }
.end annotation


# static fields
.field static final PINS:[Lcom/baikal/offline/TripData$Pin;


# direct methods
.method static constructor <clinit>()V
    .locals 26

    .line 11
    const/4 v0, 0x6

    new-array v0, v0, [Lcom/baikal/offline/TripData$Pin;

    .line 12
    new-instance v13, Lcom/baikal/offline/TripData$Pin;

    const-string v11, ""

    const-string v12, "https://iktport.ru/ru/about/airportcontacts"

    const/4 v2, 0x0

    const-wide v3, 0x404a22efb8184e9aL    # 52.272940647

    const-wide v5, 0x405a16c51702c854L    # 104.355779412

    const-string v7, "\u4f0a\u5c14\u5e93\u8328\u514b\u673a\u573a \u00b7 \u56fd\u9645\u822a\u7ad9\u697c"

    const-string v8, "Irkutsk Airport \u00b7 International Terminal"

    const-string v9, "\u0410\u044d\u0440\u043e\u043f\u043e\u0440\u0442 \u0418\u0440\u043a\u0443\u0442\u0441\u043a, \u043c\u0435\u0436\u0434\u0443\u043d\u0430\u0440\u043e\u0434\u043d\u044b\u0439 \u0442\u0435\u0440\u043c\u0438\u043d\u0430\u043b"

    const-string v10, "\u0418\u0440\u043a\u0443\u0442\u0441\u043a, \u0443\u043b. \u0428\u0438\u0440\u044f\u043c\u043e\u0432\u0430, 13"

    move-object v1, v13

    invoke-direct/range {v1 .. v12}, Lcom/baikal/offline/TripData$Pin;-><init>(IDDLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    aput-object v13, v0, v1

    .line 13
    new-instance v1, Lcom/baikal/offline/TripData$Pin;

    const-string v24, ""

    const-string v25, "https://montanahostel38.ru/contacts/"

    const/4 v15, 0x1

    const-wide v16, 0x404a24d896487020L    # 52.287859712

    const-wide v18, 0x405a12c8768ae591L    # 104.293485294

    const-string v20, "\u8499\u5854\u7eb3\u65c5\u820d"

    const-string v21, "Montana Hostel"

    const-string v22, "\u0425\u043e\u0441\u0442\u0435\u043b Montana"

    const-string v23, "\u0418\u0440\u043a\u0443\u0442\u0441\u043a, \u0443\u043b. \u041a\u0430\u0440\u043b\u0430 \u041b\u0438\u0431\u043a\u043d\u0435\u0445\u0442\u0430, 6"

    move-object v14, v1

    invoke-direct/range {v14 .. v25}, Lcom/baikal/offline/TripData$Pin;-><init>(IDDLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 14
    new-instance v1, Lcom/baikal/offline/TripData$Pin;

    const-string v13, ""

    const-string v14, "https://legend-of-baikal.ru/contacts/"

    const/4 v4, 0x2

    const-wide v5, 0x4049efbeb9e492bcL    # 51.873008

    const-wide v7, 0x405a35074213a0c7L    # 104.828568

    const-string v9, "\u8d1d\u52a0\u5c14\u6e56\u4f20\u8bf4\u9152\u5e97"

    const-string v10, "Legenda Bajkala Hotel"

    const-string v11, "\u041e\u0442\u0435\u043b\u044c \u00ab\u041b\u0435\u0433\u0435\u043d\u0434\u0430 \u0411\u0430\u0439\u043a\u0430\u043b\u0430\u00bb"

    const-string v12, "\u041b\u0438\u0441\u0442\u0432\u044f\u043d\u043a\u0430, \u0443\u043b. \u0418\u0441\u0442\u043e\u043a \u0410\u043d\u0433\u0430\u0440\u044b, 11"

    move-object v3, v1

    invoke-direct/range {v3 .. v14}, Lcom/baikal/offline/TripData$Pin;-><init>(IDDLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    .line 15
    new-instance v1, Lcom/baikal/offline/TripData$Pin;

    const-string v13, ""

    const-string v14, ""

    const/4 v4, 0x3

    const-wide v5, 0x404a2517f14323c1L    # 52.289793165

    const-wide v7, 0x405a138143d34fafL    # 104.304764706

    const-string v9, "\u4f0a\u5c14\u5e93\u8328\u514b\u6c7d\u8f66\u603b\u7ad9"

    const-string v10, "Irkutsk Bus Station"

    const-string v11, "\u0410\u0432\u0442\u043e\u0432\u043e\u043a\u0437\u0430\u043b \u0418\u0440\u043a\u0443\u0442\u0441\u043a"

    const-string v12, "\u0418\u0440\u043a\u0443\u0442\u0441\u043a, \u0410\u0432\u0442\u043e\u0432\u043e\u043a\u0437\u0430\u043b"

    move-object v3, v1

    invoke-direct/range {v3 .. v14}, Lcom/baikal/offline/TripData$Pin;-><init>(IDDLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    .line 16
    new-instance v1, Lcom/baikal/offline/TripData$Pin;

    const-string v13, ""

    const-string v14, ""

    const/4 v4, 0x4

    const-wide v5, 0x404a241d77b73e12L    # 52.282149281

    const-wide v7, 0x405a12f0f0f08fedL    # 104.295955882

    const-string v9, "\u4e2d\u5fc3\u5e02\u573a\u6c7d\u8f66\u7ad9"

    const-string v10, "Central Market Bus Stop"

    const-string v11, "\u0426\u0435\u043d\u0442\u0440\u0430\u043b\u044c\u043d\u044b\u0439 \u0440\u044b\u043d\u043e\u043a"

    const-string v12, "\u0418\u0440\u043a\u0443\u0442\u0441\u043a, \u0426\u0435\u043d\u0442\u0440\u0430\u043b\u044c\u043d\u044b\u0439 \u0440\u044b\u043d\u043e\u043a"

    move-object v3, v1

    invoke-direct/range {v3 .. v14}, Lcom/baikal/offline/TripData$Pin;-><init>(IDDLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x4

    aput-object v1, v0, v2

    .line 17
    new-instance v1, Lcom/baikal/offline/TripData$Pin;

    const-string v13, ""

    const-string v14, ""

    const/4 v4, 0x5

    const-wide v5, 0x4049ef18f94b2fffL    # 51.86794964

    const-wide v7, 0x405a35499b86fc00L    # 104.832617647

    const-string v9, "\u8d1d\u52a0\u5c14\u6e56\u535a\u7269\u9986"

    const-string v10, "Baikal Museum"

    const-string v11, "\u0411\u0430\u0439\u043a\u0430\u043b\u044c\u0441\u043a\u0438\u0439 \u043c\u0443\u0437\u0435\u0439"

    const-string v12, "\u041b\u0438\u0441\u0442\u0432\u044f\u043d\u043a\u0430, \u0411\u0430\u0439\u043a\u0430\u043b\u044c\u0441\u043a\u0438\u0439 \u043c\u0443\u0437\u0435\u0439"

    move-object v3, v1

    invoke-direct/range {v3 .. v14}, Lcom/baikal/offline/TripData$Pin;-><init>(IDDLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x5

    aput-object v1, v0, v2

    .line 11
    sput-object v0, Lcom/baikal/offline/TripData;->PINS:[Lcom/baikal/offline/TripData$Pin;

    .line 18
    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static primary(I)Z
    .locals 1

    .line 19
    if-ltz p0, :cond_0

    const/4 v0, 0x3

    if-ge p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
