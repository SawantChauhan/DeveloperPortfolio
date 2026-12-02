# System Profile

| Component | Specification |
| :--- | :--- |
| CPU Model Name & Cores | 13th Gen Intel(R) Core(TM) i5-13420H (12 logical CPUs / 6 cores, 2 threads per core) |
| Total & Available RAM | 7.6Gi total / 7.1Gi available (2.0Gi swap) |
| Primary Storage (Size & Type) | 1T virtual disk (`sdd` on WSL2; host SSD) |
| OS Name & Kernel Version | GNU/Linux (WSL2) — Kernel 6.18.58.1-microsoft-standard-WSL2 |

## Binary Number Representation

### Decimal 75 to Binary
- 75 ÷ 2 = 37 remainder 1
- 37 ÷ 2 = 18 remainder 1
- 18 ÷ 2 = 9 remainder 0
- 9 ÷ 2 = 4 remainder 1
- 4 ÷ 2 = 2 remainder 0
- 2 ÷ 2 = 1 remainder 0
- 1 ÷ 2 = 0 remainder 1

Reading the remainders from bottom to top gives **1001011** (or `01001011` as 8 bits).

### Binary 110101 to Decimal
- (1 × 2⁵) + (1 × 2⁴) + (0 × 2³) + (1 × 2²) + (0 × 2¹) + (1 × 2⁰)
- = (1 × 32) + (1 × 16) + (0 × 8) + (1 × 4) + (0 × 2) + (1 × 1)
- = 32 + 16 + 0 + 4 + 0 + 1
- = **53**

### Why Computers Use Binary Internally
Electronic circuits reliably distinguish between two voltage states (on/off), making binary (base-2) simpler, faster, and more noise-resistant than multi-state representations.