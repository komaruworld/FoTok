.class public final Ldev/fotok/bridge/FoTokRecordingQuality;
.super Ljava/lang/Object;
.source "FoTokRecordingQuality.java"


# static fields
.field private static final SETTINGS:Ljava/lang/String; = "com.ss.android.vesdk.VECameraSettings"

.field private static final TAG:Ljava/lang/String; = "FoTokCamera"

.field private static modes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/fotok/bridge/FoTokCameraActivity$Mode;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static begin(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 6

    const-string p2, "mCanvasSize"

    const-string v0, "mRenderSize"

    :try_start_4
    invoke-static {p0}, Ldev/fotok/bridge/FoTokRecordingQuality;->cameraSettings(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRecordingQuality;->select(Ljava/lang/Object;)Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    move-result-object p0

    if-nez p0, :cond_f

    return-void

    :cond_f
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokRecordingQuality;->encode(Ldev/fotok/bridge/FoTokCameraActivity$Mode;Ljava/lang/Object;)V

    if-eqz p3, :cond_38

    iget-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->size:Landroid/util/Size;

    invoke-static {p3, v0, p1}, Ldev/fotok/bridge/FoTokRecordingQuality;->render(Ljava/lang/Object;Ljava/lang/String;Landroid/util/Size;)V

    iget-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->size:Landroid/util/Size;

    invoke-static {p3, p2, p1}, Ldev/fotok/bridge/FoTokRecordingQuality;->render(Ljava/lang/Object;Ljava/lang/String;Landroid/util/Size;)V

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v1, "mDisplaySettings"

    invoke-virtual {p1, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_38

    iget-object p3, p0, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->size:Landroid/util/Size;

    invoke-static {p1, v0, p3}, Ldev/fotok/bridge/FoTokRecordingQuality;->render(Ljava/lang/Object;Ljava/lang/String;Landroid/util/Size;)V

    iget-object p0, p0, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->size:Landroid/util/Size;

    invoke-static {p1, p2, p0}, Ldev/fotok/bridge/FoTokRecordingQuality;->render(Ljava/lang/Object;Ljava/lang/String;Landroid/util/Size;)V
    :try_end_38
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_4 .. :try_end_38} :catch_39
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_4 .. :try_end_38} :catch_39
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_38} :catch_39

    :cond_38
    goto :goto_41

    :catch_39
    move-exception p0

    const-string p1, "FoTokCamera"

    const-string p2, "Cannot configure recording quality"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_41
    return-void
.end method

