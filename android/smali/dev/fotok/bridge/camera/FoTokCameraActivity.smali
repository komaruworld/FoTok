.class public final Ldev/fotok/bridge/FoTokCameraActivity;
.super Landroid/app/Activity;
.source "FoTokCameraActivity.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;
.implements Landroid/widget/AdapterView$OnItemSelectedListener;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/media/MediaRecorder$OnErrorListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/fotok/bridge/FoTokCameraActivity$Mode;,
        Ldev/fotok/bridge/FoTokCameraActivity$VideoReport;
    }
.end annotation


# instance fields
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

.field private resultGeneration:I

.field private selector:Landroid/widget/Spinner;

.field private session:Landroid/hardware/camera2/CameraCaptureSession;

.field private sessionGeneration:I

.field private sound:Landroid/widget/CheckBox;

.field private status:Landroid/widget/TextView;

.field private surface:Landroid/view/Surface;

.field private video:Landroid/net/Uri;


# direct methods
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

.method static synthetic access$1000(Ldev/fotok/bridge/FoTokCameraActivity;)Landroid/widget/TextView;
    .registers 1

    iget-object p0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->status:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$102(Ldev/fotok/bridge/FoTokCameraActivity;Landroid/hardware/camera2/CameraDevice;)Landroid/hardware/camera2/CameraDevice;
    .registers 2

    iput-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->device:Landroid/hardware/camera2/CameraDevice;

    return-object p1
.end method

