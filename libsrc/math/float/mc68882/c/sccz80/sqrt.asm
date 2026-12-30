
    SECTION code_fp_mc68882

    PUBLIC  sqrt
    EXTERN  asm_mc68882_sqrt

    ; stack = float, ret. The caller takes the float off.

.sqrt
    pop bc
    pop hl
    pop de
    push de
    push hl
    push bc
    jp asm_mc68882_sqrt
