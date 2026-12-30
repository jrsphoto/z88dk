
    SECTION code_fp_mc68882

    PUBLIC  log1p_fastcall
    EXTERN  asm_mc68882_log1p

    defc    log1p_fastcall = asm_mc68882_log1p
