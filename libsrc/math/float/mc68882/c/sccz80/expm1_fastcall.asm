
    SECTION code_fp_mc68882

    PUBLIC  expm1_fastcall
    EXTERN  asm_mc68882_expm1

    defc    expm1_fastcall = asm_mc68882_expm1
