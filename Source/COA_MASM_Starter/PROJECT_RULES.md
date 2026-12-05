# MASM-P05 — Project Rules

## 1. Project Overview

**Project Name:** Binary Data Decoder and Accumulation Tracer  
**Language:** MASM (x86 / IA-32)  
**Environment:** Visual Studio 2022, Irvine32 Library

The project converts an 8-bit binary string into its decimal value, records every intermediate accumulation result, and displays the final results.

## 2. Project Structure

```text
COA_MASM_Starter/
├── Main.asm
├── COAOutput.inc
├── Modules/
│   ├── BinaryConversion.asm
│   ├── Accumulation.asm
│   └── Output.asm
└── PROJECT_RULES.md
```

## 3. Shared Variables

All shared variables must be declared only in `Main.asm`.

| Variable | Type | Purpose |
|---|---|---|
| `binaryString` | BYTE[9] | 8 binary characters + null terminator |
| `binaryDigits` | BYTE[8] | Converted numeric digits (0 or 1) |
| `partialValues` | WORD[8] | Intermediate accumulation values |
| `decodedValue` | WORD | Final decoded value |

Do not rename, redeclare, or change the types or sizes of these variables.

## 4. Module Responsibilities

| File | Procedure | Responsibility |
|---|---|---|
| `BinaryConversion.asm` | `ConvertBinary` | Convert ASCII characters into numeric digits |
| `Accumulation.asm` | `CalculateAccumulation` | Calculate and store intermediate and final values |
| `Output.asm` | `DisplayResults` | Display all required project results |

## 5. Procedure Interfaces

Each module must define exactly its assigned procedure:

- `ConvertBinary PROC ... ConvertBinary ENDP`
- `CalculateAccumulation PROC ... CalculateAccumulation ENDP`
- `DisplayResults PROC ... DisplayResults ENDP`

Procedures must return using `RET`.

Do not add `main PROC`, `END main`, or duplicate shared variable declarations inside module files.

## 6. Main Execution Order

`Main.asm` controls the execution order:

1. Call `ConvertBinary`.
2. Call `CalculateAccumulation`.
3. Reach the `resultsReady` breakpoint.
4. Call `DisplayResults`.
5. Exit the program.

Do not change this order without team approval.

## 7. Assembly Restrictions

Follow the instructor's project restrictions.

- Do not use `MUL`, `DIV`, shifts, rotates, or bitwise instructions.
- Do not use `CMP` or `TEST`.
- Do not use conditional jumps.
- Use only permitted instructions and approved Irvine32 routines.
- Do not implement the algorithm in another programming language.

Check the official assignment sheet if an instruction's status is unclear.

## 8. Output Rules

- Use the instructor-provided `COAOutput.inc`.
- Do not modify `COAOutput.inc`.
- Use `COA_PrintText` and `COA_PrintArray` for the required output.
- Keep output operations inside `DisplayResults`.

## 9. GitHub Collaboration Rules

1. Do not modify another member's assigned module without coordination.
2. Do not rename shared variables or procedures.
3. Test your module before submitting it.
4. Commit only the files related to your task.
5. Pull the latest project version before starting work.
6. Inform the project leader when your module is ready for integration.

## 10. Final Integration

The project leader is responsible for:

- Reviewing submitted modules.
- Integrating changes into `Main.asm`.
- Building and running the complete project.
- Running the required test cases.
- Preparing the final submission.
