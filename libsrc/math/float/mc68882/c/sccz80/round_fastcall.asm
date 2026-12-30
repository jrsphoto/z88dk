
    SECTION code_fp_mc68882

    PUBLIC  round_fastcall
    EXTERN  asm_mc68882_round

    defc    round_fastcall = asm_mc68882_round
