;
; asm_mc68882_inv - reciprocal
;

    SECTION code_clib
    SECTION code_fp_mc68882

    PUBLIC  asm_mc68882_inv

    EXTERN  asm_mc68882_fdiv_callee

    ; enter : dehl = IEEE float x
    ;
    ; exit  : dehl = 1 / x
    ;
    ; uses  : af, bc, de, hl, bc', de', hl'

.asm_mc68882_inv
    ld bc,0x3F80
    push bc
    ld bc,0
    push bc
    call asm_mc68882_fdiv_callee
    ret
