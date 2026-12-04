# System Profile & Binary Number Representation

## Workstation Hardware & OS Specifications

| Component | Specification |
| :--- | :--- |
| CPU Model Name and Number of Cores | AMD EPYC 7763 64-Core Processor (2 cores) |
| Total RAM and Available RAM | 7.8Gi total / 5.8Gi available |
| Primary Storage Size and Type | 30G (HDD - sda) |
| Operating System Name and Kernel Version | Ubuntu 24.04.5 LTS \| Kernel 6.8.0-1070-azure |

---

## Binary Number Representation

### 1. Decimal `75` to Binary (Repeated Division by 2)

Divide `75` repeatedly by `2` and record the quotient and remainder at each step:

- `75 ÷ 2 = 37` remainder **1** (LSB)
- `37 ÷ 2 = 18` remainder **1**
- `18 ÷ 2 = 9` remainder **0**
- `9 ÷ 2 = 4` remainder **1**
- `4 ÷ 2 = 2` remainder **0**
- `2 ÷ 2 = 1` remainder **0**
- `1 ÷ 2 = 0` remainder **1** (MSB)

Reading the remainders from bottom to top:

**`75₁₀ = 1001011₂`**

*(Verification: 64 + 0 + 0 + 8 + 0 + 2 + 1 = 75)*

---

### 2. Binary `110101` to Decimal (Positional Weight Method)

Each bit from right to left represents an increasing power of 2 ($2^0$ through $2^5$):

| Bit Position | $2^5$ (32) | $2^4$ (16) | $2^3$ (8) | $2^2$ (4) | $2^1$ (2) | $2^0$ (1) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **Binary Digit** | 1 | 1 | 0 | 1 | 0 | 1 |
| **Value** | $1 \times 32 = 32$ | $1 \times 16 = 16$ | $0 \times 8 = 0$ | $1 \times 4 = 4$ | $0 \times 2 = 0$ | $1 \times 1 = 1$ |

Sum of positional values:

$$32 + 16 + 0 + 4 + 0 + 1 = 53$$

**`110101₂ = 53₁₀`**

---

### 3. Why Computers Use Binary Internally

Computers use binary internally because digital hardware is built from millions of tiny transistor switches that reliably represent two distinct voltage states—**ON (1)** and **OFF (0)**—making storage and logic operations fast, simple, and resistant to electrical noise.