.method static synthetic access$1100(Ldev/fotok/bridge/FoTokCameraActivity;Landroid/net/Uri;)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1}, Ldev/fotok/bridge/FoTokCameraActivity;->measureVideo(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1300(Ldev/fotok/bridge/FoTokCameraActivity;)I
    .registers 1

    iget p0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->resultGeneration:I

    return p0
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

.method static synthetic access$900(Ldev/fotok/bridge/FoTokCameraActivity;)Landroid/widget/CheckBox;
    .registers 1

    iget-object p0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->sound:Landroid/widget/CheckBox;

    return-object p0
.end method

.method private static addMode(Ljava/util/List;[Landroid/media/MediaCodecInfo;Ljava/lang/String;ZILandroid/util/Size;Landroid/util/Size;Landroid/util/Range;Z)V
    .registers 29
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

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p7 .. p7}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    nop

    const/4 v4, 0x0

    :goto_10
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_5e

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    iget-object v6, v5, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->id:Ljava/lang/String;

    move-object/from16 v8, p2

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_59

    iget-object v6, v5, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->size:Landroid/util/Size;

    move-object/from16 v11, p5

    invoke-virtual {v11, v6}, Landroid/util/Size;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5b

    iget-object v6, v5, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->range:Landroid/util/Range;

    invoke-virtual {v6}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-ne v6, v2, :cond_5b

    iget-object v5, v5, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->range:Landroid/util/Range;

    invoke-virtual {v5}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual/range {p7 .. p7}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-lt v5, v6, :cond_57

    return-void

    :cond_57
    nop

    goto :goto_63

    :cond_59
    move-object/from16 v11, p5

    :cond_5b
    add-int/lit8 v4, v4, 0x1

    goto :goto_10

    :cond_5e
    move-object/from16 v8, p2

    move-object/from16 v11, p5

    const/4 v4, -0x1

    :goto_63
    const-string v5, "video/avc"

    const-string v6, "video/hevc"

    filled-new-array {v5, v6}, [Ljava/lang/String;

    move-result-object v7

    const/4 v9, 0x0

    :goto_6c
    const/4 v10, 0x2

    if-ge v9, v10, :cond_174

    aget-object v12, v7, v9

    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_82

    sget v13, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v14, 0x18

    if-ge v13, v14, :cond_82

    move-object v15, v6

    move-object/from16 v17, v7

    goto/16 :goto_167

    :cond_82
    array-length v13, v1

    const/4 v14, 0x0

    :goto_84
    if-ge v14, v13, :cond_164

    aget-object v15, v1, v14

    invoke-virtual {v15}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    move-result v16

    if-eqz v16, :cond_153

    invoke-virtual {v15}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v12}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a1

    move-object v15, v6

    move-object/from16 v17, v7

    goto/16 :goto_156

    :cond_a1
    const/16 v3, 0x3c

    if-gt v2, v3, :cond_ad

    invoke-virtual {v11}, Landroid/util/Size;->getWidth()I

    move-result v3

    const/16 v10, 0x780

    if-le v3, v10, :cond_be

    :cond_ad
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v10, 0x1d

    if-lt v3, v10, :cond_be

    invoke-virtual {v15}, Landroid/media/MediaCodecInfo;->isHardwareAccelerated()Z

    move-result v3

    if-nez v3, :cond_be

    move-object v15, v6

    move-object/from16 v17, v7

    goto/16 :goto_156

    :cond_be
    invoke-virtual {v15, v12}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    move-result-object v3

    nop

    iget-object v10, v3, Landroid/media/MediaCodecInfo$CodecCapabilities;->colorFormats:[I

    array-length v15, v10

    const/4 v1, 0x0

    const/16 v17, 0x0

    :goto_c9
    if-ge v1, v15, :cond_dd

    move/from16 v18, v1

    aget v1, v10, v18

    move-object/from16 v19, v3

    const v3, 0x7f000789

    if-ne v1, v3, :cond_d8

    const/16 v17, 0x1

    :cond_d8
    add-int/lit8 v1, v18, 0x1

    move-object/from16 v3, v19

    goto :goto_c9

    :cond_dd
    move-object/from16 v19, v3

    if-nez v17, :cond_e6

    move-object v15, v6

    move-object/from16 v17, v7

    goto/16 :goto_156

    :cond_e6
    invoke-virtual/range {v19 .. v19}, Landroid/media/MediaCodecInfo$CodecCapabilities;->getVideoCapabilities()Landroid/media/MediaCodecInfo$VideoCapabilities;

    move-result-object v1

    if-eqz v1, :cond_14f

    invoke-virtual {v11}, Landroid/util/Size;->getWidth()I

    move-result v3

    invoke-virtual {v11}, Landroid/util/Size;->getHeight()I

    move-result v10

    move-object v15, v6

    move-object/from16 v17, v7

    int-to-double v6, v2

    invoke-virtual {v1, v3, v10, v6, v7}, Landroid/media/MediaCodecInfo$VideoCapabilities;->areSizeAndRateSupported(IID)Z

    move-result v3

    if-nez v3, :cond_ff

    goto :goto_156

    :cond_ff
    nop

    invoke-virtual {v1}, Landroid/media/MediaCodecInfo$VideoCapabilities;->getBitrateRange()Landroid/util/Range;

    move-result-object v1

    invoke-virtual {v11}, Landroid/util/Size;->getWidth()I

    move-result v3

    int-to-long v6, v3

    invoke-virtual {v11}, Landroid/util/Size;->getHeight()I

    move-result v3

    int-to-long v9, v3

    mul-long/2addr v6, v9

    int-to-long v2, v2

    mul-long/2addr v6, v2

    const-wide/16 v2, 0x7

    div-long/2addr v6, v2

    const-wide/32 v2, 0x7fffffff

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/util/Range;->clamp(Ljava/lang/Comparable;)Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v12, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_132

    const/4 v15, 0x2

    goto :goto_134

    :cond_132
    const/4 v10, 0x5

    move v15, v10

    :goto_134
    new-instance v7, Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    move/from16 v9, p3

    move/from16 v10, p4

    move-object/from16 v12, p6

    move-object/from16 v13, p7

    move/from16 v14, p8

    move/from16 v16, v1

    invoke-direct/range {v7 .. v16}, Ldev/fotok/bridge/FoTokCameraActivity$Mode;-><init>(Ljava/lang/String;ZILandroid/util/Size;Landroid/util/Size;Landroid/util/Range;ZII)V

    if-gez v4, :cond_14b

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_14e

    :cond_14b
    invoke-interface {v0, v4, v7}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :goto_14e
    return-void

    :cond_14f
    move-object v15, v6

    move-object/from16 v17, v7

    goto :goto_156

    :cond_153
    move-object v15, v6

    move-object/from16 v17, v7

    :goto_156
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v1, p1

    move-object/from16 v8, p2

    move-object/from16 v11, p5

    move-object v6, v15

    move-object/from16 v7, v17

    const/4 v10, 0x2

    goto/16 :goto_84

    :cond_164
    move-object v15, v6

    move-object/from16 v17, v7

    :goto_167
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v1, p1

    move-object/from16 v8, p2

    move-object/from16 v11, p5

    move-object v6, v15

    move-object/from16 v7, v17

    goto/16 :goto_6c

    :cond_174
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

    if-eqz v4, :cond_f3

    if-nez v0, :cond_8a

    :try_start_80
    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokCameraActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v4, p0, Ldev/fotok/bridge/FoTokCameraActivity;->video:Landroid/net/Uri;

    invoke-virtual {v0, v4, v2, v2}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_cd

    :cond_8a
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1d

    if-lt v0, v4, :cond_b3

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

    move-result v0

    if-ne v0, v1, :cond_ab

    goto :goto_b3

    :cond_ab
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v4, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u043f\u0443\u0431\u043b\u0438\u043a\u043e\u0432\u0430\u0442\u044c \u0432\u0438\u0434\u0435\u043e \u0432 \u0433\u0430\u043b\u0435\u0440\u0435\u0435"

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_b3
    :goto_b3
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->status:Landroid/widget/TextView;

    const-string v4, "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e \u00b7 \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 \u0432\u0438\u0434\u0435\u043e\u2026"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v0, Ljava/lang/Thread;

    new-instance v4, Ldev/fotok/bridge/FoTokCameraActivity$VideoReport;

    iget-object v5, p0, Ldev/fotok/bridge/FoTokCameraActivity;->video:Landroid/net/Uri;

    iget v6, p0, Ldev/fotok/bridge/FoTokCameraActivity;->resultGeneration:I

    invoke-direct {v4, p0, v5, v6}, Ldev/fotok/bridge/FoTokCameraActivity$VideoReport;-><init>(Ldev/fotok/bridge/FoTokCameraActivity;Landroid/net/Uri;I)V

    const-string v5, "FoTokVideoReport"

    invoke-direct {v0, v4, v5}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_cd
    .catch Ljava/lang/RuntimeException; {:try_start_80 .. :try_end_cd} :catch_d2
    .catchall {:try_start_80 .. :try_end_cd} :catchall_d0

    :goto_cd
    iput-object v2, p0, Ldev/fotok/bridge/FoTokCameraActivity;->video:Landroid/net/Uri;

    goto :goto_f3

    :catchall_d0
    move-exception v0

    goto :goto_f0

    :catch_d2
    move-exception v0

    :try_start_d3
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
    :try_end_ef
    .catchall {:try_start_d3 .. :try_end_ef} :catchall_d0

    goto :goto_cd

    :goto_f0
    iput-object v2, p0, Ldev/fotok/bridge/FoTokCameraActivity;->video:Landroid/net/Uri;

    throw v0

    :cond_f3
    :goto_f3
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->selector:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setEnabled(Z)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->sound:Landroid/widget/CheckBox;

    const-string v2, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, v2}, Ldev/fotok/bridge/FoTokCameraActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_103

    goto :goto_104

    :cond_103
    move v1, v3

    :goto_104
    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setEnabled(Z)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->sound:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_114

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->sound:Landroid/widget/CheckBox;

    invoke-virtual {v0, v3}, Landroid/widget/CheckBox;->setChecked(Z)V

    :cond_114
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

    const/4 v8, 0x0

    if-eqz v0, :cond_13

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->session:Landroid/hardware/camera2/CameraCaptureSession;

    invoke-virtual {v0}, Landroid/hardware/camera2/CameraCaptureSession;->close()V

    iput-object v8, p0, Ldev/fotok/bridge/FoTokCameraActivity;->session:Landroid/hardware/camera2/CameraCaptureSession;

    :cond_13
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->preview:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    invoke-static {v0, p1}, Ldev/fotok/bridge/FoTokCameraActivity;->setPreviewBuffer(Landroid/graphics/SurfaceTexture;Ldev/fotok/bridge/FoTokCameraActivity$Mode;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, p0, Ldev/fotok/bridge/FoTokCameraActivity;->surface:Landroid/view/Surface;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz p2, :cond_31

    iget-object v2, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    invoke-virtual {v2}, Landroid/media/MediaRecorder;->getSurface()Landroid/view/Surface;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_31
    iget-object v2, p0, Ldev/fotok/bridge/FoTokCameraActivity;->device:Landroid/hardware/camera2/CameraDevice;

    if-eqz p2, :cond_37

    const/4 v3, 0x3

    goto :goto_38

    :cond_37
    move v3, v1

    :goto_38
    invoke-virtual {v2, v3}, Landroid/hardware/camera2/CameraDevice;->createCaptureRequest(I)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object v6

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_40
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_50

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/Surface;

    invoke-virtual {v6, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->addTarget(Landroid/view/Surface;)V

    goto :goto_40

    :cond_50
    if-eqz p2, :cond_55

    iget-object v2, p1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->range:Landroid/util/Range;

    goto :goto_59

    :cond_55
    invoke-direct {p0, p1}, Ldev/fotok/bridge/FoTokCameraActivity;->previewRate(Ldev/fotok/bridge/FoTokCameraActivity$Mode;)Landroid/util/Range;

    move-result-object v2

    :goto_59
    iget-boolean p1, p1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->highSpeed:Z

    if-eqz p1, :cond_60

    if-eqz v2, :cond_60

    goto :goto_61

    :cond_60
    const/4 v1, 0x0

    :goto_61
    move v5, v1

    if-eqz v2, :cond_69

    sget-object p1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v6, p1, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_69
    new-instance v2, Ldev/fotok/bridge/FoTokCameraActivity$2;

    move-object v3, p0

    move v7, p2

    invoke-direct/range {v2 .. v7}, Ldev/fotok/bridge/FoTokCameraActivity$2;-><init>(Ldev/fotok/bridge/FoTokCameraActivity;IZLandroid/hardware/camera2/CaptureRequest$Builder;Z)V
    :try_end_70
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_7 .. :try_end_70} :catch_7f
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_70} :catch_7d

    nop

    iget-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->device:Landroid/hardware/camera2/CameraDevice;

    if-eqz v5, :cond_79

    :try_start_75
    invoke-virtual {p1, v0, v2, v8}, Landroid/hardware/camera2/CameraDevice;->createConstrainedHighSpeedCaptureSession(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V

    goto :goto_7c

    :cond_79
    invoke-virtual {p1, v0, v2, v8}, Landroid/hardware/camera2/CameraDevice;->createCaptureSession(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V
    :try_end_7c
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_75 .. :try_end_7c} :catch_7f
    .catch Ljava/lang/RuntimeException; {:try_start_75 .. :try_end_7c} :catch_7d

    :goto_7c
    goto :goto_88

    :catch_7d
    move-exception v0

    goto :goto_80

    :catch_7f
    move-exception v0

    :goto_80
    move-object p1, v0

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ldev/fotok/bridge/FoTokCameraActivity;->fail(Ljava/lang/String;)V

    :goto_88
    return-void
.end method

.method private fail(Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokCameraActivity;->closeCamera()V

    iget v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->resultGeneration:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->resultGeneration:I

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->record:Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setEnabled(Z)V

    iget-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->record:Landroid/widget/Button;

    const-string v0, "\u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u044c"

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private measureVideo(Landroid/net/Uri;)Ljava/lang/String;
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Landroid/media/MediaExtractor;

    invoke-direct {v0}, Landroid/media/MediaExtractor;-><init>()V

    const/4 v1, 0x0

    :try_start_6
    invoke-virtual {v0, p0, p1, v1}, Landroid/media/MediaExtractor;->setDataSource(Landroid/content/Context;Landroid/net/Uri;Ljava/util/Map;)V

    const/4 p1, 0x0

    move v1, p1

    :goto_b
    invoke-virtual {v0}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v2

    if-ge v1, v2, :cond_90

    invoke-virtual {v0, v1}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v2

    const-string v3, "mime"

    invoke-virtual {v2, v3}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "video/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_26

    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    :cond_26
    invoke-virtual {v0, v1}, Landroid/media/MediaExtractor;->selectTrack(I)V

    nop

    nop

    const-wide v3, 0x7fffffffffffffffL

    const-wide/high16 v5, -0x8000000000000000L

    const-wide/16 v7, 0x0

    :cond_34
    invoke-virtual {v0}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v9

    const-wide/16 v11, -0x1

    cmp-long v1, v9, v11

    const-wide/16 v11, 0x1

    if-nez v1, :cond_41

    goto :goto_50

    :cond_41
    invoke-static {v3, v4, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    invoke-static {v5, v6, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    add-long/2addr v7, v11

    invoke-virtual {v0}, Landroid/media/MediaExtractor;->advance()Z

    move-result v1

    if-nez v1, :cond_34

    :goto_50
    cmp-long v1, v5, v3

    if-lez v1, :cond_90

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    const-string v9, "%d\u00d7%d \u00b7 %.1f FPS"

    const-string v10, "width"

    invoke-virtual {v2, v10}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const-string v13, "height"

    invoke-virtual {v2, v13}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sub-long/2addr v7, v11

    long-to-double v7, v7

    const-wide v11, 0x412e848000000000L    # 1000000.0

    mul-double/2addr v7, v11

    sub-long/2addr v5, v3

    long-to-double v3, v5

    div-double/2addr v7, v3

    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v10, v4, p1

    const/4 p1, 0x1

    aput-object v2, v4, p1

    const/4 p1, 0x2

    aput-object v3, v4, p1

    invoke-static {v1, v9, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1
    :try_end_8c
    .catchall {:try_start_6 .. :try_end_8c} :catchall_98

    invoke-virtual {v0}, Landroid/media/MediaExtractor;->release()V

    return-object p1

    :cond_90
    :try_start_90
    new-instance p1, Ljava/io/IOException;

    const-string v1, "\u041d\u0435\u0434\u043e\u0441\u0442\u0430\u0442\u043e\u0447\u043d\u043e \u043a\u0430\u0434\u0440\u043e\u0432 \u0434\u043b\u044f \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0438"

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_98
    .catchall {:try_start_90 .. :try_end_98} :catchall_98

    :catchall_98
    move-exception p1

    invoke-virtual {v0}, Landroid/media/MediaExtractor;->release()V

    throw p1
.end method

.method private openPreview()V
    .registers 6

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokCameraActivity;->closeCamera()V

    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->active:Z

    if-eqz v0, :cond_8a

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->preview:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->isAvailable()Z

    move-result v0

    if-nez v0, :cond_11

    goto/16 :goto_8a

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
    :try_end_7e
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_21 .. :try_end_7e} :catch_81
    .catch Ljava/lang/RuntimeException; {:try_start_21 .. :try_end_7e} :catch_7f

    goto :goto_89

    :catch_7f
    move-exception v0

    goto :goto_82

    :catch_81
    move-exception v0

    :goto_82
    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokCameraActivity;->fail(Ljava/lang/String;)V

    :goto_89
    return-void

    :cond_8a
    :goto_8a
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

    if-eqz v0, :cond_12c

    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokCameraActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->video:Landroid/net/Uri;

    const-string v2, "rw"

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    iput-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->output:Landroid/os/ParcelFileDescriptor;

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->output:Landroid/os/ParcelFileDescriptor;

    if-eqz v0, :cond_124

    new-instance v0, Landroid/media/MediaRecorder;

    invoke-direct {v0}, Landroid/media/MediaRecorder;-><init>()V

    iput-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->sound:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_92

    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, v0}, Ldev/fotok/bridge/FoTokCameraActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_92

    goto :goto_93

    :cond_92
    const/4 v3, 0x0

    :goto_93
    if-eqz v3, :cond_9b

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioSource(I)V

    :cond_9b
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

    if-eqz v3, :cond_ee

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioEncoder(I)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    const v1, 0xbb80

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioSamplingRate(I)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->recorder:Landroid/media/MediaRecorder;

    const v1, 0x1f400

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioEncodingBitRate(I)V

    :cond_ee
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

    if-eqz p1, :cond_105

    goto :goto_106

    :cond_105
    neg-int v0, v0

    :goto_106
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

    :cond_124
    new-instance p1, Ljava/io/IOException;

    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u0444\u0430\u0439\u043b \u0432\u0438\u0434\u0435\u043e"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_12c
    new-instance p1, Ljava/io/IOException;

    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0437\u0434\u0430\u0442\u044c \u0432\u0438\u0434\u0435\u043e"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private previewRate(Ldev/fotok/bridge/FoTokCameraActivity$Mode;)Landroid/util/Range;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldev/fotok/bridge/FoTokCameraActivity$Mode;",
            ")",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/hardware/camera2/CameraAccessException;
        }
    .end annotation

    iget-boolean v0, p1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->highSpeed:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    :cond_6
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->manager:Landroid/hardware/camera2/CameraManager;

    iget-object v2, p1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->id:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v0

    sget-object v2, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v2}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/params/StreamConfigurationMap;

    const-class v2, Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0, v2}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(Ljava/lang/Class;)[Landroid/util/Size;

    move-result-object v2

    if-eqz v2, :cond_2b

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    iget-object v3, p1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->size:Landroid/util/Size;

    invoke-interface {v2, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2b

    return-object v1

    :cond_2b
    iget-object v1, p1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->size:Landroid/util/Size;

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getHighSpeedVideoFpsRangesFor(Landroid/util/Size;)[Landroid/util/Range;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_33
    if-ge v2, v1, :cond_63

    aget-object v3, v0, v2

    invoke-virtual {v3}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    iget-object v5, p1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->range:Landroid/util/Range;

    invoke-virtual {v5}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_60

    invoke-virtual {v3}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ge v4, v5, :cond_60

    return-object v3

    :cond_60
    add-int/lit8 v2, v2, 0x1

    goto :goto_33

    :cond_63
    iget-object p1, p1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->range:Landroid/util/Range;

    return-object p1
.end method

.method private static selectPreview(Landroid/hardware/camera2/params/StreamConfigurationMap;[Landroid/util/Size;Landroid/util/Size;I)Landroid/util/Size;
    .registers 11

    nop

    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v0, :cond_5b

    aget-object v3, p1, v2

    invoke-virtual {v3}, Landroid/util/Size;->getWidth()I

    move-result v4

    invoke-virtual {p2}, Landroid/util/Size;->getWidth()I

    move-result v5

    if-gt v4, v5, :cond_58

    invoke-virtual {v3}, Landroid/util/Size;->getWidth()I

    move-result v4

    invoke-virtual {p2}, Landroid/util/Size;->getHeight()I

    move-result v5

    mul-int/2addr v4, v5

    invoke-virtual {p2}, Landroid/util/Size;->getWidth()I

    move-result v5

    invoke-virtual {v3}, Landroid/util/Size;->getHeight()I

    move-result v6

    mul-int/2addr v5, v6

    if-ne v4, v5, :cond_58

    const-class v4, Landroid/graphics/SurfaceTexture;

    invoke-virtual {p0, v4, v3}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputMinFrameDuration(Ljava/lang/Class;Landroid/util/Size;)J

    move-result-wide v4

    invoke-static {v4, v5, p3}, Ldev/fotok/bridge/FoTokCameraActivity;->supportsRate(JI)Z

    move-result v4

    if-nez v4, :cond_33

    goto :goto_58

    :cond_33
    if-eqz v1, :cond_57

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v4

    const/16 v5, 0x780

    if-le v4, v5, :cond_47

    invoke-virtual {v3}, Landroid/util/Size;->getWidth()I

    move-result v4

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v6

    if-lt v4, v6, :cond_57

    :cond_47
    invoke-virtual {v3}, Landroid/util/Size;->getWidth()I

    move-result v4

    if-gt v4, v5, :cond_58

    invoke-virtual {v3}, Landroid/util/Size;->getWidth()I

    move-result v4

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v5

    if-le v4, v5, :cond_58

    :cond_57
    move-object v1, v3

    :cond_58
    :goto_58
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_5b
    return-object v1
.end method

.method private static setPreviewBuffer(Landroid/graphics/SurfaceTexture;Ldev/fotok/bridge/FoTokCameraActivity$Mode;)V
    .registers 3

    iget-object v0, p1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->previewSize:Landroid/util/Size;

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v0

    iget-object p1, p1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->previewSize:Landroid/util/Size;

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    return-void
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

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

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
    .registers 27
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

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v0, Landroid/media/MediaCodecList;

    const/4 v10, 0x0

    invoke-direct {v0, v10}, Landroid/media/MediaCodecList;-><init>(I)V

    invoke-virtual {v0}, Landroid/media/MediaCodecList;->getCodecInfos()[Landroid/media/MediaCodecInfo;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v11

    array-length v12, v11

    move v13, v10

    :goto_15
    if-ge v13, v12, :cond_1a0

    aget-object v3, v11, v13

    move-object/from16 v14, p0

    :try_start_1b
    invoke-virtual {v14, v3}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v0
    :try_end_1f
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_1b .. :try_end_1f} :catch_179
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1b .. :try_end_1f} :catch_177

    nop

    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v4}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v4

    move-object v15, v4

    check-cast v15, Landroid/hardware/camera2/params/StreamConfigurationMap;

    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v4}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    sget-object v5, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_ORIENTATION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v5}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v16, v5

    check-cast v16, Ljava/lang/Integer;

    if-eqz v15, :cond_172

    if-eqz v4, :cond_172

    if-nez v16, :cond_47

    move-object/from16 v18, v11

    move/from16 v19, v12

    goto/16 :goto_197

    :cond_47
    const-class v5, Landroid/media/MediaRecorder;

    invoke-virtual {v15, v5}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(Ljava/lang/Class;)[Landroid/util/Size;

    move-result-object v5

    const-class v6, Landroid/graphics/SurfaceTexture;

    invoke-virtual {v15, v6}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(Ljava/lang/Class;)[Landroid/util/Size;

    move-result-object v6

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-nez v4, :cond_5b

    const/4 v4, 0x1

    goto :goto_5c

    :cond_5b
    move v4, v10

    :goto_5c
    sget-object v7, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_AVAILABLE_TARGET_FPS_RANGES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v7}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Landroid/util/Range;

    if-eqz v5, :cond_115

    if-eqz v6, :cond_115

    if-eqz v7, :cond_115

    array-length v8, v5

    move v9, v10

    :goto_6c
    if-ge v9, v8, :cond_110

    aget-object v10, v5, v9

    move-object/from16 v17, v1

    const-class v1, Landroid/media/MediaRecorder;

    move-object/from16 v18, v11

    move/from16 v19, v12

    invoke-virtual {v15, v1, v10}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputMinFrameDuration(Ljava/lang/Class;Landroid/util/Size;)J

    move-result-wide v11

    array-length v1, v7

    move/from16 v20, v9

    const/4 v9, 0x0

    :goto_80
    if-ge v9, v1, :cond_fc

    move/from16 v21, v8

    aget-object v8, v7, v9

    invoke-virtual {v8}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v22

    check-cast v22, Ljava/lang/Integer;

    move/from16 v23, v1

    invoke-virtual/range {v22 .. v22}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move-object/from16 v22, v2

    const/16 v2, 0x18

    if-lt v1, v2, :cond_dd

    invoke-static {v11, v12, v1}, Ldev/fotok/bridge/FoTokCameraActivity;->supportsRate(JI)Z

    move-result v2

    if-nez v2, :cond_ad

    move/from16 v24, v9

    move-object/from16 v1, v17

    move-object/from16 v2, v22

    move-object/from16 v17, v6

    move-object v6, v10

    move/from16 v22, v20

    move-object v10, v5

    move-object/from16 v20, v7

    goto :goto_eb

    :cond_ad
    invoke-static {v15, v6, v10, v1}, Ldev/fotok/bridge/FoTokCameraActivity;->selectPreview(Landroid/hardware/camera2/params/StreamConfigurationMap;[Landroid/util/Size;Landroid/util/Size;I)Landroid/util/Size;

    move-result-object v1

    if-eqz v1, :cond_ce

    move-object v2, v5

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v5

    move/from16 v24, v9

    const/4 v9, 0x0

    move-object/from16 v25, v7

    move-object v7, v1

    move-object/from16 v1, v17

    move-object/from16 v17, v6

    move-object v6, v10

    move-object v10, v2

    move-object/from16 v2, v22

    move/from16 v22, v20

    move-object/from16 v20, v25

    invoke-static/range {v1 .. v9}, Ldev/fotok/bridge/FoTokCameraActivity;->addMode(Ljava/util/List;[Landroid/media/MediaCodecInfo;Ljava/lang/String;ZILandroid/util/Size;Landroid/util/Size;Landroid/util/Range;Z)V

    goto :goto_eb

    :cond_ce
    move/from16 v24, v9

    move-object/from16 v1, v17

    move-object/from16 v2, v22

    move-object/from16 v17, v6

    move-object v6, v10

    move/from16 v22, v20

    move-object v10, v5

    move-object/from16 v20, v7

    goto :goto_eb

    :cond_dd
    move/from16 v24, v9

    move-object/from16 v1, v17

    move-object/from16 v2, v22

    move-object/from16 v17, v6

    move-object v6, v10

    move/from16 v22, v20

    move-object v10, v5

    move-object/from16 v20, v7

    :goto_eb
    add-int/lit8 v9, v24, 0x1

    move-object v5, v10

    move-object/from16 v7, v20

    move/from16 v8, v21

    move/from16 v20, v22

    move-object v10, v6

    move-object/from16 v6, v17

    move-object/from16 v17, v1

    move/from16 v1, v23

    goto :goto_80

    :cond_fc
    move-object v10, v5

    move/from16 v21, v8

    move-object/from16 v1, v17

    move/from16 v22, v20

    move-object/from16 v17, v6

    move-object/from16 v20, v7

    add-int/lit8 v9, v22, 0x1

    move-object/from16 v11, v18

    move/from16 v12, v19

    const/4 v10, 0x0

    goto/16 :goto_6c

    :cond_110
    move-object/from16 v18, v11

    move/from16 v19, v12

    goto :goto_119

    :cond_115
    move-object/from16 v18, v11

    move/from16 v19, v12

    :goto_119
    sget-object v5, Landroid/hardware/camera2/CameraCharacteristics;->REQUEST_AVAILABLE_CAPABILITIES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v5}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    if-eqz v0, :cond_197

    array-length v5, v0

    const/4 v6, 0x0

    :goto_125
    if-ge v6, v5, :cond_197

    aget v7, v0, v6

    const/16 v8, 0x9

    if-ne v7, v8, :cond_16f

    invoke-virtual {v15}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getHighSpeedVideoSizes()[Landroid/util/Size;

    move-result-object v0

    array-length v10, v0

    const/4 v11, 0x0

    :goto_133
    if-ge v11, v10, :cond_16e

    aget-object v6, v0, v11

    invoke-virtual {v15, v6}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getHighSpeedVideoFpsRangesFor(Landroid/util/Size;)[Landroid/util/Range;

    move-result-object v12

    array-length v5, v12

    const/4 v7, 0x0

    :goto_13d
    if-ge v7, v5, :cond_169

    aget-object v8, v12, v7

    invoke-virtual {v8}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    move-object/from16 v17, v0

    invoke-virtual {v8}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_160

    move v0, v5

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/4 v9, 0x1

    move/from16 v20, v7

    move-object v7, v6

    invoke-static/range {v1 .. v9}, Ldev/fotok/bridge/FoTokCameraActivity;->addMode(Ljava/util/List;[Landroid/media/MediaCodecInfo;Ljava/lang/String;ZILandroid/util/Size;Landroid/util/Size;Landroid/util/Range;Z)V

    goto :goto_163

    :cond_160
    move v0, v5

    move/from16 v20, v7

    :goto_163
    add-int/lit8 v7, v20, 0x1

    move v5, v0

    move-object/from16 v0, v17

    goto :goto_13d

    :cond_169
    move-object/from16 v17, v0

    add-int/lit8 v11, v11, 0x1

    goto :goto_133

    :cond_16e
    goto :goto_197

    :cond_16f
    add-int/lit8 v6, v6, 0x1

    goto :goto_125

    :cond_172
    move-object/from16 v18, v11

    move/from16 v19, v12

    goto :goto_197

    :catch_177
    move-exception v0

    goto :goto_17a

    :catch_179
    move-exception v0

    :goto_17a
    move-object/from16 v18, v11

    move/from16 v19, v12

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Skipping unavailable camera "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "FoTokCamera"

    invoke-static {v4, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    nop

    :cond_197
    :goto_197
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v11, v18

    move/from16 v12, v19

    const/4 v10, 0x0

    goto/16 :goto_15

    :cond_1a0
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    return-object v1
.end method

.method static supportsRate(JI)Z
    .registers 10

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_d

    const/16 p0, 0x1e

    if-gt p2, p0, :cond_17

    goto :goto_16

    :cond_d
    const-wide/32 v3, 0x3c336080

    int-to-long v5, p2

    div-long/2addr v3, v5

    cmp-long p0, p0, v3

    if-gtz p0, :cond_17

    :goto_16
    goto :goto_18

    :cond_17
    move v1, v2

    :goto_18
    return v1
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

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

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->sound:Landroid/widget/CheckBox;

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setEnabled(Z)V

    iget v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->resultGeneration:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->resultGeneration:I

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity;->status:Landroid/widget/TextView;

    const-string v2, "\u041f\u043e\u0434\u0433\u043e\u0442\u043e\u0432\u043a\u0430 \u0437\u0430\u043f\u0438\u0441\u0438\u2026"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :try_start_35
    invoke-direct {p0, p1}, Ldev/fotok/bridge/FoTokCameraActivity;->prepareRecorder(Ldev/fotok/bridge/FoTokCameraActivity$Mode;)V

    invoke-direct {p0, p1, v1}, Ldev/fotok/bridge/FoTokCameraActivity;->configure(Ldev/fotok/bridge/FoTokCameraActivity$Mode;Z)V
    :try_end_3b
    .catch Ljava/io/IOException; {:try_start_35 .. :try_end_3b} :catch_3e
    .catch Ljava/lang/RuntimeException; {:try_start_35 .. :try_end_3b} :catch_3c

    goto :goto_46

    :catch_3c
    move-exception p1

    goto :goto_3f

    :catch_3e
    move-exception p1

    :goto_3f
    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ldev/fotok/bridge/FoTokCameraActivity;->fail(Ljava/lang/String;)V

    :goto_46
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

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    invoke-direct {v2, v5, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->status:Landroid/widget/TextView;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->status:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/CheckBox;

    invoke-direct {v1, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->sound:Landroid/widget/CheckBox;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->sound:Landroid/widget/CheckBox;

    const-string v2, "\u0417\u0430\u043f\u0438\u0441\u044b\u0432\u0430\u0442\u044c \u0437\u0432\u0443\u043a"

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->sound:Landroid/widget/CheckBox;

    invoke-virtual {v1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    iget-object v1, p0, Ldev/fotok/bridge/FoTokCameraActivity;->sound:Landroid/widget/CheckBox;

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

    :goto_b0
    const/4 v3, 0x2

    if-ge v2, v3, :cond_c1

    aget-object v3, v1, v2

    invoke-virtual {p0, v3}, Ldev/fotok/bridge/FoTokCameraActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_be

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_be
    add-int/lit8 v2, v2, 0x1

    goto :goto_b0

    :cond_c1
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-ge v1, v2, :cond_d2

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {p0, v1}, Ldev/fotok/bridge/FoTokCameraActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_d2

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_d2
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_e3

    new-array v1, v4, [Ljava/lang/String;

    invoke-interface {p1, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1, v0}, Ldev/fotok/bridge/FoTokCameraActivity;->requestPermissions([Ljava/lang/String;I)V

    :cond_e3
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

    iget-object p2, p0, Ldev/fotok/bridge/FoTokCameraActivity;->selector:Landroid/widget/Spinner;

    invoke-virtual {p2}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    if-eqz p2, :cond_d

    invoke-static {p1, p2}, Ldev/fotok/bridge/FoTokCameraActivity;->setPreviewBuffer(Landroid/graphics/SurfaceTexture;Ldev/fotok/bridge/FoTokCameraActivity$Mode;)V

    :cond_d
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .registers 2

    return-void
.end method
