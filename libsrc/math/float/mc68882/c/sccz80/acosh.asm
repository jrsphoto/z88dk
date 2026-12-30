
    SECTION code_fp_mc68882

    PUBLIC  acosh
    EXTERN  asm_mc68882_acosh

    ; stack = float, ret. The caller takes the float off.

.acosh
    pop bc
    pop hl
    pop de
    push de
    push hl
    push bc
    jp asm_mc68882_acosh
