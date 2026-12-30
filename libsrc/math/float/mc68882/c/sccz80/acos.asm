
    SECTION code_fp_mc68882

    PUBLIC  acos
    EXTERN  asm_mc68882_acos

    ; stack = float, ret. The caller takes the float off.

.acos
    pop bc
    pop hl
    pop de
    push de
    push hl
    push bc
    jp asm_mc68882_acos
