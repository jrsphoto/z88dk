
    SECTION code_fp_mc68882

    PUBLIC  l_f32_negate
    EXTERN  asm_mc68882_neg

    defc    l_f32_negate = asm_mc68882_neg
