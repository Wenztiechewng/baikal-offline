.class public final Lcom/baikal/offline/ToolsActivity;
.super Lcom/baikal/offline/TravelUi;
.source "ToolsActivity.java"


# instance fields
.field PHRASES:[[Ljava/lang/String;

.field amount:Landroid/widget/EditText;

.field final buy:Ljava/math/BigDecimal;

.field converted:Landroid/widget/TextView;

.field entries:Landroid/widget/LinearLayout;

.field final hundred:Ljava/math/BigDecimal;

.field note:Landroid/widget/EditText;

.field page:I

.field pref:Landroid/content/SharedPreferences;

.field rateType:I

.field final ref:Ljava/math/BigDecimal;

.field roubles:Z

.field final sell:Ljava/math/BigDecimal;

.field sourceRate:Landroid/widget/TextView;

.field total:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 43

    .line 15
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Lcom/baikal/offline/TravelUi;-><init>()V

    .line 16
    const/4 v1, 0x0

    iput v1, v0, Lcom/baikal/offline/ToolsActivity;->page:I

    .line 17
    new-instance v2, Ljava/math/BigDecimal;

    const-string v3, "8.15"

    invoke-direct {v2, v3}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    iput-object v2, v0, Lcom/baikal/offline/ToolsActivity;->ref:Ljava/math/BigDecimal;

    new-instance v2, Ljava/math/BigDecimal;

    const-string v3, "7.84"

    invoke-direct {v2, v3}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    iput-object v2, v0, Lcom/baikal/offline/ToolsActivity;->buy:Ljava/math/BigDecimal;

    new-instance v2, Ljava/math/BigDecimal;

    const-string v3, "8.24"

    invoke-direct {v2, v3}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    iput-object v2, v0, Lcom/baikal/offline/ToolsActivity;->sell:Ljava/math/BigDecimal;

    new-instance v2, Ljava/math/BigDecimal;

    const-string v3, "100"

    invoke-direct {v2, v3}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    iput-object v2, v0, Lcom/baikal/offline/ToolsActivity;->hundred:Ljava/math/BigDecimal;

    .line 18
    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/baikal/offline/ToolsActivity;->roubles:Z

    iput v1, v0, Lcom/baikal/offline/ToolsActivity;->rateType:I

    .line 62
    nop

    .line 63
    const-string v7, "Please take me to this address."

    const-string v8, "\u041f\u043e\u0436\u0430\u043b\u0443\u0439\u0441\u0442\u0430, \u043e\u0442\u0432\u0435\u0437\u0438\u0442\u0435 \u043c\u0435\u043d\u044f \u043f\u043e \u044d\u0442\u043e\u043c\u0443 \u0430\u0434\u0440\u0435\u0441\u0443."

    const-string v3, "\u4ea4\u901a"

    const-string v4, "Transport"

    const-string v5, "\u0422\u0440\u0430\u043d\u0441\u043f\u043e\u0440\u0442"

    const-string v6, "\u8bf7\u5e26\u6211\u53bb\u8fd9\u4e2a\u5730\u5740\u3002"

    filled-new-array/range {v3 .. v8}, [Ljava/lang/String;

    move-result-object v9

    .line 64
    const-string v5, "How do I get to Irkutsk railway station?"

    const-string v6, "\u041f\u043e\u0434\u0441\u043a\u0430\u0436\u0438\u0442\u0435, \u043f\u043e\u0436\u0430\u043b\u0443\u0439\u0441\u0442\u0430, \u043a\u0430\u043a \u0434\u043e\u0431\u0440\u0430\u0442\u044c\u0441\u044f \u0434\u043e \u0436\u0435\u043b\u0435\u0437\u043d\u043e\u0434\u043e\u0440\u043e\u0436\u043d\u043e\u0433\u043e \u0432\u043e\u043a\u0437\u0430\u043b\u0430 \u0418\u0440\u043a\u0443\u0442\u0441\u043a\u0430?"

    const-string v1, "\u4ea4\u901a"

    const-string v2, "Transport"

    const-string v3, "\u0422\u0440\u0430\u043d\u0441\u043f\u043e\u0440\u0442"

    const-string v4, "\u8bf7\u95ee\u53bb\u4f0a\u5c14\u5e93\u8328\u514b\u706b\u8f66\u7ad9\u600e\u4e48\u8d70\uff1f"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v10

    .line 65
    const-string v5, "How much is one ticket to Listvyanka?"

    const-string v6, "\u0421\u043a\u043e\u043b\u044c\u043a\u043e \u0441\u0442\u043e\u0438\u0442 \u043e\u0434\u0438\u043d \u0431\u0438\u043b\u0435\u0442 \u0434\u043e \u041b\u0438\u0441\u0442\u0432\u044f\u043d\u043a\u0438?"

    const-string v1, "\u4ea4\u901a"

    const-string v2, "Transport"

    const-string v3, "\u0422\u0440\u0430\u043d\u0441\u043f\u043e\u0440\u0442"

    const-string v4, "\u53bb\u5229\u65af\u7279\u7ef4\u626c\u5361\u7684\u4e00\u5f20\u8f66\u7968\u591a\u5c11\u94b1\uff1f"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v11

    .line 66
    const-string v5, "Is there transport to Khuzhir today?"

    const-string v6, "\u0421\u0435\u0433\u043e\u0434\u043d\u044f \u0435\u0441\u0442\u044c \u0442\u0440\u0430\u043d\u0441\u043f\u043e\u0440\u0442 \u0434\u043e \u0425\u0443\u0436\u0438\u0440\u0430?"

    const-string v1, "\u4ea4\u901a"

    const-string v2, "Transport"

    const-string v3, "\u0422\u0440\u0430\u043d\u0441\u043f\u043e\u0440\u0442"

    const-string v4, "\u4eca\u5929\u6709\u53bb\u80e1\u65e5\u5c14\u7684\u8f66\u5417\uff1f"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v12

    .line 67
    const-string v5, "Please stop here."

    const-string v6, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0435\u0441\u044c \u0437\u0434\u0435\u0441\u044c, \u043f\u043e\u0436\u0430\u043b\u0443\u0439\u0441\u0442\u0430."

    const-string v1, "\u4ea4\u901a"

    const-string v2, "Transport"

    const-string v3, "\u0422\u0440\u0430\u043d\u0441\u043f\u043e\u0440\u0442"

    const-string v4, "\u8bf7\u5728\u8fd9\u91cc\u505c\u4e00\u4e0b\u3002"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v13

    .line 68
    const-string v5, "What time does it depart?"

    const-string v6, "\u0412\u043e \u0441\u043a\u043e\u043b\u044c\u043a\u043e \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0435?"

    const-string v1, "\u4ea4\u901a"

    const-string v2, "Transport"

    const-string v3, "\u0422\u0440\u0430\u043d\u0441\u043f\u043e\u0440\u0442"

    const-string v4, "\u51e0\u70b9\u53d1\u8f66\uff1f"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v14

    .line 69
    const-string v5, "Is the price per person?"

    const-string v6, "\u042d\u0442\u043e \u0446\u0435\u043d\u0430 \u0437\u0430 \u043e\u0434\u043d\u043e\u0433\u043e \u0447\u0435\u043b\u043e\u0432\u0435\u043a\u0430?"

    const-string v1, "\u4ea4\u901a"

    const-string v2, "Transport"

    const-string v3, "\u0422\u0440\u0430\u043d\u0441\u043f\u043e\u0440\u0442"

    const-string v4, "\u8fd9\u4e2a\u4ef7\u683c\u662f\u6bcf\u4eba\u7684\u5417\uff1f"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v15

    .line 70
    const-string v5, "Is the ferry or ice crossing open today?"

    const-string v6, "\u0421\u0435\u0433\u043e\u0434\u043d\u044f \u043e\u0442\u043a\u0440\u044b\u0442\u0430 \u043f\u0430\u0440\u043e\u043c\u043d\u0430\u044f \u0438\u043b\u0438 \u043b\u0435\u0434\u043e\u0432\u0430\u044f \u043f\u0435\u0440\u0435\u043f\u0440\u0430\u0432\u0430?"

    const-string v1, "\u4ea4\u901a"

    const-string v2, "Transport"

    const-string v3, "\u0422\u0440\u0430\u043d\u0441\u043f\u043e\u0440\u0442"

    const-string v4, "\u8f6e\u6e21\u6216\u51b0\u8def\u4eca\u5929\u5f00\u653e\u5417\uff1f"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v16

    .line 71
    const-string v5, "I have a reservation."

    const-string v6, "\u0423 \u043c\u0435\u043d\u044f \u0437\u0430\u0431\u0440\u043e\u043d\u0438\u0440\u043e\u0432\u0430\u043d \u043d\u043e\u043c\u0435\u0440."

    const-string v1, "\u4f4f\u5bbf"

    const-string v2, "Hotel"

    const-string v3, "\u0413\u043e\u0441\u0442\u0438\u043d\u0438\u0446\u0430"

    const-string v4, "\u6211\u5df2\u7ecf\u9884\u8ba2\u4e86\u623f\u95f4\u3002"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v17

    .line 72
    const-string v5, "Is there heating in the room?"

    const-string v6, "\u0412 \u043d\u043e\u043c\u0435\u0440\u0435 \u0435\u0441\u0442\u044c \u043e\u0442\u043e\u043f\u043b\u0435\u043d\u0438\u0435?"

    const-string v1, "\u4f4f\u5bbf"

    const-string v2, "Hotel"

    const-string v3, "\u0413\u043e\u0441\u0442\u0438\u043d\u0438\u0446\u0430"

    const-string v4, "\u623f\u95f4\u6709\u6696\u6c14\u5417\uff1f"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v18

    .line 73
    const-string v5, "Please tell me the Wi-Fi password."

    const-string v6, "\u041f\u043e\u0434\u0441\u043a\u0430\u0436\u0438\u0442\u0435, \u043f\u043e\u0436\u0430\u043b\u0443\u0439\u0441\u0442\u0430, \u043f\u0430\u0440\u043e\u043b\u044c \u043e\u0442 Wi-Fi."

    const-string v1, "\u4f4f\u5bbf"

    const-string v2, "Hotel"

    const-string v3, "\u0413\u043e\u0441\u0442\u0438\u043d\u0438\u0446\u0430"

    const-string v4, "\u8bf7\u544a\u8bc9\u6211 Wi-Fi \u5bc6\u7801\u3002"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v19

    .line 74
    const-string v5, "Could you call me a taxi?"

    const-string v6, "\u041d\u0435 \u043c\u043e\u0433\u043b\u0438 \u0431\u044b \u0432\u044b \u0432\u044b\u0437\u0432\u0430\u0442\u044c \u043c\u043d\u0435 \u0442\u0430\u043a\u0441\u0438?"

    const-string v1, "\u4f4f\u5bbf"

    const-string v2, "Hotel"

    const-string v3, "\u0413\u043e\u0441\u0442\u0438\u043d\u0438\u0446\u0430"

    const-string v4, "\u53ef\u4ee5\u5e2e\u6211\u53eb\u4e00\u8f86\u51fa\u79df\u8f66\u5417\uff1f"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v20

    .line 75
    const-string v5, "What time is check-out?"

    const-string v6, "\u0412\u043e \u0441\u043a\u043e\u043b\u044c\u043a\u043e \u0432\u044b\u0435\u0437\u0434 \u0438\u0437 \u0433\u043e\u0441\u0442\u0438\u043d\u0438\u0446\u044b?"

    const-string v1, "\u4f4f\u5bbf"

    const-string v2, "Hotel"

    const-string v3, "\u0413\u043e\u0441\u0442\u0438\u043d\u0438\u0446\u0430"

    const-string v4, "\u8bf7\u95ee\u51e0\u70b9\u9000\u623f\uff1f"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v21

    .line 76
    const-string v5, "The menu, please."

    const-string v6, "\u041c\u0435\u043d\u044e, \u043f\u043e\u0436\u0430\u043b\u0443\u0439\u0441\u0442\u0430."

    const-string v1, "\u9910\u996e"

    const-string v2, "Food"

    const-string v3, "\u0415\u0434\u0430"

    const-string v4, "\u8bf7\u7ed9\u6211\u83dc\u5355\u3002"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v22

    .line 77
    const-string v5, "What is the local specialty?"

    const-string v6, "\u041a\u0430\u043a\u043e\u0435 \u0437\u0434\u0435\u0441\u044c \u043c\u0435\u0441\u0442\u043d\u043e\u0435 \u0444\u0438\u0440\u043c\u0435\u043d\u043d\u043e\u0435 \u0431\u043b\u044e\u0434\u043e?"

    const-string v1, "\u9910\u996e"

    const-string v2, "Food"

    const-string v3, "\u0415\u0434\u0430"

    const-string v4, "\u8bf7\u95ee\u8fd9\u91cc\u6709\u4ec0\u4e48\u7279\u8272\u83dc\uff1f"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v23

    .line 78
    const-string v5, "A cup of hot water, please."

    const-string v6, "\u0414\u0430\u0439\u0442\u0435, \u043f\u043e\u0436\u0430\u043b\u0443\u0439\u0441\u0442\u0430, \u0441\u0442\u0430\u043a\u0430\u043d \u0433\u043e\u0440\u044f\u0447\u0435\u0439 \u0432\u043e\u0434\u044b."

    const-string v1, "\u9910\u996e"

    const-string v2, "Food"

    const-string v3, "\u0415\u0434\u0430"

    const-string v4, "\u8bf7\u7ed9\u6211\u4e00\u676f\u70ed\u6c34\u3002"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v24

    .line 79
    const-string v5, "The bill, please."

    const-string v6, "\u0421\u0447\u0451\u0442, \u043f\u043e\u0436\u0430\u043b\u0443\u0439\u0441\u0442\u0430."

    const-string v1, "\u9910\u996e"

    const-string v2, "Food"

    const-string v3, "\u0415\u0434\u0430"

    const-string v4, "\u8bf7\u7ed3\u8d26\u3002"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v25

    .line 80
    const-string v5, "Can I pay in cash?"

    const-string v6, "\u041c\u043e\u0436\u043d\u043e \u043e\u043f\u043b\u0430\u0442\u0438\u0442\u044c \u043d\u0430\u043b\u0438\u0447\u043d\u044b\u043c\u0438?"

    const-string v1, "\u9910\u996e"

    const-string v2, "Food"

    const-string v3, "\u0415\u0434\u0430"

    const-string v4, "\u53ef\u4ee5\u7528\u73b0\u91d1\u4ed8\u6b3e\u5417\uff1f"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v26

    .line 81
    const-string v5, "Can I pay by card?"

    const-string v6, "\u041c\u043e\u0436\u043d\u043e \u043e\u043f\u043b\u0430\u0442\u0438\u0442\u044c \u043a\u0430\u0440\u0442\u043e\u0439?"

    const-string v1, "\u9910\u996e"

    const-string v2, "Food"

    const-string v3, "\u0415\u0434\u0430"

    const-string v4, "\u53ef\u4ee5\u5237\u5361\u5417\uff1f"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v27

    .line 82
    const-string v5, "Hello."

    const-string v6, "\u0417\u0434\u0440\u0430\u0432\u0441\u0442\u0432\u0443\u0439\u0442\u0435."

    const-string v1, "\u65e5\u5e38"

    const-string v2, "Everyday"

    const-string v3, "\u041e\u0431\u0449\u0435\u043d\u0438\u0435"

    const-string v4, "\u4f60\u597d\u3002"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v28

    .line 83
    const-string v5, "Thank you very much."

    const-string v6, "\u0411\u043e\u043b\u044c\u0448\u043e\u0435 \u0441\u043f\u0430\u0441\u0438\u0431\u043e."

    const-string v1, "\u65e5\u5e38"

    const-string v2, "Everyday"

    const-string v3, "\u041e\u0431\u0449\u0435\u043d\u0438\u0435"

    const-string v4, "\u975e\u5e38\u611f\u8c22\u3002"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v29

    .line 84
    const-string v5, "Sorry, I don\'t speak Russian."

    const-string v6, "\u0418\u0437\u0432\u0438\u043d\u0438\u0442\u0435, \u044f \u043d\u0435 \u0433\u043e\u0432\u043e\u0440\u044e \u043f\u043e-\u0440\u0443\u0441\u0441\u043a\u0438."

    const-string v1, "\u65e5\u5e38"

    const-string v2, "Everyday"

    const-string v3, "\u041e\u0431\u0449\u0435\u043d\u0438\u0435"

    const-string v4, "\u5bf9\u4e0d\u8d77\uff0c\u6211\u4e0d\u4f1a\u8bf4\u4fc4\u8bed\u3002"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v30

    .line 85
    const-string v5, "Please speak more slowly."

    const-string v6, "\u0413\u043e\u0432\u043e\u0440\u0438\u0442\u0435, \u043f\u043e\u0436\u0430\u043b\u0443\u0439\u0441\u0442\u0430, \u043c\u0435\u0434\u043b\u0435\u043d\u043d\u0435\u0435."

    const-string v1, "\u65e5\u5e38"

    const-string v2, "Everyday"

    const-string v3, "\u041e\u0431\u0449\u0435\u043d\u0438\u0435"

    const-string v4, "\u8bf7\u8bf4\u6162\u4e00\u70b9\u3002"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v31

    .line 86
    const-string v5, "Could you write down the address?"

    const-string v6, "\u041c\u043e\u0436\u0435\u0442\u0435 \u043d\u0430\u043f\u0438\u0441\u0430\u0442\u044c \u0430\u0434\u0440\u0435\u0441?"

    const-string v1, "\u65e5\u5e38"

    const-string v2, "Everyday"

    const-string v3, "\u041e\u0431\u0449\u0435\u043d\u0438\u0435"

    const-string v4, "\u53ef\u4ee5\u628a\u5730\u5740\u5199\u4e0b\u6765\u5417\uff1f"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v32

    .line 87
    const-string v5, "Where is the restroom?"

    const-string v6, "\u0413\u0434\u0435 \u0442\u0443\u0430\u043b\u0435\u0442?"

    const-string v1, "\u65e5\u5e38"

    const-string v2, "Everyday"

    const-string v3, "\u041e\u0431\u0449\u0435\u043d\u0438\u0435"

    const-string v4, "\u5395\u6240\u5728\u54ea\u91cc\uff1f"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v33

    .line 88
    const-string v5, "How much is it?"

    const-string v6, "\u0421\u043a\u043e\u043b\u044c\u043a\u043e \u044d\u0442\u043e \u0441\u0442\u043e\u0438\u0442?"

    const-string v1, "\u65e5\u5e38"

    const-string v2, "Everyday"

    const-string v3, "\u041e\u0431\u0449\u0435\u043d\u0438\u0435"

    const-string v4, "\u591a\u5c11\u94b1\uff1f"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v34

    .line 89
    const-string v5, "Please help me!"

    const-string v6, "\u041f\u043e\u043c\u043e\u0433\u0438\u0442\u0435 \u043c\u043d\u0435, \u043f\u043e\u0436\u0430\u043b\u0443\u0439\u0441\u0442\u0430!"

    const-string v1, "\u5e94\u6025"

    const-string v2, "Emergency"

    const-string v3, "\u041f\u043e\u043c\u043e\u0449\u044c"

    const-string v4, "\u8bf7\u5e2e\u5e2e\u6211\uff01"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v35

    .line 90
    const-string v5, "Please call an ambulance."

    const-string v6, "\u0412\u044b\u0437\u043e\u0432\u0438\u0442\u0435 \u0441\u043a\u043e\u0440\u0443\u044e \u043f\u043e\u043c\u043e\u0449\u044c, \u043f\u043e\u0436\u0430\u043b\u0443\u0439\u0441\u0442\u0430."

    const-string v1, "\u5e94\u6025"

    const-string v2, "Emergency"

    const-string v3, "\u041f\u043e\u043c\u043e\u0449\u044c"

    const-string v4, "\u8bf7\u53eb\u6551\u62a4\u8f66\u3002"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v36

    .line 91
    const-string v5, "Please call the police."

    const-string v6, "\u0412\u044b\u0437\u043e\u0432\u0438\u0442\u0435 \u043f\u043e\u043b\u0438\u0446\u0438\u044e, \u043f\u043e\u0436\u0430\u043b\u0443\u0439\u0441\u0442\u0430."

    const-string v1, "\u5e94\u6025"

    const-string v2, "Emergency"

    const-string v3, "\u041f\u043e\u043c\u043e\u0449\u044c"

    const-string v4, "\u8bf7\u53eb\u8b66\u5bdf\u3002"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v37

    .line 92
    const-string v5, "Where is the nearest hospital?"

    const-string v6, "\u0413\u0434\u0435 \u0431\u043b\u0438\u0436\u0430\u0439\u0448\u0430\u044f \u0431\u043e\u043b\u044c\u043d\u0438\u0446\u0430?"

    const-string v1, "\u5e94\u6025"

    const-string v2, "Emergency"

    const-string v3, "\u041f\u043e\u043c\u043e\u0449\u044c"

    const-string v4, "\u6700\u8fd1\u7684\u533b\u9662\u5728\u54ea\u91cc\uff1f"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v38

    .line 93
    const-string v5, "I am lost."

    const-string v6, "\u042f \u0437\u0430\u0431\u043b\u0443\u0434\u0438\u043b\u0441\u044f."

    const-string v1, "\u5e94\u6025"

    const-string v2, "Emergency"

    const-string v3, "\u041f\u043e\u043c\u043e\u0449\u044c"

    const-string v4, "\u6211\u8ff7\u8def\u4e86\u3002"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v39

    .line 94
    const-string v5, "I lost my passport."

    const-string v6, "\u042f \u043f\u043e\u0442\u0435\u0440\u044f\u043b \u043f\u0430\u0441\u043f\u043e\u0440\u0442."

    const-string v1, "\u5e94\u6025"

    const-string v2, "Emergency"

    const-string v3, "\u041f\u043e\u043c\u043e\u0449\u044c"

    const-string v4, "\u6211\u4e22\u5931\u4e86\u62a4\u7167\u3002"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v40

    .line 95
    const-string v5, "I\'m very cold and need somewhere warm."

    const-string v6, "\u041c\u043d\u0435 \u043e\u0447\u0435\u043d\u044c \u0445\u043e\u043b\u043e\u0434\u043d\u043e, \u043c\u043d\u0435 \u043d\u0443\u0436\u043d\u043e \u0432 \u0442\u0451\u043f\u043b\u043e\u0435 \u043f\u043e\u043c\u0435\u0449\u0435\u043d\u0438\u0435."

    const-string v1, "\u5e94\u6025"

    const-string v2, "Emergency"

    const-string v3, "\u041f\u043e\u043c\u043e\u0449\u044c"

    const-string v4, "\u6211\u592a\u51b7\u4e86\uff0c\u9700\u8981\u5230\u6e29\u6696\u7684\u5730\u65b9\u3002"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v41

    .line 96
    const-string v5, "I\'m a Chinese tourist and don\'t speak Russian."

    const-string v6, "\u042f \u0442\u0443\u0440\u0438\u0441\u0442 \u0438\u0437 \u041a\u0438\u0442\u0430\u044f, \u043d\u0435 \u0433\u043e\u0432\u043e\u0440\u044e \u043f\u043e-\u0440\u0443\u0441\u0441\u043a\u0438."

    const-string v1, "\u5e94\u6025"

    const-string v2, "Emergency"

    const-string v3, "\u041f\u043e\u043c\u043e\u0449\u044c"

    const-string v4, "\u6211\u662f\u4e2d\u56fd\u6e38\u5ba2\uff0c\u4e0d\u4f1a\u8bf4\u4fc4\u8bed\u3002"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v42

    filled-new-array/range {v9 .. v42}, [[Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/baikal/offline/ToolsActivity;->PHRASES:[[Ljava/lang/String;

    .line 15
    return-void
.end method

.method static synthetic lambda$6(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 30
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method


# virtual methods
.method amount()Ljava/math/BigDecimal;
    .locals 5

    .line 34
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/math/BigDecimal;

    iget-object v2, p0, Lcom/baikal/offline/ToolsActivity;->amount:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    const-string v3, ","

    const-string v4, "."

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/math/BigDecimal;->signum()I

    move-result v2

    if-ltz v2, :cond_1

    new-instance v2, Ljava/math/BigDecimal;

    const-string v3, "1000000000"

    invoke-direct {v2, v3}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/math/BigDecimal;->compareTo(Ljava/math/BigDecimal;)I

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-lez v2, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :cond_1
    :goto_0
    return-object v0

    :catch_0
    move-exception v1

    return-object v0
.end method

.method calc()V
    .locals 5

    .line 54
    iget-object v0, p0, Lcom/baikal/offline/ToolsActivity;->amount:Landroid/widget/EditText;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/baikal/offline/ToolsActivity;->converted:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto :goto_3

    :cond_0
    iget-object v0, p0, Lcom/baikal/offline/ToolsActivity;->sourceRate:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/baikal/offline/ToolsActivity;->roubles:Z

    if-eqz v2, :cond_1

    const-string v2, "RUB  \u20bd  \u2192  CNY  \u00a5"

    goto :goto_0

    :cond_1
    const-string v2, "CNY  \u00a5  \u2192  RUB  \u20bd"

    :goto_0
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "   \u00b7   100 \u20bd = \u00a5"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/baikal/offline/ToolsActivity;->price()Ljava/math/BigDecimal;

    move-result-object v2

    invoke-virtual {v2}, Ljava/math/BigDecimal;->toPlainString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Lcom/baikal/offline/ToolsActivity;->amount()Ljava/math/BigDecimal;

    move-result-object v0

    iget-object v1, p0, Lcom/baikal/offline/ToolsActivity;->converted:Landroid/widget/TextView;

    if-nez v0, :cond_2

    const-string v0, "\u2014"

    goto :goto_2

    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/baikal/offline/ToolsActivity;->roubles:Z

    if-eqz v3, :cond_3

    const-string v3, "\u00a5 "

    goto :goto_1

    :cond_3
    const-string v3, "\u20bd "

    :goto_1
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/baikal/offline/ToolsActivity;->price()Ljava/math/BigDecimal;

    move-result-object v3

    iget-boolean v4, p0, Lcom/baikal/offline/ToolsActivity;->roubles:Z

    invoke-virtual {p0, v0, v3, v4}, Lcom/baikal/offline/ToolsActivity;->money(Ljava/math/BigDecimal;Ljava/math/BigDecimal;Z)Ljava/math/BigDecimal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigDecimal;->toPlainString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_2
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_4
    :goto_3
    return-void
.end method

.method callRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 102
    invoke-virtual {p0}, Lcom/baikal/offline/ToolsActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v7

    invoke-virtual {p0}, Lcom/baikal/offline/ToolsActivity;->col()Landroid/widget/LinearLayout;

    move-result-object v2

    const/high16 v0, 0x41500000    # 13.0f

    const v1, -0xa68b85

    invoke-virtual {p0, p2, v0, v1}, Lcom/baikal/offline/ToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p2, 0x41b00000    # 22.0f

    const v0, -0xe7c4b9

    invoke-virtual {p0, p3, p2, v0}, Lcom/baikal/offline/ToolsActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x5

    const/4 v3, 0x0

    const/16 v4, 0x37

    move-object v0, p0

    move-object v1, v7

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/ToolsActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    const-string p2, "Dial"

    const-string v0, "\u041d\u0430\u0431\u0440\u0430\u0442\u044c"

    const-string v1, "\u62e8\u53f7"

    invoke-virtual {p0, v1, p2, v0}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0, p3}, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda13;-><init>(Lcom/baikal/offline/ToolsActivity;Ljava/lang/String;)V

    const p3, -0x1e1115

    const v1, -0xff8b88

    invoke-virtual {p0, p2, p3, v1, v0}, Lcom/baikal/offline/ToolsActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, -0x2

    const/16 v4, 0x29

    move-object v0, p0

    move-object v1, v7

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/ToolsActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    invoke-virtual {p1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method checklist()V
    .locals 15

    .line 109
    const-string v0, "Winter checklist"

    const-string v1, "\u0417\u0438\u043c\u043d\u0438\u0439 \u0441\u043f\u0438\u0441\u043e\u043a"

    const-string v2, "\u51ac\u5b63\u884c\u524d\u6e05\u5355"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {p0, v1, v0}, Lcom/baikal/offline/ToolsActivity;->subpage(ILjava/lang/String;)V

    .line 110
    const-string v0, "Passport, entry documents and copies"

    const-string v1, "\u041f\u0430\u0441\u043f\u043e\u0440\u0442, \u0434\u043e\u043a\u0443\u043c\u0435\u043d\u0442\u044b \u0438 \u043a\u043e\u043f\u0438\u0438"

    const-string v2, "\u62a4\u7167\u3001\u5165\u5883\u6240\u9700\u8bc1\u4ef6\u548c\u526f\u672c"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "Flight, hotel and transfer copies"

    const-string v1, "\u0411\u0438\u043b\u0435\u0442\u044b, \u0431\u0440\u043e\u043d\u044c \u043e\u0442\u0435\u043b\u044f \u0438 \u0442\u0440\u0430\u043d\u0441\u043f\u043e\u0440\u0442\u0430"

    const-string v2, "\u673a\u7968\u3001\u9152\u5e97\u3001\u4ea4\u901a\u9884\u8ba2\u622a\u56fe"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "Travel insurance and emergency contacts"

    const-string v1, "\u0421\u0442\u0440\u0430\u0445\u043e\u0432\u043a\u0430 \u0438 \u043a\u043e\u043d\u0442\u0430\u043a\u0442\u044b \u043f\u043e\u043c\u043e\u0449\u0438"

    const-string v2, "\u65c5\u884c\u4fdd\u9669\u4e0e\u6551\u63f4\u8054\u7cfb\u65b9\u5f0f"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "Thermal layers, midlayer, windproof parka"

    const-string v1, "\u0422\u0435\u0440\u043c\u043e\u0431\u0435\u043b\u044c\u0451, \u0442\u0451\u043f\u043b\u044b\u0439 \u0441\u043b\u043e\u0439, \u043f\u0443\u0445\u043e\u0432\u0438\u043a"

    const-string v2, "\u4fdd\u6696\u5185\u8863\u3001\u4e2d\u5c42\u548c\u9632\u98ce\u7fbd\u7ed2\u670d"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "Warm boots, traction grips, thick socks"

    const-string v1, "\u0422\u0451\u043f\u043b\u044b\u0435 \u0431\u043e\u0442\u0438\u043d\u043a\u0438, \u043b\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u044b, \u043d\u043e\u0441\u043a\u0438"

    const-string v2, "\u4fdd\u6696\u9774\u3001\u9632\u6ed1\u51b0\u722a\u3001\u539a\u889c"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "Hat, face cover, windproof gloves"

    const-string v1, "\u0428\u0430\u043f\u043a\u0430, \u043c\u0430\u0441\u043a\u0430, \u0432\u0430\u0440\u0435\u0436\u043a\u0438"

    const-string v2, "\u5e3d\u5b50\u3001\u9762\u7f69\u3001\u9632\u98ce\u624b\u5957"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v8

    const-string v0, "Power bank, cables, plug adapter"

    const-string v1, "\u041f\u0430\u0443\u044d\u0440\u0431\u0430\u043d\u043a, \u043a\u0430\u0431\u0435\u043b\u044c, \u043f\u0435\u0440\u0435\u0445\u043e\u0434\u043d\u0438\u043a"

    const-string v2, "\u5145\u7535\u5b9d\u3001\u5145\u7535\u7ebf\u3001\u7535\u6e90\u8f6c\u6362\u5668"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v9

    const-string v0, "Personal medication and moisturizer"

    const-string v1, "\u041b\u0438\u0447\u043d\u044b\u0435 \u043b\u0435\u043a\u0430\u0440\u0441\u0442\u0432\u0430 \u0438 \u043a\u0440\u0435\u043c"

    const-string v2, "\u5e38\u7528\u4e2a\u4eba\u836f\u7269\u548c\u6da6\u80a4\u7528\u54c1"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v10

    const-string v0, "Legal RUB cash and backup payment"

    const-string v1, "\u0420\u0443\u0431\u043b\u0438 \u0438 \u0440\u0435\u0437\u0435\u0440\u0432 \u043e\u043f\u043b\u0430\u0442\u044b"

    const-string v2, "\u5c11\u91cf\u5408\u6cd5\u6362\u6c47\u7684\u5362\u5e03\u53ca\u5907\u7528\u652f\u4ed8\u65b9\u5f0f"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v11

    const-string v0, "Test map and translation in airplane mode"

    const-string v1, "\u041f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c \u043a\u0430\u0440\u0442\u0443 \u0438 \u043f\u0435\u0440\u0435\u0432\u043e\u0434 \u0432 \u0430\u0432\u0438\u0430\u0440\u0435\u0436\u0438\u043c\u0435"

    const-string v2, "\u98de\u884c\u6a21\u5f0f\u6d4b\u8bd5\u5730\u56fe\u3001\u8bed\u97f3\u53ca\u6587\u5b57\u7ffb\u8bd1"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v12

    const-string v0, "Install offline system voices (optional)"

    const-string v1, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u044b\u0435 \u0433\u043e\u043b\u043e\u0441\u0430 (\u043e\u043f\u0446.)"

    const-string v2, "\u4e0b\u8f7d\u7cfb\u7edf\u79bb\u7ebf\u4e2d\u4fc4\u6717\u8bfb\u8bed\u97f3\uff08\u53ef\u9009\uff09"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v13

    const-string v0, "Share itinerary; confirm winter transfer"

    const-string v1, "\u0421\u043e\u043e\u0431\u0449\u0438\u0442\u044c \u043c\u0430\u0440\u0448\u0440\u0443\u0442 \u0431\u043b\u0438\u0437\u043a\u0438\u043c, \u043f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c \u043f\u0435\u0440\u0435\u043f\u0440\u0430\u0432\u0443"

    const-string v2, "\u5171\u4eab\u884c\u7a0b\u7ed9\u5bb6\u4eba\uff0c\u786e\u8ba4\u51ac\u5b63\u6e21\u8fd0"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v14

    filled-new-array/range {v3 .. v14}, [[Ljava/lang/String;

    move-result-object v0

    .line 111
    iget-object v1, p0, Lcom/baikal/offline/ToolsActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v1}, Lcom/baikal/offline/ToolsActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    const/high16 v2, 0x41900000    # 18.0f

    const v3, -0xff8b88

    const-string v4, ""

    invoke-virtual {p0, v4, v2, v3}, Lcom/baikal/offline/ToolsActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, v0, v2}, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda2;-><init>(Lcom/baikal/offline/ToolsActivity;[[Ljava/lang/String;Landroid/widget/TextView;)V

    .line 112
    const/4 v2, 0x0

    move v4, v2

    :goto_0
    const/16 v5, 0xc

    if-lt v4, v5, :cond_0

    invoke-interface {v3}, Ljava/lang/Runnable;->run()V

    .line 113
    return-void

    .line 112
    :cond_0
    new-instance v5, Landroid/widget/CheckBox;

    invoke-direct {v5, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    aget-object v6, v0, v4

    iget v7, p0, Lcom/baikal/offline/ToolsActivity;->lang:I

    aget-object v6, v6, v7

    invoke-virtual {v5, v6}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    const/high16 v6, 0x41700000    # 15.0f

    invoke-virtual {v5, v6}, Landroid/widget/CheckBox;->setTextSize(F)V

    const v6, -0xe7c4b9

    invoke-virtual {v5, v6}, Landroid/widget/CheckBox;->setTextColor(I)V

    const/high16 v6, 0x40a00000    # 5.0f

    invoke-virtual {p0, v6}, Lcom/baikal/offline/ToolsActivity;->dp(F)I

    move-result v7

    invoke-virtual {p0, v6}, Lcom/baikal/offline/ToolsActivity;->dp(F)I

    move-result v6

    invoke-virtual {v5, v2, v7, v2, v6}, Landroid/widget/CheckBox;->setPadding(IIII)V

    iget-object v6, p0, Lcom/baikal/offline/ToolsActivity;->pref:Landroid/content/SharedPreferences;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "check_"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/CheckBox;->setChecked(Z)V

    new-instance v6, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda3;

    invoke-direct {v6, p0, v4, v3}, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda3;-><init>(Lcom/baikal/offline/ToolsActivity;ILjava/lang/Runnable;)V

    invoke-virtual {v5, v6}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0
.end method

.method currency()V
    .locals 23

    .line 36
    move-object/from16 v7, p0

    const-string v0, "Offline currency"

    const-string v1, "\u041a\u0443\u0440\u0441 \u043e\u0444\u043b\u0430\u0439\u043d"

    const-string v2, "\u79bb\u7ebf\u6c47\u7387"

    invoke-virtual {v7, v2, v0, v1}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v7, v1, v0}, Lcom/baikal/offline/ToolsActivity;->subpage(ILjava/lang/String;)V

    .line 37
    iget-object v0, v7, Lcom/baikal/offline/ToolsActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v0}, Lcom/baikal/offline/ToolsActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v2, 0x10

    const v8, -0xe7c4b9

    invoke-virtual {v7, v8, v2}, Lcom/baikal/offline/ToolsActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const-string v2, "Bank of China \u00b7 reference"

    const-string v3, "Bank of China \u00b7 \u0440\u0430\u0441\u0447\u0451\u0442\u043d\u044b\u0439 \u043a\u0443\u0440\u0441"

    const-string v4, "\u4e2d\u56fd\u94f6\u884c \u00b7 \u4e2d\u884c\u6298\u7b97\u4ef7"

    invoke-virtual {v7, v4, v2, v3}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41500000    # 13.0f

    const v4, -0x462523

    invoke-virtual {v7, v2, v3, v4}, Lcom/baikal/offline/ToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 38
    const-string v2, "100 \u20bd = \u00a58.15"

    const/high16 v5, 0x41f00000    # 30.0f

    const/4 v9, -0x1

    invoke-virtual {v7, v2, v5, v9}, Lcom/baikal/offline/ToolsActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "2026-12-25 23:26:01  (UTC+8)"

    invoke-virtual {v7, v2, v3, v4}, Lcom/baikal/offline/ToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    const/4 v10, 0x4

    invoke-virtual {v7, v0, v2, v10}, Lcom/baikal/offline/ToolsActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 39
    iget-object v0, v7, Lcom/baikal/offline/ToolsActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v0}, Lcom/baikal/offline/ToolsActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v11

    .line 40
    new-instance v12, Landroid/widget/Spinner;

    invoke-direct {v12, v7}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    const-string v0, "Reference 8.15"

    const-string v2, "\u0420\u0430\u0441\u0447\u0451\u0442\u043d\u044b\u0439 8.15"

    const-string v4, "\u6298\u7b97\u4ef7  8.15"

    invoke-virtual {v7, v4, v0, v2}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "BOC buys RUB 7.84"

    const-string v4, "BOC \u043f\u043e\u043a\u0443\u043f\u0430\u0435\u0442 RUB 7.84"

    const-string v5, "\u4e2d\u884c\u4e70\u5165\u5362\u5e03  7.84"

    invoke-virtual {v7, v5, v2, v4}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "BOC sells RUB 8.24"

    const-string v5, "BOC \u043f\u0440\u043e\u0434\u0430\u0451\u0442 RUB 8.24"

    const-string v6, "\u4e2d\u884c\u5356\u51fa\u5362\u5e03  8.24"

    invoke-virtual {v7, v6, v4, v5}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v0, v2, v4}, [Ljava/lang/String;

    move-result-object v0

    new-instance v2, Landroid/widget/ArrayAdapter;

    const v4, 0x1090009

    invoke-direct {v2, v7, v4, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {v12, v2}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    iget v0, v7, Lcom/baikal/offline/ToolsActivity;->rateType:I

    invoke-virtual {v12, v0}, Landroid/widget/Spinner;->setSelection(I)V

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 41
    const-string v13, ""

    const v14, -0xa68b85

    invoke-virtual {v7, v13, v3, v14}, Lcom/baikal/offline/ToolsActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v7, Lcom/baikal/offline/ToolsActivity;->sourceRate:Landroid/widget/TextView;

    iget-object v0, v7, Lcom/baikal/offline/ToolsActivity;->sourceRate:Landroid/widget/TextView;

    const/4 v15, 0x6

    invoke-virtual {v7, v11, v0, v15}, Lcom/baikal/offline/ToolsActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 42
    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/ToolsActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v6

    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, v7}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v0, v7, Lcom/baikal/offline/ToolsActivity;->amount:Landroid/widget/EditText;

    iget-object v0, v7, Lcom/baikal/offline/ToolsActivity;->amount:Landroid/widget/EditText;

    const-string v5, "1000"

    invoke-virtual {v0, v5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, v7, Lcom/baikal/offline/ToolsActivity;->amount:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->setSingleLine()V

    iget-object v0, v7, Lcom/baikal/offline/ToolsActivity;->amount:Landroid/widget/EditText;

    const/high16 v2, 0x41e00000    # 28.0f

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setTextSize(F)V

    iget-object v0, v7, Lcom/baikal/offline/ToolsActivity;->amount:Landroid/widget/EditText;

    const/16 v2, 0x2002

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setInputType(I)V

    iget-object v0, v7, Lcom/baikal/offline/ToolsActivity;->amount:Landroid/widget/EditText;

    new-array v1, v1, [Landroid/text/InputFilter;

    new-instance v2, Landroid/text/InputFilter$LengthFilter;

    const/16 v3, 0xd

    invoke-direct {v2, v3}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/16 v16, 0x0

    aput-object v2, v1, v16

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    iget-object v2, v7, Lcom/baikal/offline/ToolsActivity;->amount:Landroid/widget/EditText;

    const/high16 v17, 0x3f800000    # 1.0f

    const/16 v18, 0x7

    const/4 v3, 0x0

    const/16 v4, 0x40

    move-object/from16 v0, p0

    move-object v1, v6

    move-object v9, v5

    move/from16 v5, v17

    move-object/from16 v17, v6

    move/from16 v6, v18

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/ToolsActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    new-instance v0, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda17;

    invoke-direct {v0, v7}, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda17;-><init>(Lcom/baikal/offline/ToolsActivity;)V

    const-string v1, "\u21c4"

    const v6, -0x1e1115

    const v5, -0xff8b88

    invoke-virtual {v7, v1, v6, v5, v0}, Lcom/baikal/offline/ToolsActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v3, 0x37

    const/16 v4, 0x30

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move v15, v5

    move/from16 v5, v18

    move/from16 v6, v20

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/ToolsActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    move-object/from16 v0, v17

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 43
    const/high16 v0, 0x41e80000    # 29.0f

    invoke-virtual {v7, v13, v0, v15}, Lcom/baikal/offline/ToolsActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v7, Lcom/baikal/offline/ToolsActivity;->converted:Landroid/widget/TextView;

    iget-object v0, v7, Lcom/baikal/offline/ToolsActivity;->converted:Landroid/widget/TextView;

    const/16 v6, 0x8

    invoke-virtual {v7, v11, v0, v6}, Lcom/baikal/offline/ToolsActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 44
    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/ToolsActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v5

    const-string v0, "500"

    const-string v1, "5000"

    const-string v2, "100"

    filled-new-array {v2, v0, v9, v1}, [Ljava/lang/String;

    move-result-object v9

    move/from16 v4, v16

    :goto_0
    if-lt v4, v10, :cond_0

    const/16 v0, 0xa

    invoke-virtual {v7, v11, v5, v0}, Lcom/baikal/offline/ToolsActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 45
    const-string v0, "Fixed historical quotation for estimates only; actual rates and fees may differ."

    const-string v1, "\u0418\u0441\u0442\u043e\u0440\u0438\u0447\u0435\u0441\u043a\u0438\u0439 \u043a\u0443\u0440\u0441 \u0434\u043b\u044f \u043e\u0446\u0435\u043d\u043a\u0438; \u0444\u0430\u043a\u0442\u0438\u0447\u0435\u0441\u043a\u0438\u0439 \u043a\u0443\u0440\u0441 \u0438 \u043a\u043e\u043c\u0438\u0441\u0441\u0438\u0438 \u043c\u043e\u0433\u0443\u0442 \u043e\u0442\u043b\u0438\u0447\u0430\u0442\u044c\u0441\u044f."

    const-string v2, "\u56fa\u5b9a\u5386\u53f2\u724c\u4ef7\uff0c\u4ec5\u7528\u4e8e\u4f30\u7b97\u3002\u5b9e\u9645\u652f\u4ed8\u3001\u6362\u949e\u624b\u7eed\u8d39\u53ca\u6c47\u7387\u53ef\u80fd\u4e0d\u540c\u3002"

    invoke-virtual {v7, v2, v0, v1}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v7, v0, v1, v14}, Lcom/baikal/offline/ToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v7, v11, v0, v6}, Lcom/baikal/offline/ToolsActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 46
    const-string v0, "Source: Bank of China (online)"

    const-string v2, "\u0418\u0441\u0442\u043e\u0447\u043d\u0438\u043a: Bank of China (\u043e\u043d\u043b\u0430\u0439\u043d)"

    const-string v3, "\u6765\u6e90\uff1a\u4e2d\u56fd\u94f6\u884c\u5916\u6c47\u724c\u4ef7\uff08\u9700\u8054\u7f51\u6253\u5f00\uff09"

    invoke-virtual {v7, v3, v0, v2}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0, v1, v15}, Lcom/baikal/offline/ToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    new-instance v2, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda19;

    invoke-direct {v2, v7}, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda19;-><init>(Lcom/baikal/offline/ToolsActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v7, v11, v0, v10}, Lcom/baikal/offline/ToolsActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 47
    iget-object v0, v7, Lcom/baikal/offline/ToolsActivity;->amount:Landroid/widget/EditText;

    new-instance v2, Lcom/baikal/offline/ToolsActivity$1;

    invoke-direct {v2, v7}, Lcom/baikal/offline/ToolsActivity$1;-><init>(Lcom/baikal/offline/ToolsActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 48
    new-instance v0, Lcom/baikal/offline/ToolsActivity$2;

    invoke-direct {v0, v7}, Lcom/baikal/offline/ToolsActivity$2;-><init>(Lcom/baikal/offline/ToolsActivity;)V

    invoke-virtual {v12, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 49
    iget-object v0, v7, Lcom/baikal/offline/ToolsActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v0}, Lcom/baikal/offline/ToolsActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v2, "Trip expenses"

    const-string v3, "\u0420\u0430\u0441\u0445\u043e\u0434\u044b \u043f\u043e\u0435\u0437\u0434\u043a\u0438"

    const-string v4, "\u65c5\u884c\u8bb0\u8d26"

    invoke-virtual {v7, v4, v2, v3}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-virtual {v7, v2, v3, v8}, Lcom/baikal/offline/ToolsActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "Save the current amount. Totals use the reference rate."

    const-string v3, "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u0435 \u0441\u0443\u043c\u043c\u0443. \u0418\u0442\u043e\u0433\u0438 \u043f\u043e \u0440\u0430\u0441\u0447\u0451\u0442\u043d\u043e\u043c\u0443 \u043a\u0443\u0440\u0441\u0443."

    const-string v4, "\u628a\u5f53\u524d\u91d1\u989d\u8bb0\u5f55\u4e0b\u6765\uff0c\u7edf\u4e00\u6309\u6298\u7b97\u4ef7\u6c47\u603b\u3002"

    invoke-virtual {v7, v4, v2, v3}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2, v1, v14}, Lcom/baikal/offline/ToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {v7, v0, v1, v2}, Lcom/baikal/offline/ToolsActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 50
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, v7}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v1, v7, Lcom/baikal/offline/ToolsActivity;->note:Landroid/widget/EditText;

    iget-object v1, v7, Lcom/baikal/offline/ToolsActivity;->note:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->setSingleLine()V

    iget-object v1, v7, Lcom/baikal/offline/ToolsActivity;->note:Landroid/widget/EditText;

    const-string v2, "Note (food, taxi\u2026)"

    const-string v3, "\u0417\u0430\u043c\u0435\u0442\u043a\u0430 (\u0435\u0434\u0430, \u0442\u0430\u043a\u0441\u0438\u2026)"

    const-string v4, "\u5907\u6ce8\uff08\u9910\u996e\u3001\u6253\u8f66\u7b49\uff09"

    invoke-virtual {v7, v4, v2, v3}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    iget-object v1, v7, Lcom/baikal/offline/ToolsActivity;->note:Landroid/widget/EditText;

    const/4 v3, 0x6

    invoke-virtual {v7, v0, v1, v3}, Lcom/baikal/offline/ToolsActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 51
    const-string v1, "Add expense"

    const-string v2, "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u0440\u0430\u0441\u0445\u043e\u0434"

    const-string v3, "\u8bb0\u4e00\u7b14\u6d88\u8d39"

    invoke-virtual {v7, v3, v1, v2}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda20;

    invoke-direct {v2, v7}, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda20;-><init>(Lcom/baikal/offline/ToolsActivity;)V

    const/4 v3, -0x1

    invoke-virtual {v7, v1, v15, v3, v2}, Lcom/baikal/offline/ToolsActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x9

    invoke-virtual {v7, v0, v1, v2}, Lcom/baikal/offline/ToolsActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 52
    const/high16 v1, 0x41900000    # 18.0f

    invoke-virtual {v7, v13, v1, v8}, Lcom/baikal/offline/ToolsActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v7, Lcom/baikal/offline/ToolsActivity;->total:Landroid/widget/TextView;

    iget-object v1, v7, Lcom/baikal/offline/ToolsActivity;->total:Landroid/widget/TextView;

    const/16 v2, 0xb

    invoke-virtual {v7, v0, v1, v2}, Lcom/baikal/offline/ToolsActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/ToolsActivity;->col()Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, v7, Lcom/baikal/offline/ToolsActivity;->entries:Landroid/widget/LinearLayout;

    iget-object v1, v7, Lcom/baikal/offline/ToolsActivity;->entries:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/ToolsActivity;->calc()V

    invoke-virtual/range {p0 .. p0}, Lcom/baikal/offline/ToolsActivity;->ledger()V

    .line 53
    return-void

    .line 44
    :cond_0
    const/4 v3, 0x6

    const/16 v16, -0x1

    aget-object v0, v9, v4

    new-instance v1, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda18;

    invoke-direct {v1, v7, v0}, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda18;-><init>(Lcom/baikal/offline/ToolsActivity;Ljava/lang/String;)V

    const v2, -0x1e1115

    invoke-virtual {v7, v0, v2, v15, v1}, Lcom/baikal/offline/ToolsActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v17

    const/high16 v18, 0x3f800000    # 1.0f

    const/16 v19, 0x4

    const/16 v20, 0x0

    const/16 v21, 0x26

    move-object/from16 v0, p0

    move-object v1, v5

    move/from16 v22, v2

    move-object/from16 v2, v17

    move/from16 v17, v3

    move/from16 v3, v20

    move/from16 v20, v4

    move/from16 v4, v21

    move-object/from16 v21, v5

    move/from16 v5, v18

    move/from16 v18, v6

    move/from16 v6, v19

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/ToolsActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    add-int/lit8 v4, v20, 0x1

    move/from16 v6, v18

    move-object/from16 v5, v21

    goto/16 :goto_0
.end method

.method emergency()V
    .locals 11

    .line 103
    const-string v0, "Emergency"

    const-string v1, "\u041f\u043e\u043c\u043e\u0449\u044c"

    const-string v2, "\u7d27\u6025\u6c42\u52a9"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {p0, v1, v0}, Lcom/baikal/offline/ToolsActivity;->subpage(ILjava/lang/String;)V

    iget-object v0, p0, Lcom/baikal/offline/ToolsActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lcom/baikal/offline/ToolsActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v2, -0x1324

    const/16 v3, 0xf

    invoke-virtual {p0, v2, v3}, Lcom/baikal/offline/ToolsActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const-string v2, "Russian emergency number"

    const-string v3, "\u0415\u0434\u0438\u043d\u044b\u0439 \u043d\u043e\u043c\u0435\u0440 \u0420\u043e\u0441\u0441\u0438\u0438"

    const-string v4, "\u4fc4\u7f57\u65af\u7edf\u4e00\u6551\u63f4\u7535\u8bdd"

    invoke-virtual {p0, v4, v2, v3}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41880000    # 17.0f

    const v4, -0xe7c4b9

    invoke-virtual {p0, v2, v3, v4}, Lcom/baikal/offline/ToolsActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "112"

    const/high16 v5, 0x42200000    # 40.0f

    const v6, -0x4db4ca

    invoke-virtual {p0, v2, v5, v6}, Lcom/baikal/offline/ToolsActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    const/4 v5, 0x4

    invoke-virtual {p0, v0, v2, v5}, Lcom/baikal/offline/ToolsActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    const-string v2, "Open dialer"

    const-string v5, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c \u043d\u0430\u0431\u043e\u0440"

    const-string v7, "\u6253\u5f00\u62e8\u53f7\u5668"

    invoke-virtual {p0, v7, v2, v5}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda14;

    invoke-direct {v5, p0}, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda14;-><init>(Lcom/baikal/offline/ToolsActivity;)V

    const/4 v7, -0x1

    invoke-virtual {p0, v2, v6, v7, v5}, Lcom/baikal/offline/ToolsActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const/4 v5, 0x6

    invoke-virtual {p0, v0, v2, v5}, Lcom/baikal/offline/ToolsActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 104
    iget-object v0, p0, Lcom/baikal/offline/ToolsActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lcom/baikal/offline/ToolsActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v2, "Police \u00b7 \u041f\u043e\u043b\u0438\u0446\u0438\u044f"

    const-string v5, "\u041f\u043e\u043b\u0438\u0446\u0438\u044f"

    const-string v6, "\u62a5\u8b66 \u00b7 \u041f\u043e\u043b\u0438\u0446\u0438\u044f"

    invoke-virtual {p0, v6, v2, v5}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "102"

    invoke-virtual {p0, v0, v2, v5}, Lcom/baikal/offline/ToolsActivity;->callRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "Ambulance"

    const-string v5, "\u0421\u043a\u043e\u0440\u0430\u044f \u043f\u043e\u043c\u043e\u0449\u044c"

    const-string v6, "\u6025\u6551 \u00b7 \u0421\u043a\u043e\u0440\u0430\u044f \u043f\u043e\u043c\u043e\u0449\u044c"

    invoke-virtual {p0, v6, v2, v5}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "103"

    invoke-virtual {p0, v0, v2, v5}, Lcom/baikal/offline/ToolsActivity;->callRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "Fire"

    const-string v5, "\u041f\u043e\u0436\u0430\u0440\u043d\u0430\u044f \u043e\u0445\u0440\u0430\u043d\u0430"

    const-string v6, "\u706b\u8b66 \u00b7 \u041f\u043e\u0436\u0430\u0440\u043d\u0430\u044f"

    invoke-virtual {p0, v6, v2, v5}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "101"

    invoke-virtual {p0, v0, v2, v5}, Lcom/baikal/offline/ToolsActivity;->callRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "Chinese consulate, Irkutsk"

    const-string v5, "\u041a\u043e\u043d\u0441\u0443\u043b\u044c\u0441\u0442\u0432\u043e \u041a\u041d\u0420 \u0432 \u0418\u0440\u043a\u0443\u0442\u0441\u043a\u0435"

    const-string v6, "\u4e2d\u56fd\u9a7b\u4f0a\u5c14\u5e93\u8328\u514b\u603b\u9886\u9986\u9886\u4fdd"

    invoke-virtual {p0, v6, v2, v5}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "+79647301058"

    invoke-virtual {p0, v0, v2, v5}, Lcom/baikal/offline/ToolsActivity;->callRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "China consular hotline"

    const-string v5, "\u041a\u043e\u043d\u0441\u0443\u043b\u044c\u0441\u043a\u0430\u044f \u0433\u043e\u0440\u044f\u0447\u0430\u044f \u043b\u0438\u043d\u0438\u044f \u041a\u041d\u0420"

    const-string v6, "\u4e2d\u56fd\u5168\u7403\u9886\u4fdd\u5e94\u6025\u70ed\u7ebf"

    invoke-virtual {p0, v6, v2, v5}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "+861065612308"

    invoke-virtual {p0, v0, v2, v5}, Lcom/baikal/offline/ToolsActivity;->callRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    iget-object v0, p0, Lcom/baikal/offline/ToolsActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lcom/baikal/offline/ToolsActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v2, "Large help cards \u00b7 Tap to show"

    const-string v5, "\u041a\u0430\u0440\u0442\u043e\u0447\u043a\u0438 \u043f\u043e\u043c\u043e\u0449\u0438"

    const-string v6, "\u5927\u5b57\u6c42\u52a9\u5361 \u00b7 \u70b9\u51fb\u5c55\u793a"

    invoke-virtual {p0, v6, v2, v5}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/high16 v5, 0x41900000    # 18.0f

    invoke-virtual {p0, v2, v5, v4}, Lcom/baikal/offline/ToolsActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v2, p0, Lcom/baikal/offline/ToolsActivity;->PHRASES:[[Ljava/lang/String;

    array-length v5, v2

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    if-lt v7, v5, :cond_0

    .line 106
    iget-object v0, p0, Lcom/baikal/offline/ToolsActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lcom/baikal/offline/ToolsActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "Winter safety"

    const-string v2, "\u0417\u0438\u043c\u043d\u044f\u044f \u0431\u0435\u0437\u043e\u043f\u0430\u0441\u043d\u043e\u0441\u0442\u044c"

    const-string v5, "\u51b0\u96ea\u51fa\u884c"

    invoke-virtual {p0, v5, v1, v2}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v3, v4}, Lcom/baikal/offline/ToolsActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "A map or temperature cannot establish ice safety. Use only officially open routes and authorized local operators; save hotel and backup transport beforehand."

    const-string v2, "\u041a\u0430\u0440\u0442\u0430 \u0438 \u0442\u0435\u043c\u043f\u0435\u0440\u0430\u0442\u0443\u0440\u0430 \u043d\u0435 \u0433\u0430\u0440\u0430\u043d\u0442\u0438\u0440\u0443\u044e\u0442 \u0431\u0435\u0437\u043e\u043f\u0430\u0441\u043d\u043e\u0441\u0442\u044c \u043b\u044c\u0434\u0430. \u0418\u0441\u043f\u043e\u043b\u044c\u0437\u0443\u0439\u0442\u0435 \u0442\u043e\u043b\u044c\u043a\u043e \u043e\u0444\u0438\u0446\u0438\u0430\u043b\u044c\u043d\u044b\u0435 \u043c\u0430\u0440\u0448\u0440\u0443\u0442\u044b \u0438 \u043f\u0435\u0440\u0435\u0432\u043e\u0437\u0447\u0438\u043a\u043e\u0432; \u0437\u0430\u0440\u0430\u043d\u0435\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u0435 \u0430\u0434\u0440\u0435\u0441 \u043e\u0442\u0435\u043b\u044f."

    const-string v3, "\u4e0d\u8981\u9760\u5730\u56fe\u6216\u6c14\u6e29\u5224\u65ad\u51b0\u9762\u7684\u627f\u8f7d\u80fd\u529b\u3002\u4ec5\u9009\u62e9\u6b63\u5f0f\u5f00\u653e\u7684\u7ebf\u8def\u548c\u6709\u8d44\u8d28\u7684\u5f53\u5730\u8fd0\u8425\u65b9\uff1b\u51fa\u53d1\u524d\u7528\u5730\u56fe\u5b9a\u4f4d\u5e76\u4fdd\u5b58\u9152\u5e97\u5730\u5740\u3001\u5907\u7528\u4ea4\u901a\u3002"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {p0, v1, v2, v4}, Lcom/baikal/offline/ToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 107
    const-string v0, "Sources: Russian EMERCOM, Chinese Consulate (Mar 2026)"

    const-string v1, "\u0418\u0441\u0442\u043e\u0447\u043d\u0438\u043a\u0438: \u041c\u0427\u0421 \u0420\u0424, \u043a\u043e\u043d\u0441\u0443\u043b\u044c\u0441\u0442\u0432\u043e \u041a\u041d\u0420 (\u043c\u0430\u0440\u0442 2026)"

    const-string v2, "\u6765\u6e90\uff1a\u4fc4\u7f57\u65af\u7d27\u6025\u60c5\u51b5\u90e8\u3001\u4e2d\u56fd\u9a7b\u4f0a\u5c14\u5e93\u8328\u514b\u603b\u9886\u9986\uff082026\u5e743\u6708\uff09"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41400000    # 12.0f

    const v2, -0xff8b88

    invoke-virtual {p0, v0, v1, v2}, Lcom/baikal/offline/ToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0}, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda16;-><init>(Lcom/baikal/offline/ToolsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, p0, Lcom/baikal/offline/ToolsActivity;->body:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {p0, v1, v0, v2}, Lcom/baikal/offline/ToolsActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 108
    return-void

    .line 105
    :cond_0
    aget-object v8, v2, v7

    aget-object v9, v8, v6

    const-string v10, "\u5e94\u6025"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    iget v9, p0, Lcom/baikal/offline/ToolsActivity;->lang:I

    add-int/2addr v9, v1

    aget-object v9, v8, v9

    new-instance v10, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda15;

    invoke-direct {v10, p0, v8}, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda15;-><init>(Lcom/baikal/offline/ToolsActivity;[Ljava/lang/String;)V

    const v8, -0x1e1115

    invoke-virtual {p0, v9, v8, v4, v10}, Lcom/baikal/offline/ToolsActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v8

    const/4 v9, 0x5

    invoke-virtual {p0, v0, v8, v9}, Lcom/baikal/offline/ToolsActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0
.end method

.method home()V
    .locals 4

    .line 21
    const/4 v0, 0x0

    iput v0, p0, Lcom/baikal/offline/ToolsActivity;->page:I

    iget-object v0, p0, Lcom/baikal/offline/ToolsActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v0, p0, Lcom/baikal/offline/ToolsActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lcom/baikal/offline/ToolsActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    const v1, -0xe7c4b9

    const/16 v2, 0x10

    invoke-virtual {p0, v1, v2}, Lcom/baikal/offline/ToolsActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const-string v1, "BAIKAL IN WINTER"

    const-string v2, "\u0417\u0418\u041c\u041d\u0418\u0419 \u0411\u0410\u0419\u041a\u0410\u041b"

    const-string v3, "\u51ac\u65e5\u8d1d\u52a0\u5c14\u6e56"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41c00000    # 24.0f

    const/4 v3, -0x1

    invoke-virtual {p0, v1, v2, v3}, Lcom/baikal/offline/ToolsActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "Language, currency and safety in your pocket."

    const-string v2, "\u042f\u0437\u044b\u043a, \u0432\u0430\u043b\u044e\u0442\u0430 \u0438 \u043f\u043e\u043c\u043e\u0449\u044c \u043f\u043e\u0434 \u0440\u0443\u043a\u043e\u0439."

    const-string v3, "\u628a\u8bed\u8a00\u3001\u8d27\u5e01\u548c\u5b89\u5168\u4fe1\u606f\u88c5\u8fdb\u53e3\u888b\u3002"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41600000    # 14.0f

    const v3, -0x442320

    invoke-virtual {p0, v1, v2, v3}, Lcom/baikal/offline/ToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x6

    invoke-virtual {p0, v0, v1, v2}, Lcom/baikal/offline/ToolsActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 22
    const-string v0, "My trip"

    const-string v1, "\u041c\u043e\u044f \u043f\u043e\u0435\u0437\u0434\u043a\u0430"

    const-string v2, "\u6211\u7684\u884c\u7a0b"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Flights, hotels, map pins, routes"

    const-string v2, "\u0420\u0435\u0439\u0441\u044b, \u043e\u0442\u0435\u043b\u0438, \u043c\u0435\u0442\u043a\u0438 \u0438 \u043c\u0430\u0440\u0448\u0440\u0443\u0442\u044b"

    const-string v3, "\u822a\u73ed\u3001\u4f4f\u5bbf\u3001\u5730\u56fe\u6807\u8bb0\u3001\u8def\u7ebf"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda6;-><init>(Lcom/baikal/offline/ToolsActivity;)V

    const-string v3, "\u2726"

    invoke-virtual {p0, v3, v0, v1, v2}, Lcom/baikal/offline/ToolsActivity;->tile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 23
    const-string v0, "Chinese \u2194 Russian"

    const-string v1, "\u041a\u0438\u0442\u0430\u0439\u0441\u043a\u0438\u0439 \u2194 \u0440\u0443\u0441\u0441\u043a\u0438\u0439"

    const-string v2, "\u4e2d\u4fc4\u4e92\u8bd1"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Text, voice, local neural translation"

    const-string v2, "\u0422\u0435\u043a\u0441\u0442, \u0433\u043e\u043b\u043e\u0441, \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u044b\u0439 \u043f\u0435\u0440\u0435\u0432\u043e\u0434"

    const-string v3, "\u952e\u76d8\u3001\u8bed\u97f3\u3001\u79bb\u7ebf\u795e\u7ecf\u7f51\u7edc"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0}, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda7;-><init>(Lcom/baikal/offline/ToolsActivity;)V

    const-string v3, "\u6587"

    invoke-virtual {p0, v3, v0, v1, v2}, Lcom/baikal/offline/ToolsActivity;->tile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 24
    const-string v0, "\u4eba\u6c11\u5e01 / \u5362\u5e03"

    const-string v1, "CNY / RUB"

    invoke-virtual {p0, v0, v1, v1}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Fixed BOC rate + expense log"

    const-string v2, "\u041a\u0443\u0440\u0441 BOC + \u0440\u0430\u0441\u0445\u043e\u0434\u044b"

    const-string v3, "\u4e2d\u884c\u56fa\u5b9a\u6c47\u7387 + \u672c\u5730\u8bb0\u8d26"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0}, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda8;-><init>(Lcom/baikal/offline/ToolsActivity;)V

    const-string v3, "\u20bd"

    invoke-virtual {p0, v3, v0, v1, v2}, Lcom/baikal/offline/ToolsActivity;->tile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 25
    const-string v0, "Travel phrasebook"

    const-string v1, "\u0420\u0430\u0437\u0433\u043e\u0432\u043e\u0440\u043d\u0438\u043a"

    const-string v2, "\u65c5\u884c\u77ed\u8bed"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Taxi, hotels, food, help"

    const-string v2, "\u0422\u0430\u043a\u0441\u0438, \u043e\u0442\u0435\u043b\u0438, \u0435\u0434\u0430, \u043f\u043e\u043c\u043e\u0449\u044c"

    const-string v3, "\u6253\u8f66\u3001\u4f4f\u5bbf\u3001\u9910\u996e\u3001\u6c42\u52a9"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0}, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda9;-><init>(Lcom/baikal/offline/ToolsActivity;)V

    const-string v3, "\u0410"

    invoke-virtual {p0, v3, v0, v1, v2}, Lcom/baikal/offline/ToolsActivity;->tile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 26
    const-string v0, "Emergency"

    const-string v1, "\u042d\u043a\u0441\u0442\u0440\u0435\u043d\u043d\u0430\u044f \u043f\u043e\u043c\u043e\u0449\u044c"

    const-string v2, "\u7d27\u6025\u6c42\u52a9"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Russian emergency numbers and help cards"

    const-string v2, "\u0422\u0435\u043b\u0435\u0444\u043e\u043d\u044b \u0438 \u043a\u0430\u0440\u0442\u043e\u0447\u043a\u0438 \u043f\u043e\u043c\u043e\u0449\u0438"

    const-string v3, "\u4fc4\u7f57\u65af\u6551\u63f4\u7535\u8bdd\u4e0e\u4e2d\u4fc4\u6c42\u52a9\u5361"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0}, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda10;-><init>(Lcom/baikal/offline/ToolsActivity;)V

    const-string v3, "!"

    invoke-virtual {p0, v3, v0, v1, v2}, Lcom/baikal/offline/ToolsActivity;->tile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 27
    const-string v0, "Packing checklist"

    const-string v1, "\u0421\u043f\u0438\u0441\u043e\u043a \u0432\u0435\u0449\u0435\u0439"

    const-string v2, "\u884c\u524d\u6e05\u5355"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Documents, cold-weather gear, offline prep"

    const-string v2, "\u0414\u043e\u043a\u0443\u043c\u0435\u043d\u0442\u044b, \u0442\u0451\u043f\u043b\u044b\u0435 \u0432\u0435\u0449\u0438, \u043f\u043e\u0434\u0433\u043e\u0442\u043e\u0432\u043a\u0430"

    const-string v3, "\u8bc1\u4ef6\u3001\u9632\u5bd2\u3001\u79bb\u7ebf\u51c6\u5907"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda11;

    invoke-direct {v2, p0}, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda11;-><init>(Lcom/baikal/offline/ToolsActivity;)V

    const-string v3, "\u2713"

    invoke-virtual {p0, v3, v0, v1, v2}, Lcom/baikal/offline/ToolsActivity;->tile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 28
    iget-object v0, p0, Lcom/baikal/offline/ToolsActivity;->body:Landroid/widget/LinearLayout;

    const-string v1, "Tools are stored locally. Only forecasts need internet refresh; speech output needs a local system voice."

    const-string v2, "\u0418\u043d\u0441\u0442\u0440\u0443\u043c\u0435\u043d\u0442\u044b \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u044b\u0435. \u0418\u043d\u0442\u0435\u0440\u043d\u0435\u0442 \u043d\u0443\u0436\u0435\u043d \u0434\u043b\u044f \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u043f\u043e\u0433\u043e\u0434\u044b; \u043e\u0437\u0432\u0443\u0447\u043a\u0430 \u2014 \u0441 \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u044b\u043c \u0433\u043e\u043b\u043e\u0441\u043e\u043c."

    const-string v3, "\u5de5\u5177\u672c\u5730\u4fdd\u5b58\u3002\u5929\u6c14\u9884\u62a5\u662f\u552f\u4e00\u9700\u8981\u4e3b\u52a8\u8054\u7f51\u5237\u65b0\u7684\u529f\u80fd\uff1b\u6717\u8bfb\u987b\u5b89\u88c5\u7cfb\u7edf\u79bb\u7ebf\u8bed\u97f3\u3002"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41400000    # 12.0f

    const v3, -0xa68b85

    invoke-virtual {p0, v1, v2, v3}, Lcom/baikal/offline/ToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0xc

    invoke-virtual {p0, v0, v1, v2}, Lcom/baikal/offline/ToolsActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 29
    return-void
.end method

.method synthetic lambda$0$com-baikal-offline-ToolsActivity()V
    .locals 3

    .line 22
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/baikal/offline/PlanActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "lang"

    iget v2, p0, Lcom/baikal/offline/ToolsActivity;->lang:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/16 v1, 0x1f

    invoke-virtual {p0, v0, v1}, Lcom/baikal/offline/ToolsActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method synthetic lambda$1$com-baikal-offline-ToolsActivity()V
    .locals 3

    .line 23
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/baikal/offline/TranslateActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "lang"

    iget v2, p0, Lcom/baikal/offline/ToolsActivity;->lang:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Lcom/baikal/offline/ToolsActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$10$com-baikal-offline-ToolsActivity(Landroid/view/View;)V
    .locals 2

    .line 46
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    const-string v1, "https://www.boc.cn/sourcedb/whpj/"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p1}, Lcom/baikal/offline/ToolsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    :goto_0
    return-void
.end method

.method synthetic lambda$11$com-baikal-offline-ToolsActivity()V
    .locals 0

    .line 51
    invoke-virtual {p0}, Lcom/baikal/offline/ToolsActivity;->record()V

    return-void
.end method

.method synthetic lambda$12$com-baikal-offline-ToolsActivity(I)V
    .locals 4

    .line 60
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Delete this expense?"

    const-string v2, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c \u0440\u0430\u0441\u0445\u043e\u0434?"

    const-string v3, "\u5220\u9664\u8fd9\u7b14\u8bb0\u5f55\uff1f"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Cancel"

    const-string v2, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const-string v3, "\u53d6\u6d88"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Delete"

    const-string v2, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c"

    const-string v3, "\u5220\u9664"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda22;

    invoke-direct {v2, p0, p1}, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda22;-><init>(Lcom/baikal/offline/ToolsActivity;I)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$13$com-baikal-offline-ToolsActivity(ILandroid/content/DialogInterface;I)V
    .locals 2

    .line 60
    invoke-virtual {p0}, Lcom/baikal/offline/ToolsActivity;->records()Lorg/json/JSONArray;

    move-result-object p2

    new-instance p3, Lorg/json/JSONArray;

    invoke-direct {p3}, Lorg/json/JSONArray;-><init>()V

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lt v0, v1, :cond_0

    iget-object p1, p0, Lcom/baikal/offline/ToolsActivity;->pref:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "expenses"

    invoke-virtual {p3}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {p0}, Lcom/baikal/offline/ToolsActivity;->ledger()V

    return-void

    :cond_0
    if-eq v0, p1, :cond_1

    invoke-virtual {p2, v0}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p3, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method synthetic lambda$14$com-baikal-offline-ToolsActivity(Landroid/widget/LinearLayout;Landroid/widget/EditText;)V
    .locals 13

    .line 99
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/baikal/offline/ToolsActivity;->PHRASES:[[Ljava/lang/String;

    array-length v1, v0

    const-string v2, ""

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-lt v4, v1, :cond_0

    return-void

    :cond_0
    aget-object v5, v0, v4

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1

    const-string v6, " "

    invoke-static {v6, v5}, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticBackport0;->m(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_1

    goto :goto_1

    :cond_1
    aget-object v6, v5, v3

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    iget v2, p0, Lcom/baikal/offline/ToolsActivity;->lang:I

    aget-object v2, v5, v2

    const/high16 v6, 0x41800000    # 16.0f

    const v7, -0xff8b88

    invoke-virtual {p0, v2, v6, v7}, Lcom/baikal/offline/ToolsActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    const/16 v6, 0xc

    invoke-virtual {p0, p1, v2, v6}, Lcom/baikal/offline/ToolsActivity;->block(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    aget-object v2, v5, v3

    :cond_2
    invoke-virtual {p0, p1}, Lcom/baikal/offline/ToolsActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v6

    iget v7, p0, Lcom/baikal/offline/ToolsActivity;->lang:I

    const/4 v8, 0x3

    add-int/2addr v7, v8

    aget-object v7, v5, v7

    const/high16 v9, 0x41500000    # 13.0f

    const v10, -0xa68b85

    invoke-virtual {p0, v7, v9, v10}, Lcom/baikal/offline/ToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v7, 0x5

    aget-object v7, v5, v7

    const/high16 v11, 0x41980000    # 19.0f

    const v12, -0xe7c4b9

    invoke-virtual {p0, v7, v11, v12}, Lcom/baikal/offline/ToolsActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget v7, p0, Lcom/baikal/offline/ToolsActivity;->lang:I

    const/4 v11, 0x2

    if-ne v7, v11, :cond_3

    aget-object v7, v5, v8

    invoke-virtual {p0, v7, v9, v10}, Lcom/baikal/offline/ToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_3
    new-instance v7, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda1;

    invoke-direct {v7, p0, v5}, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda1;-><init>(Lcom/baikal/offline/ToolsActivity;[Ljava/lang/String;)V

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0
.end method

.method synthetic lambda$15$com-baikal-offline-ToolsActivity([Ljava/lang/String;Landroid/view/View;)V
    .locals 1

    .line 99
    const/4 p2, 0x5

    aget-object p2, p1, p2

    iget v0, p0, Lcom/baikal/offline/ToolsActivity;->lang:I

    add-int/lit8 v0, v0, 0x3

    aget-object p1, p1, v0

    invoke-virtual {p0, p2, p1}, Lcom/baikal/offline/ToolsActivity;->full(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$16$com-baikal-offline-ToolsActivity(Ljava/lang/String;)V
    .locals 4

    .line 102
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.DIAL"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "tel:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/baikal/offline/ToolsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {p0, p1}, Lcom/baikal/offline/ToolsActivity;->copy(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$17$com-baikal-offline-ToolsActivity()V
    .locals 3

    .line 103
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.DIAL"

    const-string v2, "tel:112"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/baikal/offline/ToolsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v0, "112"

    invoke-virtual {p0, v0}, Lcom/baikal/offline/ToolsActivity;->copy(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$18$com-baikal-offline-ToolsActivity([Ljava/lang/String;)V
    .locals 2

    .line 105
    const/4 v0, 0x5

    aget-object v0, p1, v0

    iget v1, p0, Lcom/baikal/offline/ToolsActivity;->lang:I

    add-int/lit8 v1, v1, 0x3

    aget-object p1, p1, v1

    invoke-virtual {p0, v0, p1}, Lcom/baikal/offline/ToolsActivity;->full(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$19$com-baikal-offline-ToolsActivity(Landroid/view/View;)V
    .locals 2

    .line 107
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    const-string v1, "https://irkutsk.china-consulate.gov.cn/lqdt/202603/t20260323_11879003.htm"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p1}, Lcom/baikal/offline/ToolsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    :goto_0
    return-void
.end method

.method synthetic lambda$2$com-baikal-offline-ToolsActivity()V
    .locals 0

    .line 24
    invoke-virtual {p0}, Lcom/baikal/offline/ToolsActivity;->currency()V

    return-void
.end method

.method synthetic lambda$20$com-baikal-offline-ToolsActivity([[Ljava/lang/String;Landroid/widget/TextView;)V
    .locals 6

    .line 111
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_0
    array-length v3, p1

    if-lt v1, v3, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " / "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    array-length p1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "  "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "ready"

    const-string v1, "\u0433\u043e\u0442\u043e\u0432\u043e"

    const-string v2, "\u5df2\u51c6\u5907"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_0
    iget-object v3, p0, Lcom/baikal/offline/ToolsActivity;->pref:Landroid/content/SharedPreferences;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "check_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_1

    add-int/lit8 v2, v2, 0x1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method synthetic lambda$21$com-baikal-offline-ToolsActivity(ILjava/lang/Runnable;Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 112
    iget-object p3, p0, Lcom/baikal/offline/ToolsActivity;->pref:Landroid/content/SharedPreferences;

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "check_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p3, p1, p4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method synthetic lambda$3$com-baikal-offline-ToolsActivity()V
    .locals 0

    .line 25
    invoke-virtual {p0}, Lcom/baikal/offline/ToolsActivity;->phrases()V

    return-void
.end method

.method synthetic lambda$4$com-baikal-offline-ToolsActivity()V
    .locals 0

    .line 26
    invoke-virtual {p0}, Lcom/baikal/offline/ToolsActivity;->emergency()V

    return-void
.end method

.method synthetic lambda$5$com-baikal-offline-ToolsActivity()V
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/baikal/offline/ToolsActivity;->checklist()V

    return-void
.end method

.method synthetic lambda$7$com-baikal-offline-ToolsActivity()V
    .locals 0

    .line 31
    invoke-virtual {p0}, Lcom/baikal/offline/ToolsActivity;->home()V

    return-void
.end method

.method synthetic lambda$8$com-baikal-offline-ToolsActivity()V
    .locals 1

    .line 42
    iget-boolean v0, p0, Lcom/baikal/offline/ToolsActivity;->roubles:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/baikal/offline/ToolsActivity;->roubles:Z

    invoke-virtual {p0}, Lcom/baikal/offline/ToolsActivity;->calc()V

    return-void
.end method

.method synthetic lambda$9$com-baikal-offline-ToolsActivity(Ljava/lang/String;)V
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/baikal/offline/ToolsActivity;->amount:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method ledger()V
    .locals 13

    .line 59
    invoke-virtual {p0}, Lcom/baikal/offline/ToolsActivity;->records()Lorg/json/JSONArray;

    move-result-object v0

    sget-object v1, Ljava/math/BigDecimal;->ZERO:Ljava/math/BigDecimal;

    sget-object v2, Ljava/math/BigDecimal;->ZERO:Ljava/math/BigDecimal;

    iget-object v3, p0, Lcom/baikal/offline/ToolsActivity;->entries:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->removeAllViews()V

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    :goto_0
    if-gez v3, :cond_0

    .line 61
    iget-object v0, p0, Lcom/baikal/offline/ToolsActivity;->total:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Total "

    const-string v5, "\u0418\u0442\u043e\u0433\u043e "

    const-string v6, "\u5408\u8ba1 "

    invoke-virtual {p0, v6, v4, v5}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "\u20bd"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Ljava/math/RoundingMode;->HALF_UP:Ljava/math/RoundingMode;

    const/4 v5, 0x2

    invoke-virtual {v2, v5, v4}, Ljava/math/BigDecimal;->setScale(ILjava/math/RoundingMode;)Ljava/math/BigDecimal;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "  \u00b7  \u00a5"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Ljava/math/RoundingMode;->HALF_UP:Ljava/math/RoundingMode;

    invoke-virtual {v1, v5, v3}, Ljava/math/BigDecimal;->setScale(ILjava/math/RoundingMode;)Ljava/math/BigDecimal;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 59
    :cond_0
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_1

    goto/16 :goto_2

    :cond_1
    :try_start_0
    new-instance v5, Ljava/math/BigDecimal;

    const-string v6, "yuan"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/math/BigDecimal;->add(Ljava/math/BigDecimal;)Ljava/math/BigDecimal;

    move-result-object v1

    new-instance v5, Ljava/math/BigDecimal;

    const-string v6, "rub"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/math/BigDecimal;->add(Ljava/math/BigDecimal;)Ljava/math/BigDecimal;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v5

    .line 60
    :goto_1
    invoke-virtual {p0}, Lcom/baikal/offline/ToolsActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v12

    const-string v5, "note"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2

    const-string v5, "Expense"

    const-string v6, "\u0420\u0430\u0441\u0445\u043e\u0434"

    const-string v7, "\u6d88\u8d39"

    invoke-virtual {p0, v7, v5, v6}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :cond_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "  \u00b7  "

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "original"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x41600000    # 14.0f

    const v6, -0xe7c4b9

    invoke-virtual {p0, v4, v5, v6}, Lcom/baikal/offline/ToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v7

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x4

    const/4 v8, 0x0

    const/16 v9, 0x2e

    move-object v5, p0

    move-object v6, v12

    invoke-virtual/range {v5 .. v11}, Lcom/baikal/offline/ToolsActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    new-instance v4, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda21;

    invoke-direct {v4, p0, v3}, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda21;-><init>(Lcom/baikal/offline/ToolsActivity;I)V

    const-string v5, "\u00d7"

    const v6, -0x1e1115

    const v7, -0xff8b88

    invoke-virtual {p0, v5, v6, v7, v4}, Lcom/baikal/offline/ToolsActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v7

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v8, 0x24

    const/16 v9, 0x23

    move-object v5, p0

    move-object v6, v12

    invoke-virtual/range {v5 .. v11}, Lcom/baikal/offline/ToolsActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    iget-object v4, p0, Lcom/baikal/offline/ToolsActivity;->entries:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 59
    :goto_2
    add-int/lit8 v3, v3, -0x1

    goto/16 :goto_0
.end method

.method money(Ljava/math/BigDecimal;Ljava/math/BigDecimal;Z)Ljava/math/BigDecimal;
    .locals 1

    .line 33
    const/4 v0, 0x2

    if-eqz p3, :cond_0

    invoke-virtual {p1, p2}, Ljava/math/BigDecimal;->multiply(Ljava/math/BigDecimal;)Ljava/math/BigDecimal;

    move-result-object p1

    iget-object p2, p0, Lcom/baikal/offline/ToolsActivity;->hundred:Ljava/math/BigDecimal;

    goto :goto_0

    :cond_0
    iget-object p3, p0, Lcom/baikal/offline/ToolsActivity;->hundred:Ljava/math/BigDecimal;

    invoke-virtual {p1, p3}, Ljava/math/BigDecimal;->multiply(Ljava/math/BigDecimal;)Ljava/math/BigDecimal;

    move-result-object p1

    :goto_0
    sget-object p3, Ljava/math/RoundingMode;->HALF_UP:Ljava/math/RoundingMode;

    invoke-virtual {p1, p2, v0, p3}, Ljava/math/BigDecimal;->divide(Ljava/math/BigDecimal;ILjava/math/RoundingMode;)Ljava/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 114
    invoke-super {p0, p1, p2, p3}, Lcom/baikal/offline/TravelUi;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x1f

    if-ne p1, v0, :cond_0

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    if-eqz p3, :cond_0

    invoke-virtual {p0, p1, p3}, Lcom/baikal/offline/ToolsActivity;->setResult(ILandroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/baikal/offline/ToolsActivity;->finish()V

    :cond_0
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 115
    iget v0, p0, Lcom/baikal/offline/ToolsActivity;->page:I

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/baikal/offline/ToolsActivity;->home()V

    goto :goto_0

    :cond_0
    invoke-super {p0}, Lcom/baikal/offline/TravelUi;->onBackPressed()V

    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 20
    invoke-super {p0, p1}, Lcom/baikal/offline/TravelUi;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/baikal/offline/ToolsActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "lang"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/baikal/offline/ToolsActivity;->lang:I

    const-string p1, "travel-tools"

    invoke-virtual {p0, p1, v1}, Lcom/baikal/offline/ToolsActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/baikal/offline/ToolsActivity;->pref:Landroid/content/SharedPreferences;

    const-string p1, "TRAVEL TOOLS"

    const-string v0, "\u0418\u041d\u0421\u0422\u0420\u0423\u041c\u0415\u041d\u0422\u042b"

    const-string v1, "\u65c5\u884c\u5de5\u5177"

    invoke-virtual {p0, v1, p1, v0}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "For your trip \u00b7 available offline"

    const-string v1, "\u0412 \u043f\u043e\u0435\u0437\u0434\u043a\u0435 \u00b7 \u0434\u043e\u0441\u0442\u0443\u043f\u043d\u043e \u043e\u0444\u043b\u0430\u0439\u043d"

    const-string v2, "\u51fa\u95e8\u5728\u5916 \u00b7 \u79bb\u7ebf\u53ef\u7528"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/baikal/offline/ToolsActivity;->layout(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/baikal/offline/ToolsActivity;->home()V

    return-void
.end method

.method phrases()V
    .locals 4

    .line 98
    const-string v0, "Phrasebook"

    const-string v1, "\u0420\u0430\u0437\u0433\u043e\u0432\u043e\u0440\u043d\u0438\u043a"

    const-string v2, "\u65c5\u884c\u77ed\u8bed"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {p0, v1, v0}, Lcom/baikal/offline/ToolsActivity;->subpage(ILjava/lang/String;)V

    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    const-string v1, "Search Chinese / Russian / English"

    const-string v2, "\u041f\u043e\u0438\u0441\u043a \u043f\u043e \u0442\u0440\u0451\u043c \u044f\u0437\u044b\u043a\u0430\u043c"

    const-string v3, "\u641c\u7d22\u4e2d\u6587 / \u4fc4\u8bed / \u82f1\u8bed"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/baikal/offline/ToolsActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 99
    invoke-virtual {p0}, Lcom/baikal/offline/ToolsActivity;->col()Landroid/widget/LinearLayout;

    move-result-object v1

    iget-object v2, p0, Lcom/baikal/offline/ToolsActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0, v1, v0}, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda12;-><init>(Lcom/baikal/offline/ToolsActivity;Landroid/widget/LinearLayout;Landroid/widget/EditText;)V

    .line 100
    new-instance v1, Lcom/baikal/offline/ToolsActivity$3;

    invoke-direct {v1, p0, v2}, Lcom/baikal/offline/ToolsActivity$3;-><init>(Lcom/baikal/offline/ToolsActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    .line 101
    return-void
.end method

.method price()Ljava/math/BigDecimal;
    .locals 2

    .line 32
    iget v0, p0, Lcom/baikal/offline/ToolsActivity;->rateType:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/baikal/offline/ToolsActivity;->ref:Ljava/math/BigDecimal;

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/baikal/offline/ToolsActivity;->rateType:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/baikal/offline/ToolsActivity;->buy:Ljava/math/BigDecimal;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/baikal/offline/ToolsActivity;->sell:Ljava/math/BigDecimal;

    :goto_0
    return-object v0
.end method

.method record()V
    .locals 5

    .line 56
    invoke-virtual {p0}, Lcom/baikal/offline/ToolsActivity;->amount()Ljava/math/BigDecimal;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/math/BigDecimal;->signum()I

    move-result v1

    if-gtz v1, :cond_0

    goto/16 :goto_4

    .line 57
    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "rub"

    iget-boolean v3, p0, Lcom/baikal/offline/ToolsActivity;->roubles:Z

    if-eqz v3, :cond_1

    invoke-virtual {v0}, Ljava/math/BigDecimal;->toPlainString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_1
    iget-object v3, p0, Lcom/baikal/offline/ToolsActivity;->ref:Ljava/math/BigDecimal;

    const/4 v4, 0x0

    invoke-virtual {p0, v0, v3, v4}, Lcom/baikal/offline/ToolsActivity;->money(Ljava/math/BigDecimal;Ljava/math/BigDecimal;Z)Ljava/math/BigDecimal;

    move-result-object v3

    invoke-virtual {v3}, Ljava/math/BigDecimal;->toPlainString()Ljava/lang/String;

    move-result-object v3

    :goto_0
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "yuan"

    iget-boolean v3, p0, Lcom/baikal/offline/ToolsActivity;->roubles:Z

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/baikal/offline/ToolsActivity;->ref:Ljava/math/BigDecimal;

    const/4 v4, 0x1

    invoke-virtual {p0, v0, v3, v4}, Lcom/baikal/offline/ToolsActivity;->money(Ljava/math/BigDecimal;Ljava/math/BigDecimal;Z)Ljava/math/BigDecimal;

    move-result-object v3

    invoke-virtual {v3}, Ljava/math/BigDecimal;->toPlainString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_2
    invoke-virtual {v0}, Ljava/math/BigDecimal;->toPlainString()Ljava/lang/String;

    move-result-object v3

    :goto_1
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "original"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/math/BigDecimal;->toPlainString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/baikal/offline/ToolsActivity;->roubles:Z

    if-eqz v0, :cond_3

    const-string v0, " \u20bd"

    goto :goto_2

    :cond_3
    const-string v0, " \u00a5"

    :goto_2
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "note"

    iget-object v2, p0, Lcom/baikal/offline/ToolsActivity;->note:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "time"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {p0}, Lcom/baikal/offline/ToolsActivity;->records()Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    iget-object v1, p0, Lcom/baikal/offline/ToolsActivity;->pref:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "expenses"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v0, p0, Lcom/baikal/offline/ToolsActivity;->note:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Lcom/baikal/offline/ToolsActivity;->ledger()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    const-string v0, "Could not save"

    const-string v1, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f"

    const-string v2, "\u4fdd\u5b58\u5931\u8d25"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/baikal/offline/ToolsActivity;->toast(Ljava/lang/String;)V

    .line 58
    :goto_3
    return-void

    .line 56
    :cond_4
    :goto_4
    const-string v0, "Enter a valid amount"

    const-string v1, "\u0412\u0432\u0435\u0434\u0438\u0442\u0435 \u0441\u0443\u043c\u043c\u0443"

    const-string v2, "\u8bf7\u8f93\u5165\u6709\u6548\u91d1\u989d"

    invoke-virtual {p0, v2, v0, v1}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/baikal/offline/ToolsActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method records()Lorg/json/JSONArray;
    .locals 4

    .line 55
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    iget-object v1, p0, Lcom/baikal/offline/ToolsActivity;->pref:Landroid/content/SharedPreferences;

    const-string v2, "expenses"

    const-string v3, "[]"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    return-object v0
.end method

.method subpage(ILjava/lang/String;)V
    .locals 7

    .line 31
    iput p1, p0, Lcom/baikal/offline/ToolsActivity;->page:I

    iget-object p1, p0, Lcom/baikal/offline/ToolsActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    invoke-virtual {p0}, Lcom/baikal/offline/ToolsActivity;->row()Landroid/widget/LinearLayout;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u2039 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "Tools"

    const-string v2, "\u0418\u043d\u0441\u0442\u0440\u0443\u043c\u0435\u043d\u0442\u044b"

    const-string v3, "\u5de5\u5177\u9996\u9875"

    invoke-virtual {p0, v3, v1, v2}, Lcom/baikal/offline/ToolsActivity;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda4;-><init>(Lcom/baikal/offline/ToolsActivity;)V

    const v2, -0x1e1115

    const v3, -0xff8b88

    invoke-virtual {p0, v0, v2, v3, v1}, Lcom/baikal/offline/ToolsActivity;->button(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const/4 v5, 0x0

    const/16 v6, 0x9

    const/4 v3, -0x2

    const/16 v4, 0x26

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/ToolsActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    const/high16 v0, 0x41900000    # 18.0f

    const v1, -0xe7c4b9

    invoke-virtual {p0, p2, v0, v1}, Lcom/baikal/offline/ToolsActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/16 v4, 0x2a

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/baikal/offline/ToolsActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    iget-object p2, p0, Lcom/baikal/offline/ToolsActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/baikal/offline/ToolsActivity;->scroll:Landroid/widget/ScrollView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2, p2}, Landroid/widget/ScrollView;->scrollTo(II)V

    return-void
.end method

.method tile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 9

    .line 30
    iget-object v0, p0, Lcom/baikal/offline/ToolsActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lcom/baikal/offline/ToolsActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {p0}, Lcom/baikal/offline/ToolsActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v8

    const/high16 v1, 0x41b80000    # 23.0f

    const v2, -0xff8b88

    invoke-virtual {p0, p1, v1, v2}, Lcom/baikal/offline/ToolsActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v3

    const/16 p1, 0x11

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setGravity(I)V

    const p1, -0x1e1115

    const/16 v1, 0xc

    invoke-virtual {p0, p1, v1}, Lcom/baikal/offline/ToolsActivity;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v6, 0x0

    const/16 v7, 0xb

    const/16 v4, 0x30

    const/16 v5, 0x30

    move-object v1, p0

    move-object v2, v8

    invoke-virtual/range {v1 .. v7}, Lcom/baikal/offline/ToolsActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    invoke-virtual {p0}, Lcom/baikal/offline/ToolsActivity;->col()Landroid/widget/LinearLayout;

    move-result-object v3

    const/high16 p1, 0x41900000    # 18.0f

    const v1, -0xe7c4b9

    invoke-virtual {p0, p2, p1, v1}, Lcom/baikal/offline/ToolsActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p1, 0x41400000    # 12.0f

    const p2, -0xa68b85

    invoke-virtual {p0, p3, p1, p2}, Lcom/baikal/offline/ToolsActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x5

    const/4 v4, 0x0

    const/4 v5, -0x2

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lcom/baikal/offline/ToolsActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    const-string p1, "\u203a"

    const/high16 p3, 0x41c00000    # 24.0f

    invoke-virtual {p0, p1, p3, p2}, Lcom/baikal/offline/ToolsActivity;->bold(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v3

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v4, 0x10

    const/16 v5, 0x30

    invoke-virtual/range {v1 .. v7}, Lcom/baikal/offline/ToolsActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;IIFI)V

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p1, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda5;

    invoke-direct {p1, p4}, Lcom/baikal/offline/ToolsActivity$$ExternalSyntheticLambda5;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
