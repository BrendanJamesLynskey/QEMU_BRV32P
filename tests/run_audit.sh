#!/usr/bin/env bash
# run_audit.sh -- directed tests for the BRV32P bug classes on the model.
# Env: QEMU (default build/qemu/qemu-system-riscv32), CORE_REPO (a RISCV_RV32IMC_5stage checkout), CROSS.
# Runs tests/audit/*.S with the core repo's env and linker script, as tests/run_isa.sh does.
HERE="$(cd "$(dirname "$0")" && pwd)"; ROOT="$(dirname "$HERE")"
QEMU="${QEMU:-$ROOT/build/qemu/qemu-system-riscv32}"; CORE_REPO="${CORE_REPO:-$ROOT/../RISCV_RV32IMC_5stage}"
CROSS="${CROSS:-riscv64-unknown-elf-}"; B="$HERE/build/audit"; mkdir -p "$B"
for f in "$HERE"/audit/*.S; do
  n="$(basename "$f" .S)"
  "${CROSS}gcc" -march=rv32imc_zicsr_zifencei -mabi=ilp32 -static -mcmodel=medany -nostdlib -nostartfiles -I "$CORE_REPO/tests/isa/env" -I "$CORE_REPO/tests/isa/riscv-tests/isa/macros/scalar" \
     -T "$CORE_REPO/tests/isa/env/link.ld" "$f" -o "$B/$n.elf" || { echo "BUILD FAIL $n"; continue; }
  timeout 30 "$QEMU" -M brv32p -display none -monitor none -serial none -no-reboot -icount shift=3 -kernel "$B/$n.elf" >/dev/null 2>&1
  rc=$?; [ $rc -eq 0 ] && echo "PASS $n" || echo "FAIL $n (test case $rc)"
done
