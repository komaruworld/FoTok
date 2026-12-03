.class public final Ldev/fotok/bridge/FoTokCamera60Fps;
.super Ljava/lang/Object;
.source "FoTokCamera60Fps.java"

# Older patched DEX files call this entry point from their FPS setters.
.method public static apply(Ljava/lang/Object;)V
    .locals 0
    return-void
.end method

.method public static select(Lcom/ss/android/vesdk/VECameraSettings$CAMERA_TYPE;)Lcom/ss/android/vesdk/VECameraSettings$CAMERA_TYPE;
    .locals 1

    invoke-static {}, Ldev/fotok/bridge/FoTokAbOverrides;->camera2Enabled()Z
    move-result v0
    if-eqz v0, :done

    sget-object p0, Lcom/ss/android/vesdk/VECameraSettings$CAMERA_TYPE;->TYPE2:Lcom/ss/android/vesdk/VECameraSettings$CAMERA_TYPE;

    :done
    return-object p0
.end method
