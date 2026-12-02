# Workstation System Profile

**Student:** Aryan Rajput (Roll No: 2601010074)  
**University:** K.R. Mangalam University — Batch 2026–2030  

## Hardware & Operating System Specifications

| Component | Specification |
| :--- | :--- |
| CPU Model Name and Number of Cores | 13th Gen Intel(R) Core(TM) i7-13620H (8 Cores per socket, 16 Logical CPUs / 2 Threads per core) |
| Total RAM and Available RAM | Total: 7.6Gi \| Available: 7.0Gi |
| Primary Storage Size and Type | 1T Virtual Disk (`/dev/sdd`, 1007G WSL2 ext4 root filesystem; host drive `C:\` 450G) |
| Operating System Name and Kernel Version | Ubuntu 26.04.1 LTS — Linux 6.18.58.1-microsoft-standard-WSL2 x86_64 GNU/Linux |

---

## Binary Number Representation

### 1. Decimal `75` to Binary (Repeated Division by 2)

Divide `75` repeatedly by `2` and record each quotient and remainder until the quotient reaches `0`:

- `75 ÷ 2 = 37` remainder `1` (Least Significant Bit)
- `37 ÷ 2 = 18` remainder `1`
- `18 ÷ 2 = 9` remainder `0`
- `9 ÷ 2 = 4` remainder `1`
- `4 ÷ 2 = 2` remainder `0`
- `2 ÷ 2 = 1` remainder `0`
- `1 ÷ 2 = 0` remainder `1` (Most Significant Bit)

Reading the remainders from bottom to top:

**75₁₀ = 1001011₂**

*(Verification: `64 + 8 + 2 + 1 = 75`)*

---

### 2. Binary `110101` to Decimal (Positional Weight Method)

Assign powers of `2` from right (`2⁰`) to left (`2⁵`) for each bit of `110101`:

| Bit Position | 5 | 4 | 3 | 2 | 1 | 0 |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **Binary Digit** | `1` | `1` | `0` | `1` | `0` | `1` |
| **Positional Weight** | `2⁵ = 32` | `2⁴ = 16` | `2³ = 8` | `2² = 4` | `2¹ = 2` | `2⁰ = 1` |
| **Contribution** | `1 × 32 = 32` | `1 × 16 = 16` | `0 × 8 = 0` | `1 × 4 = 4` | `0 × 2 = 0` | `1 × 1 = 1` |

Summing all contributions:

`32 + 16 + 0 + 4 + 0 + 1 = 53`

**110101₂ = 53₁₀**

---

### 3. Why Computers Use Binary Internally

Computers use binary internally because digital hardware relies on microscopic transistor switches that reliably represent two distinct voltage states—OFF (`0`) and ON (`1`)—making computation, storage, and noise immunity far simpler and more dependable than multi-level signals.
