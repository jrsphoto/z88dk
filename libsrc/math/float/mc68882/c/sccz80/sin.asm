
    SECTION code_fp_mc68882

    PUBLIC  sin
    EXTERN  asm_mc68882_sin

    ; stack = float, ret. The caller takes the float off.

.sin
    pop bc
    pop hl
    pop de
    push de
    push hl
    push bc
    jp asm_mc68882_sin