.method private static cameraSettings(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    nop

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move-object v5, v0

    move v4, v3

    :goto_11
    const-string v6, "com.ss.android.vesdk.VECameraSettings"

    if-ge v4, v2, :cond_47

    aget-object v7, v1, v4

    invoke-virtual {v7}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_30

    invoke-virtual {v7, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_30

    invoke-virtual {v7, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_30
    invoke-virtual {v7}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v8, "com.ss.android.vesdk.VECameraCapture"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_44

    invoke-virtual {v7, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    :cond_44
    add-int/lit8 v4, v4, 0x1

    goto :goto_11

    :cond_47
    if-eqz v5, :cond_6c

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object p0

    array-length v1, p0

    :goto_52
    if-ge v3, v1, :cond_6c

    aget-object v2, p0, v3

    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_69

    invoke-virtual {v2, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_69
    add-int/lit8 v3, v3, 0x1

    goto :goto_52

    :cond_6c
    return-object v0
.end method

.method public static capture(Ljava/lang/Object;)V
    .registers 12

    const-string v0, "FoTokCamera"

    const/4 v1, 0x0

    invoke-static {v1}, Ldev/fotok/bridge/FoTokNativeCamera;->plan(Ldev/fotok/bridge/FoTokCameraActivity$Mode;)V

    :try_start_6
    invoke-static {p0}, Ldev/fotok/bridge/FoTokRecordingQuality;->select(Ljava/lang/Object;)Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    move-result-object v1

    if-nez v1, :cond_d

    return-void

    :cond_d
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "mPreviewSize"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    iget-object v4, v1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->size:Landroid/util/Size;

    const/4 v5, 0x0

    invoke-static {p0, v3, v4, v5}, Ldev/fotok/bridge/FoTokRecordingQuality;->size(Ljava/lang/Object;Ljava/lang/reflect/Field;Landroid/util/Size;Z)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_21

    return-void

    :cond_21
    iget-object v6, v1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->range:Landroid/util/Range;

    invoke-virtual {v6}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    const-string v7, "mFps"

    invoke-virtual {v2, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    const-string v8, "mFpsMaxLimit"

    invoke-virtual {v2, v8}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v8

    const-string v9, "mFpsRange"

    invoke-virtual {v2, v9}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v9

    const-string v10, "mEnableRecord60Fps"

    invoke-virtual {v2, v10}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v3, p0, v4}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v7, p0, v6}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    invoke-virtual {v8, p0, v6}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    filled-new-array {v6, v6}, [I

    move-result-object v3

    invoke-virtual {v9, p0, v3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v3, 0x3c

    if-ne v6, v3, :cond_5a

    const/4 v5, 0x1

    :cond_5a
    invoke-virtual {v2, p0, v5}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V

    invoke-static {v1}, Ldev/fotok/bridge/FoTokNativeCamera;->plan(Ldev/fotok/bridge/FoTokCameraActivity$Mode;)V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Camera requested "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_76
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_6 .. :try_end_76} :catch_7b
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_6 .. :try_end_76} :catch_79
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_76} :catch_77

    goto :goto_81

    :catch_77
    move-exception p0

    goto :goto_7c

    :catch_79
    move-exception p0

    goto :goto_7c

    :catch_7b
    move-exception p0

    :goto_7c
    const-string v1, "Cannot select capture quality"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_81
    return-void
.end method

.method public static commitEncoder(Ljava/lang/Object;)V
    .registers 3

    invoke-static {}, Ldev/fotok/bridge/FoTokNativeCamera;->current()Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    move-result-object v0

    if-eqz v0, :cond_1a

    invoke-static {}, Ldev/fotok/bridge/FoTokAbOverrides;->camera2Enabled()Z

    move-result v1

    if-nez v1, :cond_d

    goto :goto_1a

    :cond_d
    :try_start_d
    invoke-static {v0, p0}, Ldev/fotok/bridge/FoTokRecordingQuality;->encode(Ldev/fotok/bridge/FoTokCameraActivity$Mode;Ljava/lang/Object;)V
    :try_end_10
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_d .. :try_end_10} :catch_11
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_10} :catch_11

    goto :goto_19

    :catch_11
    move-exception p0

    const-string v0, "FoTokCamera"

    const-string v1, "Cannot configure native encoder"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_19
    return-void

    :cond_1a
    :goto_1a
    return-void
.end method

.method private static configureExport(Ljava/lang/Object;Landroid/util/Size;II)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "outputSize"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {p0, v1, p1, v2}, Ldev/fotok/bridge/FoTokRecordingQuality;->size(Ljava/lang/Object;Ljava/lang/reflect/Field;Landroid/util/Size;Z)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_12

    return-void

    :cond_12
    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "width"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    const-string v5, "height"

    invoke-virtual {v3, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, p1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v6

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v7

    if-lt v6, v7, :cond_3a

    invoke-virtual {v3, p1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v6

    invoke-virtual {v3, v5}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v7

    if-ge v6, v7, :cond_3b

    :cond_3a
    move-object p1, v5

    :cond_3b
    const-string v6, "encodeStandard"

    invoke-virtual {v0, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    invoke-virtual {v6, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v6

    if-eqz v6, :cond_4a

    if-eq v6, v2, :cond_4a

    return-void

    :cond_4a
    if-nez v6, :cond_4f

    const-string v6, "video/avc"

    goto :goto_51

    :cond_4f
    const-string v6, "video/hevc"

    :goto_51
    new-instance v7, Landroid/util/Size;

    invoke-virtual {v4, p1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v8

    invoke-virtual {v3, p1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/util/Size;-><init>(II)V

    invoke-static {v6, v7, p2}, Ldev/fotok/bridge/FoTokRecordingQuality;->videoEncoder(Ljava/lang/String;Landroid/util/Size;I)Landroid/media/MediaCodecInfo$VideoCapabilities;

    move-result-object v8

    if-nez v8, :cond_79

    if-eq p1, v5, :cond_79

    nop

    new-instance v7, Landroid/util/Size;

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {v3, v5}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v3

    invoke-direct {v7, p1, v3}, Landroid/util/Size;-><init>(II)V

    invoke-static {v6, v7, p2}, Ldev/fotok/bridge/FoTokRecordingQuality;->videoEncoder(Ljava/lang/String;Landroid/util/Size;I)Landroid/media/MediaCodecInfo$VideoCapabilities;

    move-result-object v8

    goto :goto_7a

    :cond_79
    move-object v5, p1

    :goto_7a
    if-nez v8, :cond_7d

    return-void

    :cond_7d
    const-string p1, "bps"

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const-string v3, "HwBps"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    const-string v4, "frameRate"

    invoke-virtual {v0, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    new-array v6, v2, [Ljava/lang/Class;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x0

    aput-object v9, v6, v10

    const-string v9, "setFps"

    invoke-virtual {v0, v9, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    new-array v11, v2, [Ljava/lang/Object;

    aput-object v9, v11, v10

    invoke-virtual {v6, p0, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v4, p0, p2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    invoke-virtual {v1, p0, v5}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    if-lez p3, :cond_e0

    invoke-virtual {v8}, Landroid/media/MediaCodecInfo$VideoCapabilities;->getBitrateRange()Landroid/util/Range;

    move-result-object v1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {v1, p3}, Landroid/util/Range;->clamp(Ljava/lang/Comparable;)Ljava/lang/Comparable;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    invoke-static {p3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {p1, p0, v1}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p1

    invoke-static {p3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v3, p0, p1}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    const-string p1, "ignoreJsonBitrate"

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    invoke-virtual {p1, p0, v2}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V

    :cond_e0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Video export requested "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " at "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " FPS"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "FoTokCamera"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static encode(Ldev/fotok/bridge/FoTokCameraActivity$Mode;Ljava/lang/Object;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "enableHdr10BitEncode"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    return-void

    :cond_14
    const-string v1, "outputSize"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    iget-object v2, p0, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->size:Landroid/util/Size;

    const/4 v3, 0x1

    invoke-static {p1, v1, v2, v3}, Ldev/fotok/bridge/FoTokRecordingQuality;->size(Ljava/lang/Object;Ljava/lang/reflect/Field;Landroid/util/Size;Z)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_24

    return-void

    :cond_24
    const-string v4, "fps"

    invoke-virtual {v0, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    const-string v5, "frameRate"

    invoke-virtual {v0, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    const-string v6, "bps"

    invoke-virtual {v0, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    const-string v7, "HwBps"

    invoke-virtual {v0, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    const-string v8, "encodeStandard"

    invoke-virtual {v0, v8}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v8

    invoke-virtual {v1, p1, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v1, p0, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->range:Landroid/util/Range;

    invoke-virtual {v1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v4, p1, v1}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    iget-object v1, p0, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->range:Landroid/util/Range;

    invoke-virtual {v1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v5, p1, v1}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    iget v1, p0, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->bitrate:I

    invoke-virtual {v6, p1, v1}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    iget v1, p0, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->bitrate:I

    invoke-virtual {v7, p1, v1}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    const-string v1, "ignoreJsonBitrate"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p1, v3}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V

    const-string v1, "publishFps"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    iget v0, p0, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->codec:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_86

    const/4 v3, 0x0

    :cond_86
    invoke-virtual {v8, p1, v3}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Recorder requested "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "FoTokCamera"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static declared-synchronized modes(Landroid/hardware/camera2/CameraManager;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/camera2/CameraManager;",
            ")",
            "Ljava/util/List<",
            "Ldev/fotok/bridge/FoTokCameraActivity$Mode;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/hardware/camera2/CameraAccessException;
        }
    .end annotation

    const-class v0, Ldev/fotok/bridge/FoTokRecordingQuality;

    monitor-enter v0

    :try_start_3
    sget-object v1, Ldev/fotok/bridge/FoTokRecordingQuality;->modes:Ljava/util/List;

    if-eqz v1, :cond_b

    sget-object p0, Ldev/fotok/bridge/FoTokRecordingQuality;->modes:Ljava/util/List;
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_bf

    monitor-exit v0

    return-object p0

    :cond_b
    :try_start_b
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p0}, Ldev/fotok/bridge/FoTokCameraActivity;->supportedModes(Landroid/hardware/camera2/CameraManager;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_18
    :goto_18
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    iget-object v4, v3, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->range:Landroid/util/Range;

    invoke-virtual {v4}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    iget-object v5, v3, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->range:Landroid/util/Range;

    invoke-virtual {v5}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_18

    iget-object v4, v3, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->size:Landroid/util/Size;

    invoke-virtual {v4}, Landroid/util/Size;->getWidth()I

    move-result v4

    mul-int/lit8 v4, v4, 0x9

    iget-object v5, v3, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->size:Landroid/util/Size;

    invoke-virtual {v5}, Landroid/util/Size;->getHeight()I

    move-result v5

    mul-int/lit8 v5, v5, 0x10

    if-eq v4, v5, :cond_4b

    goto :goto_18

    :cond_4b
    iget-boolean v4, v3, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->highSpeed:Z

    if-eqz v4, :cond_6d

    iget-object v4, v3, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->range:Landroid/util/Range;

    invoke-virtual {v4}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/16 v5, 0x78

    if-ne v4, v5, :cond_18

    iget-object v4, v3, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->size:Landroid/util/Size;

    invoke-virtual {v4}, Landroid/util/Size;->getWidth()I

    move-result v4

    const/16 v5, 0x780

    if-lt v4, v5, :cond_18

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_18

    :cond_6d
    iget-object v4, v3, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->id:Ljava/lang/String;

    invoke-virtual {p0, v4}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v4

    sget-object v5, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v4, v5}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/hardware/camera2/params/StreamConfigurationMap;

    if-eqz v4, :cond_18

    const-class v5, Landroid/graphics/SurfaceTexture;

    invoke-virtual {v4, v5}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(Ljava/lang/Class;)[Landroid/util/Size;

    move-result-object v5

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    iget-object v6, v3, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->size:Landroid/util/Size;

    invoke-interface {v5, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_90

    goto :goto_18

    :cond_90
    const-class v5, Landroid/graphics/SurfaceTexture;

    iget-object v6, v3, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->size:Landroid/util/Size;

    invoke-virtual {v4, v5, v6}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputMinFrameDuration(Ljava/lang/Class;Landroid/util/Size;)J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-lez v6, :cond_b3

    iget-object v6, v3, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->range:Landroid/util/Range;

    invoke-virtual {v6}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static {v4, v5, v6}, Ldev/fotok/bridge/FoTokCameraActivity;->supportsRate(JI)Z

    move-result v4

    if-eqz v4, :cond_b3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_b3
    goto/16 :goto_18

    :cond_b5
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_bd

    sput-object v1, Ldev/fotok/bridge/FoTokRecordingQuality;->modes:Ljava/util/List;
    :try_end_bd
    .catchall {:try_start_b .. :try_end_bd} :catchall_bf

    :cond_bd
    monitor-exit v0

    return-object v1

    :catchall_bf
    move-exception p0

    :try_start_c0
    monitor-exit v0
    :try_end_c1
    .catchall {:try_start_c0 .. :try_end_c1} :catchall_bf

    throw p0
.end method

.method private static read(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static render(Ljava/lang/Object;Ljava/lang/String;Landroid/util/Size;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p0, p1, p2, v0}, Ldev/fotok/bridge/FoTokRecordingQuality;->size(Ljava/lang/Object;Ljava/lang/reflect/Field;Landroid/util/Size;Z)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_12

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_12
    return-void
.end method

.method private static select(Ljava/lang/Object;)Ldev/fotok/bridge/FoTokCameraActivity$Mode;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;,
            Landroid/hardware/camera2/CameraAccessException;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_ef

    invoke-static {}, Ldev/fotok/bridge/FoTokAbOverrides;->camera2Enabled()Z

    move-result v1

    if-nez v1, :cond_b

    goto/16 :goto_ef

    :cond_b
    invoke-static {}, Ldev/fotok/bridge/FoTokLanguage;->context()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_12

    return-object v0

    :cond_12
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "mCameraMode"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Enum;

    if-eqz v3, :cond_ee

    invoke-virtual {v3}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v3

    const-string v4, "VIDEO_MODE"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_32

    goto/16 :goto_ee

    :cond_32
    const-string v3, "mEnableHDR10BitRecord"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_ed

    const-string v3, "mbDualCameraExpansionScheme"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4c

    goto/16 :goto_ed

    :cond_4c
    const-string v3, "mFps"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v3

    const-string v4, "mCameraFacing"

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Enum;

    if-nez v4, :cond_65

    return-object v0

    :cond_65
    const-string v5, "mStrCameraHardwareID"

    invoke-virtual {v2, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    nop

    const-string v6, "mPreferOpenCameraByCameraId"

    invoke-virtual {v2, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_90

    if-eqz v5, :cond_90

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_90

    const-string p0, "-1"

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_90

    const/4 p0, 0x1

    goto :goto_91

    :cond_90
    const/4 p0, 0x0

    :goto_91
    invoke-virtual {v4}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v2

    const-string v6, "FACING_FRONT"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez p0, :cond_ac

    if-nez v2, :cond_ac

    invoke-virtual {v4}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v4

    const-string v6, "FACING_BACK"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_ac

    return-object v0

    :cond_ac
    const-string v4, "camera"

    invoke-virtual {v1, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/CameraManager;

    invoke-static {v1}, Ldev/fotok/bridge/FoTokRecordingQuality;->modes(Landroid/hardware/camera2/CameraManager;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_bc
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_ec

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    const/16 v6, 0x3c

    if-le v3, v6, :cond_db

    iget-object v6, v4, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->range:Landroid/util/Range;

    invoke-virtual {v6}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-eq v3, v6, :cond_db

    goto :goto_bc

    :cond_db
    if-eqz p0, :cond_e6

    iget-object v6, v4, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->id:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_eb

    goto :goto_ea

    :cond_e6
    iget-boolean v6, v4, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->front:Z

    if-ne v6, v2, :cond_eb

    :goto_ea
    return-object v4

    :cond_eb
    goto :goto_bc

    :cond_ec
    return-object v0

    :cond_ed
    :goto_ed
    return-object v0

    :cond_ee
    :goto_ee
    return-object v0

    :cond_ef
    :goto_ef
    return-object v0
.end method

.method private static size(Ljava/lang/Object;Ljava/lang/reflect/Field;Landroid/util/Size;Z)Ljava/lang/Object;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_c

    return-object p1

    :cond_c
    const-string v1, "width"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    const-string v2, "height"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0

    if-lez v1, :cond_84

    if-gtz p0, :cond_25

    goto :goto_84

    :cond_25
    invoke-virtual {p2}, Landroid/util/Size;->getWidth()I

    move-result v2

    invoke-virtual {p2}, Landroid/util/Size;->getHeight()I

    move-result p2

    const/4 v3, 0x2

    if-eqz p3, :cond_59

    int-to-double v4, v2

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p3

    int-to-double v6, p3

    div-double/2addr v4, v6

    int-to-double p2, p2

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-double v6, v2

    div-double/2addr p2, v6

    invoke-static {v4, v5, p2, p3}, Ljava/lang/Math;->min(DD)D

    move-result-wide p2

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-double v4, v2

    mul-double/2addr v4, p2

    double-to-int v2, v4

    and-int/lit8 v2, v2, -0x2

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result v4

    int-to-double v4, v4

    mul-double/2addr v4, p2

    double-to-int p2, v4

    and-int/lit8 p2, p2, -0x2

    if-lt v2, v3, :cond_58

    if-ge p2, v3, :cond_59

    :cond_58
    return-object p1

    :cond_59
    new-array p1, v3, [Ljava/lang/Class;

    sget-object p3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object p3, p1, v4

    sget-object p3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x1

    aput-object p3, p1, v5

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    if-ge v1, p0, :cond_6d

    move p3, p2

    goto :goto_6e

    :cond_6d
    move p3, v2

    :goto_6e
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    if-ge v1, p0, :cond_75

    move p2, v2

    :cond_75
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    new-array p2, v3, [Ljava/lang/Object;

    aput-object p3, p2, v4

    aput-object p0, p2, v5

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_84
    :goto_84
    return-object p1
.end method

.method public static story(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v0, :cond_101

    if-eqz v1, :cond_101

    invoke-static {}, Ldev/fotok/bridge/FoTokAbOverrides;->camera2Enabled()Z

    move-result v2

    if-nez v2, :cond_10

    goto/16 :goto_101

    :cond_10
    :try_start_10
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "enableHdr10BitEncode"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_21

    return-void

    :cond_21
    const-string v3, "getPreviewInfo"

    invoke-static {v0, v3}, Ldev/fotok/bridge/FoTokRecordingQuality;->read(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2a

    return-void

    :cond_2a
    const-string v3, "getVideoList"

    invoke-static {v0, v3}, Ldev/fotok/bridge/FoTokRecordingQuality;->read(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_f7

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3c

    goto/16 :goto_f7

    :cond_3c
    nop

    nop

    nop

    nop

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    move v7, v6

    :goto_48
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_db

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    const-string v9, "isImage"

    invoke-static {v8, v9}, Ldev/fotok/bridge/FoTokRecordingQuality;->read(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    if-eqz v9, :cond_61

    goto :goto_48

    :cond_61
    const-string v9, "getVideoCutInfo"

    invoke-static {v8, v9}, Ldev/fotok/bridge/FoTokRecordingQuality;->read(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_7c

    const-string v10, "getSpeed"

    invoke-static {v9, v10}, Ldev/fotok/bridge/FoTokRecordingQuality;->read(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Float;

    invoke-virtual {v9}, Ljava/lang/Float;->floatValue()F

    move-result v9

    const/high16 v10, 0x3f800000    # 1.0f

    cmpl-float v9, v9, v10

    if-eqz v9, :cond_7c

    return-void

    :cond_7c
    const-string v9, "getVideoFileInfo"

    invoke-static {v8, v9}, Ldev/fotok/bridge/FoTokRecordingQuality;->read(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    if-nez v8, :cond_85

    return-void

    :cond_85
    const-string v9, "getWidth"

    invoke-static {v8, v9}, Ldev/fotok/bridge/FoTokRecordingQuality;->read(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    const-string v10, "getHeight"

    invoke-static {v8, v10}, Ldev/fotok/bridge/FoTokRecordingQuality;->read(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    const-string v11, "getFps"

    invoke-static {v8, v11}, Ldev/fotok/bridge/FoTokRecordingQuality;->read(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    if-lez v9, :cond_da

    if-lez v10, :cond_da

    if-gtz v11, :cond_b0

    goto :goto_da

    :cond_b0
    int-to-long v12, v9

    int-to-long v14, v10

    mul-long/2addr v12, v14

    int-to-long v14, v5

    move-wide/from16 v16, v12

    int-to-long v12, v6

    mul-long/2addr v14, v12

    cmp-long v12, v16, v14

    if-lez v12, :cond_c4

    invoke-static {v9, v10}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v6

    :cond_c4
    invoke-static {v4, v11}, Ljava/lang/Math;->max(II)I

    move-result v4

    const-string v9, "getBitrate"

    invoke-static {v8, v9}, Ldev/fotok/bridge/FoTokRecordingQuality;->read(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    goto/16 :goto_48

    :cond_da
    :goto_da
    return-void

    :cond_db
    if-nez v4, :cond_de

    return-void

    :cond_de
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_ee

    const-string v0, "enableRemuxVideo"

    invoke-virtual {v2, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v1, v3}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V

    :cond_ee
    new-instance v0, Landroid/util/Size;

    invoke-direct {v0, v5, v6}, Landroid/util/Size;-><init>(II)V

    invoke-static {v1, v0, v4, v7}, Ldev/fotok/bridge/FoTokRecordingQuality;->configureExport(Ljava/lang/Object;Landroid/util/Size;II)V
    :try_end_f6
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_10 .. :try_end_f6} :catch_f8
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_f6} :catch_f8

    goto :goto_100

    :cond_f7
    :goto_f7
    return-void

    :catch_f8
    move-exception v0

    const-string v1, "FoTokCamera"

    const-string v2, "Cannot preserve export quality"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_100
    return-void

    :cond_101
    :goto_101
    return-void
.end method

.method public static update(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 8

    :try_start_0
    invoke-static {p0}, Ldev/fotok/bridge/FoTokRecordingQuality;->cameraSettings(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokRecordingQuality;->select(Ljava/lang/Object;)Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    move-result-object v0

    if-eqz v0, :cond_42

    invoke-static {v0, p1}, Ldev/fotok/bridge/FoTokRecordingQuality;->encode(Ldev/fotok/bridge/FoTokCameraActivity$Mode;Ljava/lang/Object;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    :goto_17
    if-ge v2, v1, :cond_42

    aget-object v3, p1, v2

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "com.ss.android.vesdk.VEPreviewSettings"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3f

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_3f

    const-string v4, "mRenderSize"

    iget-object v5, v0, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->size:Landroid/util/Size;

    invoke-static {v3, v4, v5}, Ldev/fotok/bridge/FoTokRecordingQuality;->render(Ljava/lang/Object;Ljava/lang/String;Landroid/util/Size;)V

    const-string v4, "mCanvasSize"

    iget-object v5, v0, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->size:Landroid/util/Size;

    invoke-static {v3, v4, v5}, Ldev/fotok/bridge/FoTokRecordingQuality;->render(Ljava/lang/Object;Ljava/lang/String;Landroid/util/Size;)V
    :try_end_3f
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_3f} :catch_43
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_3f} :catch_43
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3f} :catch_43

    :cond_3f
    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    :cond_42
    goto :goto_4b

    :catch_43
    move-exception p0

    const-string p1, "FoTokCamera"

    const-string v0, "Cannot update recording quality"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_4b
    return-void
.end method

.method private static videoEncoder(Ljava/lang/String;Landroid/util/Size;I)Landroid/media/MediaCodecInfo$VideoCapabilities;
    .registers 13

    new-instance v0, Landroid/media/MediaCodecList;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/media/MediaCodecList;-><init>(I)V

    invoke-virtual {v0}, Landroid/media/MediaCodecList;->getCodecInfos()[Landroid/media/MediaCodecInfo;

    move-result-object v0

    array-length v2, v0

    move v3, v1

    :goto_c
    if-ge v3, v2, :cond_60

    aget-object v4, v0, v3

    invoke-virtual {v4}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    move-result v5

    if-eqz v5, :cond_5d

    invoke-virtual {v4}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_25

    goto :goto_5d

    :cond_25
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1d

    if-lt v5, v6, :cond_32

    invoke-virtual {v4}, Landroid/media/MediaCodecInfo;->isHardwareAccelerated()Z

    move-result v5

    if-nez v5, :cond_32

    goto :goto_5d

    :cond_32
    invoke-virtual {v4, p0}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    move-result-object v4

    invoke-virtual {v4}, Landroid/media/MediaCodecInfo$CodecCapabilities;->getVideoCapabilities()Landroid/media/MediaCodecInfo$VideoCapabilities;

    move-result-object v5

    if-eqz v5, :cond_5d

    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result v6

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result v7

    int-to-double v8, p2

    invoke-virtual {v5, v6, v7, v8, v9}, Landroid/media/MediaCodecInfo$VideoCapabilities;->areSizeAndRateSupported(IID)Z

    move-result v6

    if-nez v6, :cond_4c

    goto :goto_5d

    :cond_4c
    iget-object v4, v4, Landroid/media/MediaCodecInfo$CodecCapabilities;->colorFormats:[I

    array-length v6, v4

    move v7, v1

    :goto_50
    if-ge v7, v6, :cond_5d

    aget v8, v4, v7

    const v9, 0x7f000789

    if-ne v8, v9, :cond_5a

    return-object v5

    :cond_5a
    add-int/lit8 v7, v7, 0x1

    goto :goto_50

    :cond_5d
    :goto_5d
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    :cond_60
    const/4 p0, 0x0

    return-object p0
.end method
