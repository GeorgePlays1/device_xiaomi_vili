#!/usr/bin/env -S PYTHONPATH=../../../tools/extract-utils python3
from extract_utils.main import ExtractUtils, ExtractUtilsModule

module = ExtractUtilsModule(
    'vili',
    'xiaomi',
    namespace_imports=[
        'device/xiaomi/sm8350-common',
        'vendor/xiaomi/sm8350-common',
        'hardware/qcom-caf/common/libqti-perfd-client',
    ],
)

if __name__ == '__main__':
    ExtractUtils.device_with_common(module, 'sm8350-common', module.vendor).run()
