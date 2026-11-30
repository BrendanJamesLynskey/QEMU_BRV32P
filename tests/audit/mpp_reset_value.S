/* mpp_reset_value.S -- class 6: mstatus.MPP reads 0b11 straight after reset on a machine-mode-only hart. */
#include "riscv_test.h"
RVTEST_RV32U
RVTEST_CODE_BEGIN
  li      TESTNUM, 2
  csrr    a0, mstatus
  srli    a0, a0, 11
  andi    a0, a0, 3
  li      t1, 3
  bne     a0, t1, fail
  j       pass
pass:
  RVTEST_PASS
fail:
  RVTEST_FAIL

  RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN
RVTEST_DATA_END
