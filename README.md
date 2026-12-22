# assignment2-register_analyzer.asm.

## A. Project Overview

This project demonstrates the use of x86-64 registers, memory addressing modes, processor flags, and bitwise operations using NASM assembly language.

The purpose of this project is to understand how a processor works with different register sizes, accesses memory, uses processor flags, and performs logical operations on individual bits.

The program implements:
- General-purpose register operations.
- Different register sizes and relationships.
- Register and immediate addressing.
- Direct, indirect, indexed, and displacement-based memory addressing.
- Zero Flag (ZF), Carry Flag (CF), Sign Flag (SF), and Overflow Flag (OF).
- AND, OR, XOR, and NOT operations.

## B. Register Organization

### 1. General-Purpose Registers

General-purpose registers are used to store data and perform calculations.

### 2. Register Sizes and Relationships

In x86-64, registers have different sizes:

| Size | RAX example |
|---|---|
| 64-bit | RAX |
| 32-bit | EAX |
| 16-bit | AX |
| 8-bit | AL and AH |

The smaller registers are parts of the larger register.

For example, modifying AL changes the lowest 8 bits of RAX. Modifying AX changes the lowest 16 bits.

Writing to EAX in 64-bit mode clears the upper 32 bits of RAX.

The program demonstrates this using:

```asm
mov rax, 0x123456789ABCDEF0
mov al, 0x55
mov ax, 0x1122
mov eax, 0xAABBCCDD
```

The resulting RAX values are:

| Operation | RAX |
|---|---|
| Initial value | 0x123456789ABCDEF0 |
| After modifying AL | 0x123456789ABCDE55 |
| After modifying AX | 0x123456789ABC1122 |
| After modifying EAX | 0x00000000AABBCCDD |

### 3. Special-Purpose Registers

| Register | Purpose |
|---|---|
| RIP | Stores the address of the next instruction to execute. |
| RFLAGS | Stores processor status and control flags. |
| RSP | Points to the top of the stack. |
| RBP | Commonly used as a base pointer for a stack frame. |
| CS | Code Segment register. |
| DS | Data Segment register. |
| SS | Stack Segment register. |
| ES | Extra Segment register. |

General-purpose registers are used for calculations and data operations. Special-purpose registers have specific roles in program execution and memory management.

**Screenshots:**

<img width="2880" height="1920" alt="Снимок экрана 2026-12-23 003833" src="https://github.com/user-attachments/assets/c11b1b20-ea63-44df-8a79-5f1d0f0af3b3" />

<img width="2880" height="1920" alt="Снимок экрана 2026-12-23 005131" src="https://github.com/user-attachments/assets/d87c7376-787b-415d-96a4-681c08c87af6" />

<img width="2880" height="1920" alt="Снимок экрана 2026-12-23 010321" src="https://github.com/user-attachments/assets/44b5a76d-34a4-46b3-b8b3-894bf5b367c9" />

## C. Addressing Modes

Addressing modes describe how an instruction accesses data.

### 1. Register Addressing

Register addressing uses a register as an operand.

Example:

```asm
mov rax, rbx
```

The value stored in RBX is copied into RAX.

### 2. Immediate Addressing

Immediate addressing uses a constant value directly in an instruction.

Example:

```asm
mov rcx, 100
mov rdx, 0x1234
```

The numbers are copied directly into the registers.

### 3. Direct Memory Addressing

Direct memory addressing accesses a value using its memory label.

Example:

```asm
mov rax, [numbers]
mov [first_direct], rax
```

The first array element, 10, is loaded into RAX and stored in `first_direct`.

### 4. Register Indirect Addressing

Register indirect addressing uses a register that contains a memory address.

Example:

```asm
lea rbx, [numbers]
mov rax, [rbx]
mov [first_value], rax
```

RBX stores the address of the array. The value at that address is loaded into RAX.

### 5. Based-Indexed Addressing

This method uses a base register and an index register to access an array element.

Example:

```asm
lea rbx, [numbers]
mov rcx, 2
mov rax, [rbx + rcx*8]
mov [third_value], rax
```

The program accesses the third element, which is 30.

### 6. Displacement and Indexed Addressing

A displacement is an additional constant added to a memory address.

Examples:

```asm
mov rax, [numbers + 8]
mov [second_value], rax
```

This accesses the second element.

```asm
lea rbx, [numbers]
mov rax, [rbx + 32]
mov [fifth_displacement], rax
```

This accesses the fifth element.

Each array element occupies 8 bytes because it is declared using `dq`.

The effective address is calculated as:

**Base address + Index × Scale + Displacement**

For this array, the scale is 8.

### Memory Results

| Variable | Expected value |
|---|---:|
| first_direct | 10 |
| first_value | 10 |
| second_value | 20 |
| third_value | 30 |
| fifth_value | 50 |
| fifth_displacement | 50 |

**Screenshots:**

<img width="2880" height="1920" alt="Снимок экрана 2026-12-23 011014" src="https://github.com/user-attachments/assets/2d0dbdee-749b-49e7-aff9-8bd9d9c39233" />

<img width="2880" height="1920" alt="Снимок экрана 2026-12-23 013434" src="https://github.com/user-attachments/assets/acf4d660-c9d7-41c9-8fb3-b087b0b71dbe" />

