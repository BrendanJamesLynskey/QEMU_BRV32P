/* mpp_mret_before_trap.S -- class 6: an MRET before any trap must stay in machine mode (the only mode there is):
 * mstatus.MPP must read 0b11, so the MRET returns to M and the CSR read at the target does not trap. */
#include "riscv_test.h"
RVTEST_RV32U
RVTEST_CODE_BEGIN
  li      TESTNUM, 2
  la      t0, target
  csrw    mepc, t0
  mret
  j       fail
target:
  csrr    a0, mstatus             # traps (illegal instruction) if the MRET dropped to U-mode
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
