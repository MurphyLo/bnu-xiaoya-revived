.class public final Lcom/xuhongxu/xiaoyadroid/MyApp;
.super Landroid/app/Application;
.source "MyApp.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0005\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002R\u0011\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u001a\u0010\u0007\u001a\u00020\u0008X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\t\u0010\n\"\u0004\u0008\u000b\u0010\u000c\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/xuhongxu/xiaoyadroid/MyApp;",
        "Landroid/app/Application;",
        "()V",
        "assistant",
        "Lcom/xuhongxu/xiaoyadroid/assistants/education/Assistant;",
        "getAssistant",
        "()Lcom/xuhongxu/xiaoyadroid/assistants/education/Assistant;",
        "route",
        "",
        "getRoute",
        "()Ljava/lang/String;",
        "setRoute",
        "(Ljava/lang/String;)V",
        "XiaoyaDroid-2021.12.30_pubRelease"
    }
    k = 0x1
    mv = {
        0x1,
        0x4,
        0x1
    }
.end annotation


# static fields
.field private static instance:Lcom/xuhongxu/xiaoyadroid/MyApp;


# instance fields
.field private final assistant:Lcom/xuhongxu/xiaoyadroid/assistants/education/Assistant;

.field private volatile loginNetworkId:Ljava/lang/String;

.field private route:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 9

    .line 13
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    sput-object p0, Lcom/xuhongxu/xiaoyadroid/MyApp;->instance:Lcom/xuhongxu/xiaoyadroid/MyApp;

    .line 15
    new-instance v8, Lcom/xuhongxu/xiaoyadroid/assistants/education/Assistant;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x1f

    const/4 v7, 0x0

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Lcom/xuhongxu/xiaoyadroid/assistants/education/Assistant;-><init>(Ljava/lang/String;Ljava/lang/String;IILcom/xuhongxu/xiaoyadroid/assistants/education/Assistant$AssistantListener;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v8, p0, Lcom/xuhongxu/xiaoyadroid/MyApp;->assistant:Lcom/xuhongxu/xiaoyadroid/assistants/education/Assistant;

    const-string v0, "/"

    .line 16
    iput-object v0, p0, Lcom/xuhongxu/xiaoyadroid/MyApp;->route:Ljava/lang/String;

    return-void
.end method


.method private final currentNetworkId()Ljava/lang/String;
    .locals 3

    const-string v2, ""

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    # getActiveNetwork() requires API 23
    const/16 v1, 0x17

    if-lt v0, v1, :cond_0

    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Lcom/xuhongxu/xiaoyadroid/MyApp;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/net/Network;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_0
    return-object v2
.end method

.method public static final getInstance()Lcom/xuhongxu/xiaoyadroid/MyApp;
    .locals 1

    sget-object v0, Lcom/xuhongxu/xiaoyadroid/MyApp;->instance:Lcom/xuhongxu/xiaoyadroid/MyApp;

    return-object v0
.end method

.method public static final recordLoginNetwork()V
    .locals 2

    sget-object v0, Lcom/xuhongxu/xiaoyadroid/MyApp;->instance:Lcom/xuhongxu/xiaoyadroid/MyApp;

    if-eqz v0, :cond_0

    invoke-direct {v0}, Lcom/xuhongxu/xiaoyadroid/MyApp;->currentNetworkId()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/xuhongxu/xiaoyadroid/MyApp;->loginNetworkId:Ljava/lang/String;

    :cond_0
    return-void
.end method


# virtual methods
.method public final resetIfNetworkChanged()V
    .locals 3

    iget-object v0, p0, Lcom/xuhongxu/xiaoyadroid/MyApp;->assistant:Lcom/xuhongxu/xiaoyadroid/assistants/education/Assistant;

    invoke-virtual {v0}, Lcom/xuhongxu/xiaoyadroid/assistants/education/Assistant;->getLoginState()Lcom/xuhongxu/xiaoyadroid/assistants/education/Assistant$LoginState;

    move-result-object v1

    sget-object v2, Lcom/xuhongxu/xiaoyadroid/assistants/education/Assistant$LoginState;->LOGIN:Lcom/xuhongxu/xiaoyadroid/assistants/education/Assistant$LoginState;

    if-ne v1, v2, :cond_0

    invoke-direct {p0}, Lcom/xuhongxu/xiaoyadroid/MyApp;->currentNetworkId()Ljava/lang/String;

    move-result-object v1

    # offline or unsupported: keep the current session
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/xuhongxu/xiaoyadroid/MyApp;->loginNetworkId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/xuhongxu/xiaoyadroid/assistants/education/Assistant;->reset()V

    :cond_0
    return-void
.end method

.method public final getAssistant()Lcom/xuhongxu/xiaoyadroid/assistants/education/Assistant;
    .locals 1

    .line 15
    iget-object v0, p0, Lcom/xuhongxu/xiaoyadroid/MyApp;->assistant:Lcom/xuhongxu/xiaoyadroid/assistants/education/Assistant;

    return-object v0
.end method

.method public final getRoute()Ljava/lang/String;
    .locals 1

    .line 16
    iget-object v0, p0, Lcom/xuhongxu/xiaoyadroid/MyApp;->route:Ljava/lang/String;

    return-object v0
.end method

.method public final setRoute(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    iput-object p1, p0, Lcom/xuhongxu/xiaoyadroid/MyApp;->route:Ljava/lang/String;

    return-void
.end method
