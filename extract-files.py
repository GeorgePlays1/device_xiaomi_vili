#!/usr/bin/env -S PYTHONPATH=../../../tools/extract-utils python3
from extract_utils.fixups_blob import blob_fixup, blob_fixups_user_type
from extract_utils.fixups_lib import lib_fixups
from extract_utils.main import ExtractUtils, ExtractUtilsModule

blob_fixups: blob_fixups_user_type = {
    ('vendor/lib/libmialgoengine.so', 'vendor/lib64/hw/camera.qcom.so', 'vendor/lib64/libmialgoengine.so', ): blob_fixup()
        .add_needed('libprocessgroup_shim.so'),
}

module = ExtractUtilsModule(
    'vili',
    'xiaomi',
    blob_fixups=blob_fixups,
    lib_fixups=lib_fixups,
    namespace_imports=[
        'device/xiaomi/sm8350-common', 'vendor/xiaomi/sm8350-common',
        'hardware/qcom-caf/common/libqti-perfd-client',
        'hardware/qcom-caf/sm8350',
        'hardware/qcom-caf/wlan',
        'hardware/xiaomi',
        'vendor/qcom/opensource/commonsys/display',
        'vendor/qcom/opensource/commonsys-intf/display',
        'vendor/qcom/opensource/dataservices',
        'vendor/qcom/opensource/display',
    ],
)

if __name__ == '__main__':
    ExtractUtils.device_with_common(module, 'sm8350-common', module.vendor).run()
