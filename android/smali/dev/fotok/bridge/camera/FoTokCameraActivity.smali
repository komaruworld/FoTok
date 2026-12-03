.class public final Ldev/fotok/bridge/FoTokCameraActivity;
.super Landroid/app/Activity;
.source "FoTokCameraActivity.java"
.implements Landroid/view/TextureView$SurfaceTextureListener;
.implements Landroid/widget/AdapterView$OnItemSelectedListener;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/media/MediaRecorder$OnErrorListener;
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/fotok/bridge/FoTokCameraActivity$Mode;
    }
.end annotation


.field private active:Z

.field private device:Landroid/hardware/camera2/CameraDevice;

.field private generation:I

.field private manager:Landroid/hardware/camera2/CameraManager;

.field private final modes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/fotok/bridge/FoTokCameraActivity$Mode;",
            ">;"
        }
    .end annotation
.end field

.field private output:Landroid/os/ParcelFileDescriptor;

.field private preview:Landroid/view/TextureView;

.field private record:Landroid/widget/Button;

.field private recorder:Landroid/media/MediaRecorder;

.field private recording:Z

.field private selector:Landroid/widget/Spinner;

.field private session:Landroid/hardware/camera2/CameraCaptureSession;

.field private sessionGeneration:I

.field private status:Landroid/widget/TextView;

.field private surface:Landroid/view/Surface;

.field private video:Landroid/net/Uri;


.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->modes:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Ldev/fotok/bridge/FoTokCameraActivity;)I
    .registers 1

    iget p0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->generation:I

    return p0
.end method

.method static synthetic access$102(Ldev/fotok/bridge/FoTokCameraActivity;Landroid/hardware/camera2/CameraDevice;)Landroid/hardware/camera2/CameraDevice;
    .registers 2

    iput-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->device:Landroid/hardware/camera2/CameraDevice;

    return-object p1
.end method

.method static synthetic access$200(Ldev/fotok/bridge/FoTokCameraActivity;Ldev/fotok/bridge/FoTokCameraActivity$Mode;Z)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/fotok/bridge/FoTokCameraActivity;->configure(Ldev/fotok/bridge/FoTokCameraActivity$Mode;Z)V

    return-void
.end method

