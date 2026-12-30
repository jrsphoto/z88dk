
    SECTION code_fp_mc68882

    PUBLIC  tanh
    EXTERN  asm_mc68882_tanh

    ; stack = float, ret. The caller takes the float off.

.tanh
    pop bc
    pop hl
    pop de
    push de
    push hl
    push bc
    jp asm_mc68882_tanh
