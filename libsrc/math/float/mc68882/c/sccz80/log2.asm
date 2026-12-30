
    SECTION code_fp_mc68882

    PUBLIC  log2
    EXTERN  asm_mc68882_log2

    ; stack = float, ret. The caller takes the float off.

.log2
    pop bc
    pop hl
    pop de
    push de
    push hl
    push bc
    jp asm_mc68882_log2