## D. Processor Flags

Processor flags are bits in the RFLAGS register that describe the result of an operation.

This project demonstrates four flags.

| Flag | Full name | Description |
|---|---|---|
| ZF | Zero Flag | Set when the result is zero. |
| CF | Carry Flag | Indicates an unsigned carry or borrow. |
| SF | Sign Flag | Reflects the most significant bit of the result. |
| OF | Overflow Flag | Indicates signed arithmetic overflow. |

### 1. Zero Flag (ZF)

```asm
mov rax, 25
sub rax, 25
```

The result is 0. Therefore, ZF becomes 1 because the result is zero.

### 2. Carry Flag (CF)

```asm
mov ax, 3
sub ax, 5
```

The result is `0xFFFE`. CF becomes 1 because unsigned subtraction requires a borrow.

### 3. Sign Flag (SF)

The same subtraction produces `0xFFFE`.

The most significant bit is 1, so SF becomes 1.

### 4. Overflow Flag (OF)

```asm
mov al, 127
add al, 1
```

The result is `0x80`.

The largest positive signed 8-bit number is 127. Adding 1 produces a value outside the signed 8-bit range, so OF becomes 1.

### Flag Analysis Table

| Operation | Result | ZF | CF | SF | OF |
|---|---|---:|---:|---:|---:|
| 25 - 25 | 0 | 1 | 0 | 0 | 0 |
| 3 - 5 (16-bit) | 0xFFFE | 0 | 1 | 1 | 0 |
| 127 + 1 (8-bit) | 0x80 | 0 | 0 | 1 | 1 |

### Difference Between Carry and Overflow

Carry is related to unsigned arithmetic. Overflow is related to signed arithmetic.

**Screenshots:**

<img width="2880" height="1920" alt="Снимок экрана 2026-12-23 015142" src="https://github.com/user-attachments/assets/8410c55d-a057-4754-9f9b-834335b8f6d6" />

<img width="2880" height="1920" alt="Снимок экрана 2026-12-23 015203" src="https://github.com/user-attachments/assets/e98191e2-0fc5-46fe-8cc3-0c8900d5d585" />

## E. Bitwise Operations

Bitwise operations work directly with individual bits.

The program uses two 8-bit values:

- `bit_a = 0x3C`
- `bit_b = 0x0F`

### Binary Representation

| Value | Binary |
|---|---|
| 0x3C | 00111100 |
| 0x0F | 00001111 |

### 1. AND Operation

AND returns 1 only when both corresponding bits are 1.

```asm
mov al, [bit_a]
and al, [bit_b]
mov [and_result], al
```

Result: `0x0C`

### 2. OR Operation

OR returns 1 when at least one corresponding bit is 1.

```asm
mov al, [bit_a]
or al, [bit_b]
mov [or_result], al
```

Result: `0x3F`

### 3. XOR Operation

XOR returns 1 when the corresponding bits are different.

```asm
mov al, [bit_a]
xor al, [bit_b]
mov [xor_result], al
```

Result: `0x33`

### 4. NOT Operation

NOT changes every bit to its opposite. A 0 becomes 1, and a 1 becomes 0.

```asm
mov al, [bit_a]
not al
mov [not_result], al
```

Result: `0xC3`

NOT does not modify the processor flags.

### Bitwise Operations Analysis

| Operation | Operand A | Operand B | Result |
|---|---|---|---|
| AND | 00111100 | 00001111 | 00001100 |
| OR | 00111100 | 00001111 | 00111111 |
| XOR | 00111100 | 00001111 | 00110011 |
| NOT | 00111100 | — | 11000011 |

### Result Table

| Operation | Result |
|---|---|
| AND | 0x0C |
| OR | 0x3F |
| XOR | 0x33 |
| NOT | 0xC3 |

**Screenshots:**

<img width="2880" height="1920" alt="Снимок экрана 2026-12-23 020812" src="https://github.com/user-attachments/assets/cfe5404d-6889-4e47-85ed-48f9ab1770b7" />

<img width="2880" height="1920" alt="Снимок экрана 2026-12-23 021728" src="https://github.com/user-attachments/assets/5d5407df-8c5c-4672-89be-9485919480aa" />

## F. Instructions to Compile and Run

### Requirements

- NASM assembler.
- SASM IDE.
- x86-64 environment.

### Steps

1. Open SASM.
2. Create or open the project.
3. Open the source file `register_analyzer.asm`.
4. Select the appropriate NASM x86-64 configuration.
5. Assemble and run the program.
6. Use the debugger to inspect registers and memory values.
7. Set breakpoints after important instructions to inspect processor flags.
8. Capture screenshots of the results.

### Source File

`src/register_analyzer.asm`

## G. Reflection

During this assignment, I learned how general-purpose registers work and how their sizes are related. I understood that changing a smaller register can affect part of a larger register. I also learned that writing to EAX clears the upper 32 bits of RAX. I also understood why processor flags are important for checking arithmetic results. Finally, I practiced AND, OR, XOR, and NOT operations and learned how they change individual bits. One of the main challenges was understanding register relationships and checking the correct flag values using the debugger.
