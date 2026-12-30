;
; asm_mc68882_fstore, asm_mc68882_lstore - fetch FP0 from the FPU
;

    SECTION code_clib
    SECTION code_fp_mc68882

    INCLUDE "mc68882.inc"

    PUBLIC  asm_mc68882_fstore
    PUBLIC  asm_mc68882_lstore

    EXTERN  asm_mc68882_waitidle
    EXTERN  asm_mc68882_nan

    ; asm_mc68882_fstore: exit dehl = FP0 as an IEEE float
    ; asm_mc68882_lstore: exit dehl = FP0 as a signed long
    ;
    ; If the FPU does not answer the result is the bit pattern of a NaN.
    ;
    ; uses  : af, bc, de, hl

.asm_mc68882_fstore
    ld c,__FPU_CMD_SINGLE_OUT
    jr store

.asm_mc68882_lstore
    ld c,__FPU_CMD_LONG_OUT

.store
    call asm_mc68882_waitidle
    jp C,asm_mc68882_nan

    ld a,c
    out (__IO_FPU_COMMAND_H),a
    xor a
    out (__IO_FPU_COMMAND_L),a

    ld c,a                      ; 256 tries
.request
    in a,(__IO_FPU_RESPONSE_H)
    and 0x7F
    ld b,a
    in a,(__IO_FPU_RESPONSE_L)
    cp 4                        ; bytes ready
    jr NZ,again
    ld a,b
    cp __FPU_PRIM_FROM_FPU
    jr NZ,again

    in a,(__IO_FPU_OPERAND_0)
    ld d,a
    in a,(__IO_FPU_OPERAND_1)
    ld e,a
    in a,(__IO_FPU_OPERAND_2)
    ld h,a
    in a,(__IO_FPU_OPERAND_3)
    ld l,a
    ret

.again
    dec c
    jr NZ,request
    jp asm_mc68882_nan
