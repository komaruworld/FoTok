.class public final Ldev/fotok/bridge/FoTokRecordingQuality;
.super Ljava/lang/Object;
.source "FoTokRecordingQuality.java"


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
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_e
    if-ge v3, v2, :cond_2a

    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "com.ss.android.vesdk.VECameraSettings"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_27

    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_27
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    :cond_2a
    return-object v0
.end method

.method public static capture(Ljava/lang/Object;)V
    .registers 10

    :try_start_0
    invoke-static {p0}, Ldev/fotok/bridge/FoTokRecordingQuality;->select(Ljava/lang/Object;)Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "mPreviewSize"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    iget-object v3, v0, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->size:Landroid/util/Size;

    const/4 v4, 0x0

    invoke-static {p0, v2, v3, v4}, Ldev/fotok/bridge/FoTokRecordingQuality;->size(Ljava/lang/Object;Ljava/lang/reflect/Field;Landroid/util/Size;Z)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_1b

    return-void

    :cond_1b
    iget-object v0, v0, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->range:Landroid/util/Range;

    invoke-virtual {v0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const-string v5, "mFps"

    invoke-virtual {v1, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    const-string v6, "mFpsMaxLimit"

    invoke-virtual {v1, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    const-string v7, "mFpsRange"

    invoke-virtual {v1, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    const-string v8, "mEnableRecord60Fps"

    invoke-virtual {v1, v8}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v5, p0, v0}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    invoke-virtual {v6, p0, v0}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    filled-new-array {v0, v0}, [I

    move-result-object v2

    invoke-virtual {v7, p0, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x3c

    if-ne v0, v2, :cond_54

    const/4 v4, 0x1

    :cond_54
    invoke-virtual {v1, p0, v4}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V
    :try_end_57
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_57} :catch_58
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_57} :catch_58
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_57} :catch_58

    goto :goto_60

    :catch_58
    move-exception p0

    const-string v0, "FoTokCamera"

    const-string v1, "Cannot select capture quality"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_60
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

    move-result-object v0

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

    iget v1, p0, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->codec:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_73

    const/4 v3, 0x0

    :cond_73
    invoke-virtual {v0, p1, v3}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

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
    .catchall {:try_start_3 .. :try_end_9} :catchall_8d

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

    if-eqz v3, :cond_83

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    iget-boolean v4, v3, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->highSpeed:Z

    if-nez v4, :cond_18

    iget-object v4, v3, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->range:Landroid/util/Range;

    invoke-virtual {v4}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/16 v5, 0x3c

    if-le v4, v5, :cond_39

    goto :goto_18

    :cond_39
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

    if-nez v5, :cond_5c

    goto :goto_18

    :cond_5c
    const-class v5, Landroid/graphics/SurfaceTexture;

    iget-object v6, v3, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->size:Landroid/util/Size;

    invoke-virtual {v4, v5, v6}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputMinFrameDuration(Ljava/lang/Class;Landroid/util/Size;)J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-lez v6, :cond_82

    iget-object v6, v3, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->range:Landroid/util/Range;

    invoke-virtual {v6}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    int-to-long v6, v6

    mul-long/2addr v4, v6

    const-wide/32 v6, 0x3c336080

    cmp-long v4, v4, v6

    if-gtz v4, :cond_82

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_82
    goto :goto_18

    :cond_83
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_8b

    sput-object v1, Ldev/fotok/bridge/FoTokRecordingQuality;->modes:Ljava/util/List;
    :try_end_8b
    .catchall {:try_start_b .. :try_end_8b} :catchall_8d

    :cond_8b
    monitor-exit v0

    return-object v1

    :catchall_8d
    move-exception p0

    :try_start_8e
    monitor-exit v0
    :try_end_8f
    .catchall {:try_start_8e .. :try_end_8f} :catchall_8d

    throw p0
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
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;,
            Landroid/hardware/camera2/CameraAccessException;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_e0

    invoke-static {}, Ldev/fotok/bridge/FoTokAbOverrides;->camera2Enabled()Z

    move-result v1

    if-nez v1, :cond_b

    goto/16 :goto_e0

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

    if-eqz v3, :cond_df

    invoke-virtual {v3}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v3

    const-string v4, "VIDEO_MODE"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_32

    goto/16 :goto_df

    :cond_32
    const-string v3, "mEnableHDR10BitRecord"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_de

    const-string v3, "mbDualCameraExpansionScheme"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_de

    const-string v3, "mFps"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v3

    const/16 v4, 0x3c

    if-le v3, v4, :cond_5a

    goto/16 :goto_de

    :cond_5a
    const-string v3, "mCameraFacing"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Enum;

    if-nez v3, :cond_69

    return-object v0

    :cond_69
    const-string v4, "mStrCameraHardwareID"

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    nop

    const-string v5, "mPreferOpenCameraByCameraId"

    invoke-virtual {v2, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_94

    if-eqz v4, :cond_94

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_94

    const-string p0, "-1"

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_94

    const/4 p0, 0x1

    goto :goto_95

    :cond_94
    const/4 p0, 0x0

    :goto_95
    invoke-virtual {v3}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v2

    const-string v5, "FACING_FRONT"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez p0, :cond_b0

    if-nez v2, :cond_b0

    invoke-virtual {v3}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v3

    const-string v5, "FACING_BACK"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b0

    return-object v0

    :cond_b0
    const-string v3, "camera"

    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/CameraManager;

    invoke-static {v1}, Ldev/fotok/bridge/FoTokRecordingQuality;->modes(Landroid/hardware/camera2/CameraManager;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_c0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_dd

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    if-eqz p0, :cond_d7

    iget-object v5, v3, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->id:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_dc

    goto :goto_db

    :cond_d7
    iget-boolean v5, v3, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->front:Z

    if-ne v5, v2, :cond_dc

    :goto_db
    return-object v3

    :cond_dc
    goto :goto_c0

    :cond_dd
    return-object v0

    :cond_de
    :goto_de
    return-object v0

    :cond_df
    :goto_df
    return-object v0

    :cond_e0
    :goto_e0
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

    if-lez v1, :cond_82

    if-gtz p0, :cond_25

    goto :goto_82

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

    const/4 v5, 0x1

    aput-object p3, p1, v5

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    if-ge v1, p0, :cond_6b

    move p3, p2

    goto :goto_6c

    :cond_6b
    move p3, v2

    :goto_6c
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    if-ge v1, p0, :cond_73

    move p2, v2

    :cond_73
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    new-array p2, v3, [Ljava/lang/Object;

    aput-object p3, p2, v4

    aput-object p0, p2, v5

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_82
    :goto_82
    return-object p1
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
