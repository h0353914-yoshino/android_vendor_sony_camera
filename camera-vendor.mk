# Base app/jar copy rules below cover the stock proprietary blobs listed in
# proprietary-files.txt (extract-files.sh/setup-makefiles.sh used to
# auto-generate this file from that list; both were removed since this file
# now also carries hand-added content the tooling never modeled — see
# cacao/, apps/SemcCameraUI/, and the cacaoserver-related entries below).

# liboptizoom.so and libchromaflash.so are already provided as Soong modules by
# vendor/sony/yoshino-common (yoshino-common-vendor.mk), so they're omitted
# here to avoid a duplicate-install conflict at the same target path.
# The other vendor/lib camera vision libs (SCVE/ubifocus/dualcameraddm) used
# to be raw PRODUCT_COPY_FILES entries here too; they're now the
# cc_prebuilt_library_shared modules in Android.bp, pulled in via
# PRODUCT_PACKAGES below.

PRODUCT_PACKAGES += \
    CameraPanorama-release \
    SemcCameraUI-xxhdpi-release \
    SomcMovieCreator-release \
    app-scan3d-release \
    libsomc_alfortrsc \
    libsomc_bordeauxrsc \
    libsomc_canelersc \
    libsomc_marblersc \
    libsomc_melonpanrsc \
    libsomc_mugichocorsc \
    libsomc_raisinrsc \
    libsomc_spicarsc \
    libsomc_topporsc \
    libsomc_yummyrsc \
    com.sony.device \
    com.sonyericsson.idd_impl \
    com.sonymobile.getmore.api \
    com.sonymobile.securedatamanager_impl \
    com.sonymobile.vibrationeffect_impl \
    com.sonymobile.camera.addon.api \
    com.sonymobile.imageprocessor.bypasscamera.api \
    CameraAddonPermission-release \
    CameraExtensionPermission-release \
    CameraCommonPermission-release \
    ImageProcessorPermission-release \
    cacaoserver \
    libcacao_pal \
    libcacao_client \
    libcacao_service \
    vendor.somc.cacao.xml \
    libcacao_process_ctrl_gateway \
    libcammw_util \
    libimageprocessorjni \
    libhidltransport:32 \
    libscveObjectTracker \
    libscveObjectTracker_stub \
    libscveFaceRecognition \
    libscveFaceLandmarks \
    libscvePanorama \
    libscvePanorama_lite \
    libscveBlobDescriptor \
    libscveBlobDescriptor_stub \
    libscveCommon \
    libscveCommon_stub \
    libscveObjectSegmentation \
    libubifocus \
    libdualcameraddm

# vendor.somc.cacao 的 framework 相容矩陣宣告
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE += \
    vendor/sony/camera/vintf/framework_compatibility_matrix.xml