.method static synthetic access$300(Ldev/fotok/bridge/FoTokCameraActivity;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/fotok/bridge/FoTokCameraActivity;->fail(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Ldev/fotok/bridge/FoTokCameraActivity;)I
    .registers 1

    iget p0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->sessionGeneration:I

    return p0
.end method

.method static synthetic access$502(Ldev/fotok/bridge/FoTokCameraActivity;Landroid/hardware/camera2/CameraCaptureSession;)Landroid/hardware/camera2/CameraCaptureSession;
    .registers 2

    iput-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->session:Landroid/hardware/camera2/CameraCaptureSession;

    return-object p1
.end method

.method static synthetic access$600(Ldev/fotok/bridge/FoTokCameraActivity;)Landroid/media/MediaRecorder;
    .registers 1

    iget-object p0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    return-object p0
.end method

.method static synthetic access$702(Ldev/fotok/bridge/FoTokCameraActivity;Z)Z
    .registers 2

    iput-boolean p1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recording:Z

    return p1
.end method

.method static synthetic access$800(Ldev/fotok/bridge/FoTokCameraActivity;)Landroid/widget/Button;
    .registers 1

    iget-object p0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->record:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$900(Ldev/fotok/bridge/FoTokCameraActivity;)Landroid/widget/TextView;
    .registers 1

    iget-object p0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->status:Landroid/widget/TextView;

    return-object p0
.end method

.method private static addMode(Ljava/util/List;[Landroid/media/MediaCodecInfo;Ljava/lang/String;ZILandroid/util/Size;Landroid/util/Size;Landroid/util/Range;Z)V
    .registers 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/fotok/bridge/FoTokCameraActivity$Mode;",
            ">;[",
            "Landroid/media/MediaCodecInfo;",
            "Ljava/lang/String;",
            "ZI",
            "Landroid/util/Size;",
            "Landroid/util/Size;",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    move-object/from16 v0, p1

    invoke-virtual/range {p7 .. p7}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v2, 0x18

    if-lt v1, v2, :cond_df

    const/16 v2, 0xf0

    if-gt v1, v2, :cond_df

    invoke-virtual/range {p7 .. p7}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eq v2, v1, :cond_22

    goto/16 :goto_df

    :cond_22
    const-string v2, "video/hevc"

    const-string v3, "video/avc"

    filled-new-array {v3, v2}, [Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    move v5, v4

    :goto_2c
    const/4 v6, 0x2

    if-ge v5, v6, :cond_de

    aget-object v7, v2, v5

    array-length v8, v0

    move v9, v4

    :goto_33
    if-ge v9, v8, :cond_d8

    aget-object v10, v0, v9

    invoke-virtual {v10}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    move-result v11

    if-eqz v11, :cond_d2

    invoke-virtual {v10}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    invoke-interface {v11, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_4f

    move-object/from16 v10, p0

    goto/16 :goto_d4

    :cond_4f
    if-nez p8, :cond_59

    invoke-virtual/range {p5 .. p5}, Landroid/util/Size;->getWidth()I

    move-result v11

    const/16 v12, 0x780

    if-le v11, v12, :cond_69

    :cond_59
    sget v11, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v12, 0x1d

    if-lt v11, v12, :cond_69

    invoke-virtual {v10}, Landroid/media/MediaCodecInfo;->isHardwareAccelerated()Z

    move-result v11

    if-nez v11, :cond_69

    move-object/from16 v10, p0

    goto/16 :goto_d4

    :cond_69
    nop

    invoke-virtual {v10, v7}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    move-result-object v10

    invoke-virtual {v10}, Landroid/media/MediaCodecInfo$CodecCapabilities;->getVideoCapabilities()Landroid/media/MediaCodecInfo$VideoCapabilities;

    move-result-object v10

    if-eqz v10, :cond_cf

    invoke-virtual/range {p5 .. p5}, Landroid/util/Size;->getWidth()I

    move-result v11

    invoke-virtual/range {p5 .. p5}, Landroid/util/Size;->getHeight()I

    move-result v12

    int-to-double v13, v1

    invoke-virtual {v10, v11, v12, v13, v14}, Landroid/media/MediaCodecInfo$VideoCapabilities;->areSizeAndRateSupported(IID)Z

    move-result v11

    if-nez v11, :cond_86

    move-object/from16 v10, p0

    goto :goto_d4

    :cond_86
    nop

    invoke-virtual {v10}, Landroid/media/MediaCodecInfo$VideoCapabilities;->getBitrateRange()Landroid/util/Range;

    move-result-object v0

    invoke-virtual/range {p5 .. p5}, Landroid/util/Size;->getWidth()I

    move-result v2

    int-to-long v4, v2

    invoke-virtual/range {p5 .. p5}, Landroid/util/Size;->getHeight()I

    move-result v2

    int-to-long v8, v2

    mul-long/2addr v4, v8

    int-to-long v1, v1

    mul-long/2addr v4, v1

    const-wide/16 v1, 0x7

    div-long/2addr v4, v1

    long-to-int v1, v4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/Range;->clamp(Ljava/lang/Comparable;)Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v17

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b3

    move/from16 v16, v6

    goto :goto_b6

    :cond_b3
    const/4 v6, 0x5

    move/from16 v16, v6

    :goto_b6
    new-instance v8, Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    move-object/from16 v9, p2

    move/from16 v10, p3

    move/from16 v11, p4

    move-object/from16 v12, p5

    move-object/from16 v13, p6

    move-object/from16 v14, p7

    move/from16 v15, p8

    invoke-direct/range {v8 .. v17}, Ldev/fotok/bridge/FoTokCameraActivity$Mode;-><init>(Ljava/lang/String;ZILandroid/util/Size;Landroid/util/Size;Landroid/util/Range;ZII)V

    move-object/from16 v10, p0

    invoke-interface {v10, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :cond_cf
    move-object/from16 v10, p0

    goto :goto_d4

    :cond_d2
    move-object/from16 v10, p0

    :goto_d4
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_33

    :cond_d8
    move-object/from16 v10, p0

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_2c

    :cond_de
    return-void

    :cond_df
    :goto_df
    return-void
.end method

.method private closeCamera()V
    .registers 8

    iget v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->generation:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->generation:I

    iget v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->sessionGeneration:I

    add-int/2addr v0, v1

    iput v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->sessionGeneration:I

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->session:Landroid/hardware/camera2/CameraCaptureSession;

    const/4 v2, 0x0

    if-eqz v0, :cond_20

    :try_start_10
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->session:Landroid/hardware/camera2/CameraCaptureSession;

    invoke-virtual {v0}, Landroid/hardware/camera2/CameraCaptureSession;->stopRepeating()V
    :try_end_15
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_10 .. :try_end_15} :catch_18
    .catch Ljava/lang/IllegalStateException; {:try_start_10 .. :try_end_15} :catch_16

    goto :goto_19

    :catch_16
    move-exception v0

    goto :goto_19

    :catch_18
    move-exception v0

    :goto_19
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->session:Landroid/hardware/camera2/CameraCaptureSession;

    invoke-virtual {v0}, Landroid/hardware/camera2/CameraCaptureSession;->close()V

    iput-object v2, p0, Ldev/fotok/bridge/FoTokCameraActivity;->session:Landroid/hardware/camera2/CameraCaptureSession;

    :cond_20
    nop

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    const/4 v3, 0x0

    if-eqz v0, :cond_54

    :try_start_26
    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recording:Z

    if-eqz v0, :cond_31

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->stop()V
    :try_end_2f
    .catch Ljava/lang/RuntimeException; {:try_start_26 .. :try_end_2f} :catch_3c
    .catchall {:try_start_26 .. :try_end_2f} :catchall_3a

    move v0, v1

    goto :goto_32

    :cond_31
    move v0, v3

    :goto_32
    iget-object v4, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    invoke-virtual {v4}, Landroid/media/MediaRecorder;->release()V

    iput-object v2, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    goto :goto_55

    :catchall_3a
    move-exception v0

    goto :goto_4c

    :catch_3c
    move-exception v0

    :try_start_3d
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->status:Landroid/widget/TextView;

    const-string v4, "\u0417\u0430\u043f\u0438\u0441\u044c \u043f\u0440\u0435\u0440\u0432\u0430\u043d\u0430"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_44
    .catchall {:try_start_3d .. :try_end_44} :catchall_3a

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->release()V

    iput-object v2, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    goto :goto_54

    :goto_4c
    iget-object v1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    invoke-virtual {v1}, Landroid/media/MediaRecorder;->release()V

    iput-object v2, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    throw v0

    :cond_54
    :goto_54
    move v0, v3

    :goto_55
    iput-boolean v3, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recording:Z

    iget-object v4, p0, Ldev/fotok/bridge/FoTokCameraActivity;->device:Landroid/hardware/camera2/CameraDevice;

    if-eqz v4, :cond_62

    iget-object v4, p0, Ldev/fotok/bridge/FoTokCameraActivity;->device:Landroid/hardware/camera2/CameraDevice;

    invoke-virtual {v4}, Landroid/hardware/camera2/CameraDevice;->close()V

    iput-object v2, p0, Ldev/fotok/bridge/FoTokCameraActivity;->device:Landroid/hardware/camera2/CameraDevice;

    :cond_62
    iget-object v4, p0, Ldev/fotok/bridge/FoTokCameraActivity;->surface:Landroid/view/Surface;

    if-eqz v4, :cond_6d

    iget-object v4, p0, Ldev/fotok/bridge/FoTokCameraActivity;->surface:Landroid/view/Surface;

    invoke-virtual {v4}, Landroid/view/Surface;->release()V

    iput-object v2, p0, Ldev/fotok/bridge/FoTokCameraActivity;->surface:Landroid/view/Surface;

    :cond_6d
    iget-object v4, p0, Ldev/fotok/bridge/FoTokCameraActivity;->output:Landroid/os/ParcelFileDescriptor;

    if-eqz v4, :cond_7a

    :try_start_71
    iget-object v4, p0, Ldev/fotok/bridge/FoTokCameraActivity;->output:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v4}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_76
    .catch Ljava/io/IOException; {:try_start_71 .. :try_end_76} :catch_77

    goto :goto_78

    :catch_77
    move-exception v4

    :goto_78
    iput-object v2, p0, Ldev/fotok/bridge/FoTokCameraActivity;->output:Landroid/os/ParcelFileDescriptor;

    :cond_7a
    iget-object v4, p0, Ldev/fotok/bridge/FoTokCameraActivity;->video:Landroid/net/Uri;

    if-eqz v4, :cond_d4

    if-nez v0, :cond_8a

    :try_start_80
    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokCameraActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v4, p0, Ldev/fotok/bridge/FoTokCameraActivity;->video:Landroid/net/Uri;

    invoke-virtual {v0, v4, v2, v2}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_ae

    :cond_8a
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1d

    if-lt v0, v4, :cond_a7

    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v4, "is_pending"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokCameraActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    iget-object v5, p0, Ldev/fotok/bridge/FoTokCameraActivity;->video:Landroid/net/Uri;

    invoke-virtual {v4, v5, v0, v2, v2}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    :cond_a7
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->status:Landroid/widget/TextView;

    const-string v4, "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e \u0432 \u0433\u0430\u043b\u0435\u0440\u0435\u044e"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_ae
    .catch Ljava/lang/RuntimeException; {:try_start_80 .. :try_end_ae} :catch_b3
    .catchall {:try_start_80 .. :try_end_ae} :catchall_b1

    :goto_ae
    iput-object v2, p0, Ldev/fotok/bridge/FoTokCameraActivity;->video:Landroid/net/Uri;

    goto :goto_d4

    :catchall_b1
    move-exception v0

    goto :goto_d1

    :catch_b3
    move-exception v0

    :try_start_b4
    iget-object v4, p0, Ldev/fotok/bridge/FoTokCameraActivity;->status:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Ljava/lang/RuntimeException;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_d0
    .catchall {:try_start_b4 .. :try_end_d0} :catchall_b1

    goto :goto_ae

    :goto_d1
    iput-object v2, p0, Ldev/fotok/bridge/FoTokCameraActivity;->video:Landroid/net/Uri;

    throw v0

    :cond_d4
    :goto_d4
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->selector:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setEnabled(Z)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->record:Landroid/widget/Button;

    const-string v1, "\u0417\u0430\u043f\u0438\u0441\u044c"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->record:Landroid/widget/Button;

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method private configure(Ldev/fotok/bridge/FoTokCameraActivity$Mode;Z)V
    .registers 12

    iget v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->sessionGeneration:I

    const/4 v1, 0x1

    add-int/lit8 v4, v0, 0x1

    iput v4, p0, Ldev/fotok/bridge/FoTokCameraActivity;->sessionGeneration:I

    :try_start_7
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->session:Landroid/hardware/camera2/CameraCaptureSession;
    :try_end_9
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_7 .. :try_end_9} :catch_75
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_9} :catch_73

    const/4 v8, 0x0

    if-eqz v0, :cond_1a

    :try_start_c
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->session:Landroid/hardware/camera2/CameraCaptureSession;

    invoke-virtual {v0}, Landroid/hardware/camera2/CameraCaptureSession;->close()V

    iput-object v8, p0, Ldev/fotok/bridge/FoTokCameraActivity;->session:Landroid/hardware/camera2/CameraCaptureSession;
    :try_end_13
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_c .. :try_end_13} :catch_16
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_13} :catch_14

    goto :goto_1a

    :catch_14
    move-exception v0

    goto :goto_17

    :catch_16
    move-exception v0

    :goto_17
    move-object p1, v0

    move-object v3, p0

    goto :goto_78

    :cond_1a
    :goto_1a
    :try_start_1a
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, p0, Ldev/fotok/bridge/FoTokCameraActivity;->surface:Landroid/view/Surface;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_24
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_1a .. :try_end_24} :catch_75
    .catch Ljava/lang/RuntimeException; {:try_start_1a .. :try_end_24} :catch_73

    if-eqz p2, :cond_2f

    :try_start_26
    iget-object v2, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    invoke-virtual {v2}, Landroid/media/MediaRecorder;->getSurface()Landroid/view/Surface;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2f
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_26 .. :try_end_2f} :catch_16
    .catch Ljava/lang/RuntimeException; {:try_start_26 .. :try_end_2f} :catch_14

    :cond_2f
    :try_start_2f
    iget-object v2, p0, Ldev/fotok/bridge/FoTokCameraActivity;->device:Landroid/hardware/camera2/CameraDevice;

    if-eqz p2, :cond_34

    const/4 v1, 0x3

    :cond_34
    invoke-virtual {v2, v1}, Landroid/hardware/camera2/CameraDevice;->createCaptureRequest(I)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object v7

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2
    :try_end_40
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_2f .. :try_end_40} :catch_75
    .catch Ljava/lang/RuntimeException; {:try_start_2f .. :try_end_40} :catch_73

    if-eqz v2, :cond_4c

    :try_start_42
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/Surface;

    invoke-virtual {v7, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->addTarget(Landroid/view/Surface;)V

    goto :goto_3c

    :cond_4c
    if-eqz p2, :cond_55

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    iget-object v2, p1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->range:Landroid/util/Range;

    invoke-virtual {v7, v1, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    :try_end_55
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_42 .. :try_end_55} :catch_16
    .catch Ljava/lang/RuntimeException; {:try_start_42 .. :try_end_55} :catch_14

    :cond_55
    :try_start_55
    new-instance v2, Ldev/fotok/bridge/FoTokCameraActivity$2;
    :try_end_57
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_55 .. :try_end_57} :catch_75
    .catch Ljava/lang/RuntimeException; {:try_start_55 .. :try_end_57} :catch_73

    move-object v3, p0

    move-object v6, p1

    move v5, p2

    :try_start_5a
    invoke-direct/range {v2 .. v7}, Ldev/fotok/bridge/FoTokCameraActivity$2;-><init>(Ldev/fotok/bridge/FoTokCameraActivity;IZLdev/fotok/bridge/FoTokCameraActivity$Mode;Landroid/hardware/camera2/CaptureRequest$Builder;)V

    if-eqz v5, :cond_69

    iget-boolean p1, v6, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->highSpeed:Z

    if-eqz p1, :cond_69

    iget-object p1, v3, Ldev/fotok/bridge/FoTokCameraActivity;->device:Landroid/hardware/camera2/CameraDevice;

    invoke-virtual {p1, v0, v2, v8}, Landroid/hardware/camera2/CameraDevice;->createConstrainedHighSpeedCaptureSession(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V

    goto :goto_6e

    :cond_69
    iget-object p1, v3, Ldev/fotok/bridge/FoTokCameraActivity;->device:Landroid/hardware/camera2/CameraDevice;

    invoke-virtual {p1, v0, v2, v8}, Landroid/hardware/camera2/CameraDevice;->createCaptureSession(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V
    :try_end_6e
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_5a .. :try_end_6e} :catch_71
    .catch Ljava/lang/RuntimeException; {:try_start_5a .. :try_end_6e} :catch_6f

    :goto_6e
    goto :goto_7f

    :catch_6f
    move-exception v0

    goto :goto_77

    :catch_71
    move-exception v0

    goto :goto_77

    :catch_73
    move-exception v0

    goto :goto_76

    :catch_75
    move-exception v0

    :goto_76
    move-object v3, p0

    :goto_77
    move-object p1, v0

    :goto_78
    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ldev/fotok/bridge/FoTokCameraActivity;->fail(Ljava/lang/String;)V

    :goto_7f
    return-void
.end method

.method private fail(Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokCameraActivity;->closeCamera()V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->record:Landroid/widget/Button;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    iget-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->record:Landroid/widget/Button;

    const-string v0, "\u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u044c"

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private openPreview()V
    .registers 6

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokCameraActivity;->closeCamera()V

    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->active:Z

    if-eqz v0, :cond_9f

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->preview:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->isAvailable()Z

    move-result v0

    if-nez v0, :cond_11

    goto/16 :goto_9f

    :cond_11
    const-string v0, "android.permission.CAMERA"

    invoke-virtual {p0, v0}, Ldev/fotok/bridge/FoTokCameraActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_21

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->status:Landroid/widget/TextView;

    const-string v1, "\u0422\u0440\u0435\u0431\u0443\u0435\u0442\u0441\u044f \u0434\u043e\u0441\u0442\u0443\u043f \u043a \u043a\u0430\u043c\u0435\u0440\u0435"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_21
    :try_start_21
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->modes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_54

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->modes:Ljava/util/List;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->manager:Landroid/hardware/camera2/CameraManager;

    invoke-static {v1}, Ldev/fotok/bridge/FoTokCameraActivity;->supportedModes(Landroid/hardware/camera2/CameraManager;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->modes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_44

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->status:Landroid/widget/TextView;

    const-string v1, "\u041a\u0430\u043c\u0435\u0440\u0430 \u0438 \u0432\u0438\u0434\u0435\u043e\u043a\u043e\u0434\u0435\u0440 \u043d\u0435 \u043f\u0440\u0435\u0434\u043b\u043e\u0436\u0438\u043b\u0438 \u0441\u043e\u0432\u043c\u0435\u0441\u0442\u0438\u043c\u044b\u0439 \u0440\u0435\u0436\u0438\u043c"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_44
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->selector:Landroid/widget/Spinner;

    new-instance v1, Landroid/widget/ArrayAdapter;

    iget-object v2, p0, Ldev/fotok/bridge/FoTokCameraActivity;->modes:Ljava/util/List;

    const v3, 0x1090009

    invoke-direct {v1, p0, v3, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    return-void

    :cond_54
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->selector:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    if-nez v0, :cond_5f

    return-void

    :cond_5f
    iget v1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->generation:I

    iget-object v2, p0, Ldev/fotok/bridge/FoTokCameraActivity;->preview:Landroid/view/TextureView;

    invoke-virtual {v2}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v2

    iget-object v3, v0, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->previewSize:Landroid/util/Size;

    invoke-virtual {v3}, Landroid/util/Size;->getWidth()I

    move-result v3

    iget-object v4, v0, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->previewSize:Landroid/util/Size;

    invoke-virtual {v4}, Landroid/util/Size;->getHeight()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    new-instance v2, Landroid/view/Surface;

    iget-object v3, p0, Ldev/fotok/bridge/FoTokCameraActivity;->preview:Landroid/view/TextureView;

    invoke-virtual {v3}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v2, p0, Ldev/fotok/bridge/FoTokCameraActivity;->surface:Landroid/view/Surface;

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokCameraActivity;->sizePreview(Ldev/fotok/bridge/FoTokCameraActivity$Mode;)V

    iget-object v2, p0, Ldev/fotok/bridge/FoTokCameraActivity;->manager:Landroid/hardware/camera2/CameraManager;

    iget-object v3, v0, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->id:Ljava/lang/String;

    new-instance v4, Ldev/fotok/bridge/FoTokCameraActivity$1;

    invoke-direct {v4, p0, v1, v0}, Ldev/fotok/bridge/FoTokCameraActivity$1;-><init>(Ldev/fotok/bridge/FoTokCameraActivity;ILdev/fotok/bridge/FoTokCameraActivity$Mode;)V

    const/4 v0, 0x0

    invoke-virtual {v2, v3, v4, v0}, Landroid/hardware/camera2/CameraManager;->openCamera(Ljava/lang/String;Landroid/hardware/camera2/CameraDevice$StateCallback;Landroid/os/Handler;)V
    :try_end_93
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_21 .. :try_end_93} :catch_96
    .catch Ljava/lang/RuntimeException; {:try_start_21 .. :try_end_93} :catch_94

    goto :goto_9e

    :catch_94
    move-exception v0

    goto :goto_97

    :catch_96
    move-exception v0

    :goto_97
    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokCameraActivity;->fail(Ljava/lang/String;)V

    :goto_9e
    return-void

    :cond_9f
    :goto_9f
    return-void
.end method

.method private prepareRecorder(Ldev/fotok/bridge/FoTokCameraActivity$Mode;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FoTok-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".mp4"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "_display_name"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "mime_type"

    const-string v2, "video/mp4"

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    const/4 v3, 0x1

    if-lt v1, v2, :cond_58

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/FoTok"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "relative_path"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "is_pending"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    :cond_58
    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokCameraActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->video:Landroid/net/Uri;

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->video:Landroid/net/Uri;

    if-eqz v0, :cond_125

    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokCameraActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->video:Landroid/net/Uri;

    const-string v2, "rw"

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    iput-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->output:Landroid/os/ParcelFileDescriptor;

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->output:Landroid/os/ParcelFileDescriptor;

    if-eqz v0, :cond_11d

    new-instance v0, Landroid/media/MediaRecorder;

    invoke-direct {v0}, Landroid/media/MediaRecorder;-><init>()V

    iput-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    nop

    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, v0}, Ldev/fotok/bridge/FoTokCameraActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_8b

    goto :goto_8c

    :cond_8b
    const/4 v3, 0x0

    :goto_8c
    if-eqz v3, :cond_94

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioSource(I)V

    :cond_94
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setVideoSource(I)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setOutputFormat(I)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    iget v1, p1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->codec:I

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setVideoEncoder(I)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    iget-object v1, p1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->size:Landroid/util/Size;

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v1

    iget-object v2, p1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->size:Landroid/util/Size;

    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaRecorder;->setVideoSize(II)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    iget-object v1, p1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->range:Landroid/util/Range;

    invoke-virtual {v1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setVideoFrameRate(I)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    iget v1, p1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->bitrate:I

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setVideoEncodingBitRate(I)V

    if-eqz v3, :cond_e7

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioEncoder(I)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    const v1, 0xbb80

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioSamplingRate(I)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    const v1, 0x1f400

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioEncodingBitRate(I)V

    :cond_e7
    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokCameraActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    mul-int/lit8 v0, v0, 0x5a

    iget-object v1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    iget v2, p1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->orientation:I

    iget-boolean p1, p1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->front:Z

    if-eqz p1, :cond_fe

    goto :goto_ff

    :cond_fe
    neg-int v0, v0

    :goto_ff
    add-int/2addr v2, v0

    add-int/lit16 v2, v2, 0x168

    rem-int/lit16 v2, v2, 0x168

    invoke-virtual {v1, v2}, Landroid/media/MediaRecorder;->setOrientationHint(I)V

    iget-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->output:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/media/MediaRecorder;->setOutputFile(Ljava/io/FileDescriptor;)V

    iget-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    invoke-virtual {p1, p0}, Landroid/media/MediaRecorder;->setOnErrorListener(Landroid/media/MediaRecorder$OnErrorListener;)V

    iget-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    invoke-virtual {p1}, Landroid/media/MediaRecorder;->prepare()V

    return-void

    :cond_11d
    new-instance p1, Ljava/io/IOException;

    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u0444\u0430\u0439\u043b \u0432\u0438\u0434\u0435\u043e"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_125
    new-instance p1, Ljava/io/IOException;

    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0437\u0434\u0430\u0442\u044c \u0432\u0438\u0434\u0435\u043e"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private sizePreview(Ldev/fotok/bridge/FoTokCameraActivity$Mode;)V
    .registers 8

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->preview:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokCameraActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Display;->getRotation()I

    move-result v1

    mul-int/lit8 v1, v1, 0x5a

    iget v2, p1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->orientation:I

    sub-int/2addr v2, v1

    rem-int/lit16 v2, v2, 0xb4

    if-eqz v2, :cond_1f

    const/4 v1, 0x1

    goto :goto_20

    :cond_1f
    const/4 v1, 0x0

    :goto_20
    iget-object v2, p1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->size:Landroid/util/Size;

    invoke-virtual {v2}, Landroid/util/Size;->getWidth()I

    move-result v2

    int-to-double v2, v2

    iget-object p1, p1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->size:Landroid/util/Size;

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result p1

    int-to-double v4, p1

    div-double/2addr v2, v4

    if-eqz v1, :cond_35

    const-wide/high16 v4, 0x3ff0000000000000L

    div-double v2, v4, v2

    :cond_35
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result p1

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v0

    int-to-double v0, v0

    mul-double/2addr v0, v2

    double-to-int v0, v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    if-lez p1, :cond_59

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->preview:Landroid/view/TextureView;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    int-to-double v4, p1

    div-double/2addr v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int v2, v2

    const/16 v3, 0x11

    invoke-direct {v1, p1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_59
    return-void
.end method

.method static supportedModes(Landroid/hardware/camera2/CameraManager;)Ljava/util/List;
    .registers 31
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

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Landroid/media/MediaCodecList;

    const/4 v9, 0x0

    invoke-direct {v1, v9}, Landroid/media/MediaCodecList;-><init>(I)V

    invoke-virtual {v1}, Landroid/media/MediaCodecList;->getCodecInfos()[Landroid/media/MediaCodecInfo;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v10

    array-length v11, v10

    move v12, v9

    :goto_15
    if-ge v12, v11, :cond_28b

    aget-object v2, v10, v12

    move-object/from16 v13, p0

    invoke-virtual {v13, v2}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v3

    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v3, v4}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v4

    move-object v14, v4

    check-cast v14, Landroid/hardware/camera2/params/StreamConfigurationMap;

    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v3, v4}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    sget-object v5, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_ORIENTATION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v3, v5}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v5

    move-object v15, v5

    check-cast v15, Ljava/lang/Integer;

    if-eqz v14, :cond_282

    if-eqz v4, :cond_282

    if-nez v15, :cond_43

    move-object/from16 v23, v10

    goto/16 :goto_284

    :cond_43
    const-class v5, Landroid/media/MediaRecorder;

    invoke-virtual {v14, v5}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(Ljava/lang/Class;)[Landroid/util/Size;

    move-result-object v5

    const-class v6, Landroid/graphics/SurfaceTexture;

    invoke-virtual {v14, v6}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(Ljava/lang/Class;)[Landroid/util/Size;

    move-result-object v6

    if-eqz v5, :cond_27f

    if-nez v6, :cond_57

    move-object/from16 v23, v10

    goto/16 :goto_284

    :cond_57
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-nez v4, :cond_5f

    const/4 v4, 0x1

    goto :goto_60

    :cond_5f
    move v4, v9

    :goto_60
    sget-object v7, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_AVAILABLE_TARGET_FPS_RANGES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v3, v7}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Landroid/util/Range;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v8

    sget-object v9, Landroid/hardware/camera2/CameraCharacteristics;->REQUEST_AVAILABLE_CAPABILITIES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v3, v9}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    if-eqz v3, :cond_98

    array-length v9, v3

    move-object/from16 v16, v0

    const/4 v0, 0x0

    :goto_7a
    if-ge v0, v9, :cond_95

    move/from16 v17, v0

    aget v0, v3, v17

    move-object/from16 v18, v1

    const/16 v1, 0x9

    if-ne v0, v1, :cond_90

    invoke-virtual {v14}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getHighSpeedVideoSizes()[Landroid/util/Size;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    move-object v9, v8

    goto :goto_9d

    :cond_90
    add-int/lit8 v0, v17, 0x1

    move-object/from16 v1, v18

    goto :goto_7a

    :cond_95
    move-object/from16 v18, v1

    goto :goto_9c

    :cond_98
    move-object/from16 v16, v0

    move-object/from16 v18, v1

    :goto_9c
    move-object v9, v8

    :goto_9d
    array-length v0, v5

    const/4 v1, 0x0

    :goto_9f
    if-ge v1, v0, :cond_278

    move-object v3, v5

    aget-object v5, v3, v1

    invoke-virtual {v5}, Landroid/util/Size;->getWidth()I

    move-result v8

    move/from16 v17, v0

    const/16 v0, 0xf00

    move/from16 v19, v1

    const/16 v1, 0x780

    if-ne v8, v0, :cond_ba

    invoke-virtual {v5}, Landroid/util/Size;->getHeight()I

    move-result v0

    const/16 v8, 0x870

    if-eq v0, v8, :cond_e9

    :cond_ba
    invoke-virtual {v5}, Landroid/util/Size;->getWidth()I

    move-result v0

    if-ne v0, v1, :cond_c8

    invoke-virtual {v5}, Landroid/util/Size;->getHeight()I

    move-result v0

    const/16 v8, 0x438

    if-eq v0, v8, :cond_e9

    :cond_c8
    invoke-virtual {v5}, Landroid/util/Size;->getWidth()I

    move-result v0

    const/16 v8, 0x500

    if-ne v0, v8, :cond_255

    invoke-virtual {v5}, Landroid/util/Size;->getHeight()I

    move-result v0

    const/16 v8, 0x2d0

    if-eq v0, v8, :cond_e9

    move-object/from16 v22, v3

    move v3, v4

    move-object/from16 v23, v10

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    move-object/from16 v16, v6

    move/from16 v18, v17

    move-object/from16 v17, v7

    goto/16 :goto_264

    :cond_e9
    nop

    array-length v0, v6

    const/4 v8, 0x0

    const/4 v1, 0x0

    :goto_ed
    if-ge v1, v0, :cond_132

    aget-object v21, v6, v1

    move/from16 v22, v0

    invoke-virtual/range {v21 .. v21}, Landroid/util/Size;->getWidth()I

    move-result v0

    move/from16 v23, v1

    invoke-virtual {v5}, Landroid/util/Size;->getWidth()I

    move-result v1

    move-object/from16 v24, v2

    const/16 v2, 0x780

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-gt v0, v1, :cond_12b

    invoke-virtual/range {v21 .. v21}, Landroid/util/Size;->getWidth()I

    move-result v0

    invoke-virtual {v5}, Landroid/util/Size;->getHeight()I

    move-result v1

    mul-int/2addr v0, v1

    invoke-virtual {v5}, Landroid/util/Size;->getWidth()I

    move-result v1

    invoke-virtual/range {v21 .. v21}, Landroid/util/Size;->getHeight()I

    move-result v20

    mul-int v1, v1, v20

    if-eq v0, v1, :cond_11d

    goto :goto_12b

    :cond_11d
    if-eqz v8, :cond_129

    invoke-virtual/range {v21 .. v21}, Landroid/util/Size;->getWidth()I

    move-result v0

    invoke-virtual {v8}, Landroid/util/Size;->getWidth()I

    move-result v1

    if-le v0, v1, :cond_12b

    :cond_129
    move-object/from16 v8, v21

    :cond_12b
    :goto_12b
    add-int/lit8 v1, v23, 0x1

    move/from16 v0, v22

    move-object/from16 v2, v24

    goto :goto_ed

    :cond_132
    move-object/from16 v24, v2

    if-eqz v7, :cond_1f3

    if-eqz v8, :cond_1f3

    const-class v1, Landroid/media/MediaRecorder;

    invoke-virtual {v14, v1, v5}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputMinFrameDuration(Ljava/lang/Class;Landroid/util/Size;)J

    move-result-wide v1

    const-class v0, Landroid/graphics/SurfaceTexture;

    move-object/from16 v22, v3

    move/from16 v21, v4

    invoke-virtual {v14, v0, v8}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputMinFrameDuration(Ljava/lang/Class;Landroid/util/Size;)J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v25

    array-length v0, v7

    const/4 v1, 0x0

    :goto_14e
    if-ge v1, v0, :cond_1e0

    move-object v2, v7

    aget-object v7, v2, v1

    invoke-virtual {v7}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/16 v4, 0x3c

    if-gt v3, v4, :cond_1b2

    const-wide/16 v27, 0x0

    cmp-long v20, v25, v27

    if-lez v20, :cond_18d

    move-object/from16 v20, v5

    int-to-long v4, v3

    mul-long v4, v4, v25

    const-wide/32 v27, 0x3c336080

    cmp-long v3, v4, v27

    if-lez v3, :cond_18f

    move-object/from16 v23, v10

    move-object/from16 v5, v20

    move/from16 v3, v21

    const/16 v10, 0x3c

    move/from16 v20, v0

    move/from16 v21, v1

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    move-object/from16 v16, v6

    move-object v6, v8

    move/from16 v18, v17

    move-object/from16 v17, v2

    move-object/from16 v2, v24

    goto :goto_1c8

    :cond_18d
    move-object/from16 v20, v5

    :cond_18f
    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v4

    move-object v3, v6

    move-object v6, v8

    const/4 v8, 0x0

    move-object/from16 v23, v10

    move-object/from16 v5, v20

    const/16 v10, 0x3c

    move/from16 v20, v0

    move-object/from16 v0, v16

    move-object/from16 v16, v3

    move/from16 v3, v21

    move/from16 v21, v1

    move-object/from16 v1, v18

    move/from16 v18, v17

    move-object/from16 v17, v2

    move-object/from16 v2, v24

    invoke-static/range {v0 .. v8}, Ldev/fotok/bridge/FoTokCameraActivity;->addMode(Ljava/util/List;[Landroid/media/MediaCodecInfo;Ljava/lang/String;ZILandroid/util/Size;Landroid/util/Size;Landroid/util/Range;Z)V

    goto :goto_1c8

    :cond_1b2
    move/from16 v20, v0

    move-object/from16 v23, v10

    move-object/from16 v0, v16

    move/from16 v3, v21

    move/from16 v21, v1

    move v10, v4

    move-object/from16 v16, v6

    move-object v6, v8

    move-object/from16 v1, v18

    move/from16 v18, v17

    move-object/from16 v17, v2

    move-object/from16 v2, v24

    :goto_1c8
    add-int/lit8 v4, v21, 0x1

    move-object/from16 v24, v2

    move/from16 v21, v3

    move-object v8, v6

    move-object/from16 v6, v16

    move-object/from16 v7, v17

    move/from16 v17, v18

    move-object/from16 v10, v23

    move-object/from16 v16, v0

    move-object/from16 v18, v1

    move v1, v4

    move/from16 v0, v20

    goto/16 :goto_14e

    :cond_1e0
    move-object/from16 v23, v10

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    move/from16 v3, v21

    move-object/from16 v2, v24

    const/16 v10, 0x3c

    move-object/from16 v16, v6

    move/from16 v18, v17

    move-object/from16 v17, v7

    goto :goto_206

    :cond_1f3
    move-object/from16 v22, v3

    move v3, v4

    move-object/from16 v23, v10

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    move-object/from16 v2, v24

    const/16 v10, 0x3c

    move-object/from16 v16, v6

    move/from16 v18, v17

    move-object/from16 v17, v7

    :goto_206
    invoke-interface {v9, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_264

    invoke-static/range {v16 .. v16}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_264

    invoke-virtual {v14, v5}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getHighSpeedVideoFpsRangesFor(Landroid/util/Size;)[Landroid/util/Range;

    move-result-object v4

    array-length v6, v4

    const/4 v7, 0x0

    :goto_21c
    if-ge v7, v6, :cond_264

    move v8, v7

    aget-object v7, v4, v8

    invoke-virtual {v7}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v20

    check-cast v20, Ljava/lang/Integer;

    move-object/from16 v21, v0

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-le v0, v10, :cond_246

    move-object v0, v4

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v4

    move/from16 v20, v8

    const/4 v8, 0x1

    move/from16 v24, v6

    move-object v6, v5

    move/from16 v29, v20

    move-object/from16 v20, v0

    move-object/from16 v0, v21

    move/from16 v21, v29

    invoke-static/range {v0 .. v8}, Ldev/fotok/bridge/FoTokCameraActivity;->addMode(Ljava/util/List;[Landroid/media/MediaCodecInfo;Ljava/lang/String;ZILandroid/util/Size;Landroid/util/Size;Landroid/util/Range;Z)V

    goto :goto_24e

    :cond_246
    move-object/from16 v20, v4

    move/from16 v24, v6

    move-object/from16 v0, v21

    move/from16 v21, v8

    :goto_24e
    add-int/lit8 v7, v21, 0x1

    move-object/from16 v4, v20

    move/from16 v6, v24

    goto :goto_21c

    :cond_255
    move-object/from16 v22, v3

    move v3, v4

    move-object/from16 v23, v10

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    move-object/from16 v16, v6

    move/from16 v18, v17

    move-object/from16 v17, v7

    :cond_264
    :goto_264
    add-int/lit8 v4, v19, 0x1

    move-object/from16 v6, v16

    move-object/from16 v7, v17

    move-object/from16 v5, v22

    move-object/from16 v10, v23

    move-object/from16 v16, v0

    move/from16 v0, v18

    move-object/from16 v18, v1

    move v1, v4

    move v4, v3

    goto/16 :goto_9f

    :cond_278
    move-object/from16 v23, v10

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    goto :goto_284

    :cond_27f
    move-object/from16 v23, v10

    goto :goto_284

    :cond_282
    move-object/from16 v23, v10

    :goto_284
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v10, v23

    const/4 v9, 0x0

    goto/16 :goto_15

    :cond_28b
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    return-object v0
.end method


.method public onClick(Landroid/view/View;)V
    .registers 4

    iget-boolean p1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recording:Z

    if-eqz p1, :cond_8

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokCameraActivity;->openPreview()V

    return-void

    :cond_8
    iget-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->device:Landroid/hardware/camera2/CameraDevice;

    if-nez p1, :cond_10

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokCameraActivity;->openPreview()V

    return-void

    :cond_10
    iget-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->selector:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->record:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->selector:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setEnabled(Z)V

    :try_start_23
    invoke-direct {p0, p1}, Ldev/fotok/bridge/FoTokCameraActivity;->prepareRecorder(Ldev/fotok/bridge/FoTokCameraActivity$Mode;)V

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Ldev/fotok/bridge/FoTokCameraActivity;->configure(Ldev/fotok/bridge/FoTokCameraActivity$Mode;Z)V
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_2a} :catch_2d
    .catch Ljava/lang/RuntimeException; {:try_start_23 .. :try_end_2a} :catch_2b

    goto :goto_35

    :catch_2b
    move-exception p1

    goto :goto_2e

    :catch_2d
    move-exception p1

    :goto_2e
    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ldev/fotok/bridge/FoTokCameraActivity;->fail(Ljava/lang/String;)V

    :goto_35
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 8

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string p1, "\u0417\u0430\u043f\u0438\u0441\u044c Camera2"

    invoke-virtual {p0, p1}, Ldev/fotok/bridge/FoTokCameraActivity;->setTitle(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokCameraActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const-string p1, "camera"

    invoke-virtual {p0, p1}, Ldev/fotok/bridge/FoTokCameraActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/camera2/CameraManager;

    iput-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->manager:Landroid/hardware/camera2/CameraManager;

    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v1, Landroid/widget/Spinner;

    invoke-direct {v1, p0}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->selector:Landroid/widget/Spinner;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->selector:Landroid/widget/Spinner;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/view/TextureView;

    invoke-direct {v2, p0}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Ldev/fotok/bridge/FoTokCameraActivity;->preview:Landroid/view/TextureView;

    iget-object v2, p0, Ldev/fotok/bridge/FoTokCameraActivity;->preview:Landroid/view/TextureView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v4, 0x11

    const/4 v5, -0x1

    invoke-direct {v3, v5, v5, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000

    const/4 v4, 0x0

    invoke-direct {v2, v5, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->status:Landroid/widget/TextView;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->status:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->record:Landroid/widget/Button;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->record:Landroid/widget/Button;

    const-string v2, "\u0417\u0430\u043f\u0438\u0441\u044c"

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->record:Landroid/widget/Button;

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setEnabled(Z)V

    iget-object v1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->record:Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p0, p1}, Ldev/fotok/bridge/FoTokCameraActivity;->setContentView(Landroid/view/View;)V

    iget-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->record:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->preview:Landroid/view/TextureView;

    invoke-virtual {p1, p0}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    iget-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->selector:Landroid/widget/Spinner;

    invoke-virtual {p1, p0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "android.permission.CAMERA"

    const-string v2, "android.permission.RECORD_AUDIO"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    move v2, v4

    :goto_98
    const/4 v3, 0x2

    if-ge v2, v3, :cond_a9

    aget-object v3, v1, v2

    invoke-virtual {p0, v3}, Ldev/fotok/bridge/FoTokCameraActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_a6

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_a6
    add-int/lit8 v2, v2, 0x1

    goto :goto_98

    :cond_a9
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-ge v1, v2, :cond_ba

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {p0, v1}, Ldev/fotok/bridge/FoTokCameraActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_ba

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_ba
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_cb

    new-array v1, v4, [Ljava/lang/String;

    invoke-interface {p1, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1, v0}, Ldev/fotok/bridge/FoTokCameraActivity;->requestPermissions([Ljava/lang/String;I)V

    :cond_cb
    return-void
.end method

.method public onError(Landroid/media/MediaRecorder;II)V
    .registers 5

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    if-ne p1, v0, :cond_2a

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0432\u0438\u0434\u0435\u043e\u0437\u0430\u043f\u0438\u0441\u0438 ("

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ", "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ldev/fotok/bridge/FoTokCameraActivity;->fail(Ljava/lang/String;)V

    :cond_2a
    return-void
.end method

.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokCameraActivity;->openPreview()V

    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method

.method protected onPause()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->active:Z

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokCameraActivity;->closeCamera()V

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 4

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokCameraActivity;->openPreview()V

    return-void
.end method

.method protected onResume()V
    .registers 2

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->active:Z

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokCameraActivity;->openPreview()V

    return-void
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokCameraActivity;->openPreview()V

    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .registers 2

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokCameraActivity;->closeCamera()V

    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .registers 2

    return-void
.end method
