/* misa_value.S -- class 8: misa is present and reads MXL=1 (RV32) with I, M and C set. */
#include "riscv_test.h"
RVTEST_RV32U
RVTEST_CODE_BEGIN
  li      TESTNUM, 2
  csrr    a0, misa
  srli    a1, a0, 30
  li      t1, 1
  bne     a1, t1, fail            # MXL = 1
  li      TESTNUM, 3
  li      t1, 0x1104              # I (bit 8), M (bit 12), C (bit 2)
  and     a1, a0, t1
  bne     a1, t1, fail
  j       pass
pass:
  RVTEST_PASS
fail:
  RVTEST_FAIL

  RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN
RVTEST_DATA_END
