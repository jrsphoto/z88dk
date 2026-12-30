;
; asm_mc68882_neg - change the sign
;

    SECTION code_clib
    SECTION code_fp_mc68882

    PUBLIC  asm_mc68882_neg

    ; enter : dehl = IEEE float
    ;
    ; exit  : dehl = -float
    ;
    ; uses  : af, d

.asm_mc68882_neg
    ld a,d
    xor 0x80
    ld d,a
    ret
