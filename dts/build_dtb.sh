#!/bin/sh
dtc -O dtb -o riscv_em64_nommu_linux.dtb riscv_em64_nommu_linux.dts
dtc -O dtb -o riscv_em32_nommu_linux.dtb riscv_em32_nommu_linux.dts
dtc -O dtb -o riscv_em32_mmu_linux.dtb riscv_em32_mmu_linux.dts
