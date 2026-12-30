# MC68882 floating point

IEEE single precision floating point on a Motorola MC68881 or MC68882, wired
as an 8 bit peripheral. It is for the classic library and sccz80, on the z80
and z180.

```
zcc +cpm -clib=z180 --math-mc68882 program.c -o program -create-app
```

The FPU has 32 I/O ports. They start at 0x40 unless the program is built with
another base:

```
-pragma-define:IO_MC68882_BASE_PORT=0x60
```

## State

Done: add, subtract, multiply, divide, the comparisons, and conversion to and
from the integer types.

Not done: the functions in `math.h`, `printf` and `scanf` of floats, sdcc, and
the new library.

## Notes

- Comparisons, negation, and most multiplications by a power of 2 do not use
  the FPU, because sending it the numbers takes longer than the work.
- The FPU is made ready before `main()`. There is no function to call.
- If the FPU does not answer, the result is a NaN. An operation waits for
  32768 polls before it gives up.
- An interrupt handler must not use floating point while the program does.

## Speed

Measured on a Z180 at 18.432 MHz with an MC68882 at 25 MHz, against math32
built with `-clib=z180`:

| | MC68882 | math32 |
|---|---:|---:|
| add | 70.0 us | 29.2 us |
| multiply | 70.0 us | 58.4 us |
| divide | 74.6 us | 242.5 us |

## Emulator

`z88dk-ticks -fpu 40` adds an MC68882 at port 0x40, and `-fputrace` prints
every access to it. The emulator does not model the time the FPU takes to
work, so real programs take longer than ticks says.
