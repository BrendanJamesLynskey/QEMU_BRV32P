/* mepc_bit1_with_c.S -- class 1: with C present mepc keeps bit 1 and drops only bit 0. */
#include "riscv_test.h"
RVTEST_RV32U
RVTEST_CODE_BEGIN
  li      TESTNUM, 2
  li      t0, 0x103
  csrw    mepc, t0
  csrr    a0, mepc
  li      t1, 0x102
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
