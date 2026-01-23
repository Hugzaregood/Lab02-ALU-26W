Name: Nicholas Castellanos Email: ncast094@ucr.edu

Table with added dec values:

| #  | ALU Op | Funct (hex) | Operation | A (hex)    | A (dec) | B (hex)    | B (dec) | Result (hex) | Result (dec) | Zero |
| -- | ------ | ----------- | --------- | ---------- | ------- | ---------- | ------- | ------------ | ------------ | ---- |
| 1  | 10     | 0x24        | AND       | 0x1111     | 4369    | 0xffff     | 65535   | 0x1111       | 4369         | 0    |
| 2  | 10     | 0x24        | AND       | 0x0000     | 0       | 0xffff     | 65535   | 0x0000       | 0            | 1    |
| 3  | 10     | 0x25        | OR        | 0x1111     | 4369    | 0xffff     | 65535   | 0xffff       | 65535        | 0    |
| 4  | 10     | 0x25        | OR        | 0x0000     | 0       | 0x0000     | 0       | 0x0000       | 0            | 1    |
| 5  | 10     | 0x20        | ADD       | 0x0001     | 1       | 0xffff     | 65535   | 0x10000      | 65536        | 0    |
| 6  | 10     | 0x20        | ADD       | 0x1111     | 4369    | 0xffff     | 65535   | 0x11110      | 69904        | 0    |
| 7  | 10     | 0x20        | ADD       | 0x0001     | 1       | 0xffffffff | -1      | 0x0000       | 0            | 1    |
| 8  | 10     | 0x20        | ADD       | 0x0001     | 1       | 0xfffffffe | -2      | 0xffffffff   | -1           | 0    |
| 9  | 10     | 0x22        | SUB       | 0x0001     | 1       | 0xffffffff | -1      | 0x0002       | 2            | 0    |
| 10 | 10     | 0x22        | SUB       | 0xffffffff | -1      | 0x0001     | 1       | 0xfffffffe   | -2           | 0    |
| 11 | 10     | 0x22        | SUB       | 0xffffffff | -1      | 0xffffffff | -1      | 0x0000       | 0            | 1    |
| 12 | 10     | 0x22        | SUB       | 0x0001     | 1       | 0x0001     | 1       | 0x0000       | 0            | 1    |
| 13 | 10     | 0x2A        | SLT       | 0x0002     | 2       | 0x0002     | 2       | 0x0000       | 0            | 1    |
| 14 | 10     | 0x2A        | SLT       | 0x0002     | 2       | 0x0001     | 1       | 0x0000       | 0            | 1    |
| 15 | 10     | 0x2A        | SLT       | 0x0001     | 1       | 0x0002     | 2       | 0x0001       | 1            | 0    |
| 16 | 10     | 0x2A        | SLT       | 0xffffffff | -1      | 0x0001     | 1       | 0x0001       | 1            | 0    |
| 17 | 10     | 0x2A        | SLT       | 0x0001     | 1       | 0xffffffff | -1      | 0x0000       | 0            | 1    |
| 18 | 10     | 0x27        | NOR       | 0x1111     | 4369    | 0xffff     | 65535   | 0xffff0000   | -65536       | 0    |
| 19 | 10     | 0x27        | NOR       | 0x0000     | 0       | 0x0000     | 0       | 0xffffffff   | -1           | 0    |
| 20 | 00     | —           | ADD       | 0x0001     | 1       | 0xffff     | 65535   | 0x10000      | 65536        | 0    |
| 21 | 01     | —           | SUB       | 0xffff     | 65535   | 0x0001     | 1       | 0xfffe       | 65534        | 0    |
| 22 | 01     | —           | SUB       | 0x0001     | 1       | 0x0001     | 1       | 0x0000       | 0            | 1    |

I reworte the hex numbers to dec using signed 32-bit twos complement values. The zero flag is asserted whenever the result equals zero.
Overall however any issues that I experienced were not too many in this lab. The only issue is Digital on windows not being able to locate Icarus Verilog, 
so all final testing I did was performed in GitHub Codespaces, which I believe still matches the Gradescope environment.

