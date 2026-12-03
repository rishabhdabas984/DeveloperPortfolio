# System Profile

| Component | Specification |
|-----------|---------------|
| CPU | AMD Ryzen 9 8940HX with Radeon Graphics, 16 cores (32 threads) |
| RAM | 7.4 GiB total, 6.8 GiB available |
| Storage | 1 TB SSD (MTFDKBA1T0QGN) |
| OS | Ubuntu 26.04.1 LTS (WSL2), kernel 6.18.58.1-microsoft-standard-WSL2 |

## Binary Number Representation

### Decimal 75 to binary

| Step | Division | Quotient | Remainder |
|------|----------|----------|-----------|
| 1 | 75 ÷ 2 | 37 | 1 |
| 2 | 37 ÷ 2 | 18 | 1 |
| 3 | 18 ÷ 2 | 9 | 0 |
| 4 | 9 ÷ 2 | 4 | 1 |
| 5 | 4 ÷ 2 | 2 | 0 |
| 6 | 2 ÷ 2 | 1 | 0 |
| 7 | 1 ÷ 2 | 0 | 1 |

Reading the remainders from bottom to top: **75 = 1001011 (binary)**

### Binary 110101 to decimal

| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
|-----|---|---|---|---|---|---|
| Weight | 32 | 16 | 8 | 4 | 2 | 1 |

(1×32) + (1×16) + (0×8) + (1×4) + (0×2) + (1×1) = 32 + 16 + 0 + 4 + 0 + 1 = **53**

### Why computers use binary

Computers use binary because their electronic circuits (transistors) have only two stable states, on and off, which map directly to 1 and 0 and make hardware simple and reliable.
