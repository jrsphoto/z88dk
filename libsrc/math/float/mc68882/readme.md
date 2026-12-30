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

Done: arithmetic, comparisons, conversion to and from the integer types,
everything in `math.h`, and `printf`, `scanf`, `atof` and `strtod` of floats.

Not done: sdcc, and the new library.

## Notes

- Comparisons, negation, and most multiplications by a power of 2 do not use
  the FPU, because sending it the numbers takes longer than the work.
- `hypot`, `pow`, `atan2`, `asinh`, `acosh` and `poly` keep their working values
  in the FPU, in 64 bits, and round once at the end. `poly` sends each
  coefficient once.
- `fabs`, `fmin`, `fmax`, `frexp`, `trunc` and `fpclassify` do not use the FPU.
- `trunc`, `rint`, `log1p`, `expm1` and `remainder` are functions here and not
  macros.
- Subnormal floats are kept, so `exp(-100)` is 3.78e-44 and not 0.
- `sin`, `cos` and `tan` are right up to about 1.3e11. Beyond that the pi in the
  FPU is too short and the error grows, until at 7e19 nothing is left.
- Text has up to 9 digits, enough to get the same float back. `%g` picks its
  form before it rounds, so 0.0001 prints as 1e-04: as a float it is slightly
  less than that.
- The FPU is made ready before `main()`. There is no function to call.
- If the FPU does not answer, the result is a NaN. An operation waits for
  32768 polls before it gives up. Printing a number needs the FPU as well, and
  without one the digits are wrong.
- An interrupt handler must not use floating point while the program does.

## Speed

Measured on a Z180 at 18.432 MHz with an MC68882 at 25 MHz, against math32
built with `-clib=z180`. Both are called from C.

| | MC68882 | math32 |
|---|---:|---:|
| add | 65.8 us | 25.4 us |
| multiply | 65.8 us | 54.6 us |
| divide | 70.6 us | 238.4 us |
| sqrt | 45.4 us | 624.0 us |
| sin | 53.0 us | 686.2 us |
| cos | 53.0 us | 807.6 us |
| tan | 56.8 us | 1749.2 us |
| asin | 60.6 us | 1789.8 us |
| atan | 53.8 us | 687.0 us |
| atan2 | 110.4 us | 1074.8 us |
| sinh | 64.4 us | 1570.8 us |
| tanh | 64.4 us | 1854.2 us |
| asinh | 169.4 us | 2462.4 us |
| exp | 56.8 us | 1261.4 us |
| exp10 | 56.8 us | 1112.2 us |
| log | 60.6 us | 1351.2 us |
| log10 | 60.6 us | 1641.6 us |
| pow | 129.8 us | 3081.0 us |
| hypot | 133.2 us | 731.6 us |
| fmod | 69.6 us | 519.8 us |
| floor | 16.4 us | 15.8 us |
| round | 79.8 us | 184.4 us |
| fmax | 42.2 us | 29.2 us |
| modf | 93.6 us | 109.0 us |
| poly, 7th degree | 377.8 us | 598.2 us |
| ftoa, 6 places | 383.2 us | 521.0 us |
| atof, 6 digits | 1062.2 us | 1087.4 us |

## Emulator

`z88dk-ticks -fpu 40` adds an MC68882 at port 0x40, and `-fputrace` prints
every access to it. The emulator does not model the time the FPU takes to
work, so real programs take longer than ticks says.
