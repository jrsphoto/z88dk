;
; asm_mc68882_init - leave the FPU ready for its first command
;

    SECTION code_clib
    SECTION code_fp_mc68882

    INCLUDE "mc68882.inc"

    PUBLIC  asm_mc68882_init

    EXTERN  asm_mc68882_waitidle

    ; The program before this one may have been stopped in the middle of an
    ; instruction. The MC68882 only recognises an abort while an instruction
    ; is open, so abort only if it does not become idle by itself. A null
    ; primitive is not proof that it is: the FPU also answers one half way
    ; through an operand.
    ;
    ; exit  : carry clear, ready
    ;         carry set, no FPU, or it did not become idle
    ;
    ; uses  : af, b

.asm_mc68882_init
    in a,(__IO_FPU_RESPONSE_H)
    ld b,a
    in a,(__IO_FPU_RESPONSE_L)
    and b
    inc a
    scf
    ret Z                       ; all ones, there is nothing on the bus

    call asm_mc68882_waitidle
    ret NC

    xor a
    out (__IO_FPU_CONTROL_H),a
    inc a
    out (__IO_FPU_CONTROL_L),a  ; abort
    jp asm_mc68882_waitidle
