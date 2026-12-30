;
; Coprocessor interface registers of an MC68881 or MC68882 wired as an 8 bit
; peripheral (SIZE low, A0 used). The most significant byte is at the lower
; address.
;
; The base port is resolved when a program is linked. The default is in
; lib/crt/classic/crt_rules_mc68882.inc, override it with
; -pragma-define:IO_MC68882_BASE_PORT=nn
;

    EXTERN  __IO_MC68882_BASE_PORT

defc    __IO_FPU_RESPONSE_H = __IO_MC68882_BASE_PORT + 0x00  ; read
defc    __IO_FPU_RESPONSE_L = __IO_MC68882_BASE_PORT + 0x01
defc    __IO_FPU_CONTROL_H  = __IO_MC68882_BASE_PORT + 0x02  ; write
defc    __IO_FPU_CONTROL_L  = __IO_MC68882_BASE_PORT + 0x03
defc    __IO_FPU_COMMAND_H  = __IO_MC68882_BASE_PORT + 0x0A  ; write
defc    __IO_FPU_COMMAND_L  = __IO_MC68882_BASE_PORT + 0x0B
defc    __IO_FPU_OPERAND_0  = __IO_MC68882_BASE_PORT + 0x10  ; read and write
defc    __IO_FPU_OPERAND_1  = __IO_MC68882_BASE_PORT + 0x11
defc    __IO_FPU_OPERAND_2  = __IO_MC68882_BASE_PORT + 0x12
defc    __IO_FPU_OPERAND_3  = __IO_MC68882_BASE_PORT + 0x13

; Response primitives, most significant byte with come again (bit 7) masked off
defc    __FPU_PRIM_NULL     = 0x08          ; bit 0 is IA, mask it too
defc    __FPU_PRIM_TO_FPU   = 0x15          ; the FPU wants 4 bytes or fewer
defc    __FPU_PRIM_FROM_FPU = 0x31          ; the FPU has 4 bytes or fewer

defc    __FPU_NULL_PF_BIT   = 1             ; null, low byte: nothing running

; Command words, most significant byte. FP0 is always the register.
defc    __FPU_CMD_LONG_IN   = 0x40          ; <op>.L <ea>,FP0
defc    __FPU_CMD_SINGLE_IN = 0x44          ; <op>.S <ea>,FP0
defc    __FPU_CMD_LONG_OUT  = 0x60          ; FMOVE.L FP0,<ea>
defc    __FPU_CMD_SINGLE_OUT= 0x64          ; FMOVE.S FP0,<ea>

; Command words, least significant byte: the operation
defc    __FPU_OP_FMOVE      = 0x00
defc    __FPU_OP_FINTRZ     = 0x03
defc    __FPU_OP_FDIV       = 0x20
defc    __FPU_OP_FADD       = 0x22
defc    __FPU_OP_FMUL       = 0x23
defc    __FPU_OP_FSUB       = 0x28

; Results of asm_mc68882_compare_callee, one bit each
defc    __FPU_CMP_EQ        = 0x01
defc    __FPU_CMP_LT        = 0x02
defc    __FPU_CMP_GT        = 0x04
defc    __FPU_CMP_UN        = 0x08          ; unordered, one of them is a NaN
