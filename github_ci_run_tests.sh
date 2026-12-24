#!/bin/sh

set -e

ROOT_DIR=${PWD}
DEFAULT_PATH=${PATH}
TOOLCHAIN_BASE_DIR=/opt/local
TOOLCHAIN_GCC_VERSION=16

TOOLCHAIN_DIR32=${TOOLCHAIN_BASE_DIR}/cross-tool-riscv32-baremetal-gcc${TOOLCHAIN_GCC_VERSION}/
cd ${ROOT_DIR}
cd build32 && export PATH=${PWD}:${DEFAULT_PATH}
if [ ! -x "${TOOLCHAIN_DIR32}/bin/riscv32-none-elf-gcc" ]; then
    echo "error: RV32 toolchain not found at ${TOOLCHAIN_DIR32}" >&2
    exit 1
fi
cd "${TOOLCHAIN_DIR32}/bin" && export PATH="${PWD}:${PATH}"

riscv32-none-elf-gcc --version

cd ${ROOT_DIR}/riscv-test-scripts
./build_riscv_em_tests.sh 32 ${ROOT_DIR}/dts/riscv_em32_nommu_linux.dtb


TOOLCHAIN_DIR64=${TOOLCHAIN_BASE_DIR}/cross-tool-riscv64-baremetal-gcc${TOOLCHAIN_GCC_VERSION}/
cd ${ROOT_DIR}
cd build64 && export PATH=${PWD}:${DEFAULT_PATH}
if [ ! -x "${TOOLCHAIN_DIR64}/bin/riscv64-none-elf-gcc" ]; then
    echo "error: RV64 toolchain not found at ${TOOLCHAIN_DIR64}" >&2
    exit 1
fi
cd "${TOOLCHAIN_DIR64}/bin" && export PATH="${PWD}:${PATH}"

riscv64-none-elf-gcc --version

cd ${ROOT_DIR}/riscv-test-scripts
./build_riscv_em_tests.sh 64 ${ROOT_DIR}/dts/riscv_em64_nommu_linux.dtb
