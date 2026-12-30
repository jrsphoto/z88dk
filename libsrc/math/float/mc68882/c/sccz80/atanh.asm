
    SECTION code_fp_mc68882

    PUBLIC  atanh
    EXTERN  asm_mc68882_atanh

    ; stack = float, ret. The caller takes the float off.

.atanh
    pop bc
    pop hl
    pop de
    push de
    push hl
    push bc
    jp asm_mc68882_atanh
