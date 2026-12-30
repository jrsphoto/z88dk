
    SECTION code_fp_mc68882

    PUBLIC  l_f32_mul
    EXTERN  asm_mc68882_fmul_callee

    defc    l_f32_mul = asm_mc68882_fmul_callee
