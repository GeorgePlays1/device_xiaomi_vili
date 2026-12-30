#!/usr/bin/env bash
set -e

export DEVICE=vili
export DEVICE_COMMON=sm8350-common
export VENDOR=xiaomi
export VENDOR_COMMON=${VENDOR}

MY_DIR="${BASH_SOURCE%/*}"
if [[ ! -d "${MY_DIR}" ]]; then MY_DIR="${PWD}"; fi

exec "${MY_DIR}/../../${VENDOR_COMMON}/${DEVICE_COMMON}/extract-files.sh" "$@"
