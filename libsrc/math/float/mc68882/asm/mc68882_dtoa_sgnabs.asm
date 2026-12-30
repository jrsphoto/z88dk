;
; __dtoa_sgnabs - take the sign off a float
;

    SECTION code_clib
    SECTION code_fp_mc68882

    PUBLIC  __dtoa_sgnabs

    ; enter : dehl' = IEEE float x
    ;
    ; exit  : dehl' = |x|
    ;         a = 1 if x was negative, 0 if not
    ;
    ; uses  : af

.__dtoa_sgnabs
    exx
    ld a,d
    res 7,d
    exx
    rlca
    and 1
    ret
