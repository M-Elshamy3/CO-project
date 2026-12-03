# MASM Mini-Project Submission

## Project Information

- Project ID: MASM-P01
- Project title: Sensor Calibration and Deviation Analyzer
- Team number: [FILL IN: Team NN]

## Team Members

| Student name | Student ID | Main contribution |
|---|---|---|
| [FILL IN: Student 1 Name] | [FILL IN: ID] | [FILL IN: Contribution] |
| [FILL IN: Student 2 Name] | [FILL IN: ID] | [FILL IN: Contribution] |
| [FILL IN: Student 3 Name] | [FILL IN: ID] | [FILL IN: Contribution] |
| [FILL IN: Student 4 Name] | [FILL IN: ID] | [FILL IN: Contribution] |

## Application Overview

This 32-bit x86 MASM console application calibrates four signed 8-bit temperature sensor readings (`rawReadings`) using a signed 8-bit systematic offset (`correction`), computes each corrected reading's signed deviation from a signed 16-bit target (`referenceValue`), accumulates the total signed deviation across all four readings, stores all results in named 32-bit memory variables, and prints the formatted console report.

## Implementation Summary

The program follows the four-stage COA MASM architecture in `Main.asm` using only Chapter 1–4 instructions (`MOV`, `MOVSX`, `ADD`, `SUB`, `INC`, `LOOP`, `NOP`, and approved Irvine32/COAOutput routines). In `.data`, `rawReadings` (`SBYTE` x4), `correction` (`SBYTE`), and `referenceValue` (`SWORD`) hold the predefined inputs, while `correctedReadings` (`SDWORD` x4), `deviations` (`SDWORD` x4), and `totalDeviation` (`SDWORD`) store the computed outputs alongside `READINGS_COUNT EQU LENGTHOF rawReadings`. In Stage 1, `ECX` is loaded with `READINGS_COUNT` (4), `ESI` is initialized to 0 as the element index, `EBX` and `EDX` receive 32-bit sign-extended copies of `correction` and `referenceValue` via `MOVSX`, and `EDI` is cleared to accumulate the total deviation. In Stage 2 (`calibrateLoop`), each `rawReadings[esi]` element is sign-extended into `EAX` with `MOVSX`, adjusted by `EBX` (`c_i`), stored into `correctedReadings[esi * TYPE correctedReadings]` using scaled indexed addressing (stride 4), subtracted by `EDX` (`d_i`), stored into `deviations[esi * TYPE deviations]`, and added into `EDI`. Stage 3 writes `EDI` to `totalDeviation` before reaching the `resultsReady` `nop` breakpoint. Stage 4 prints the required report via `WriteString`, `Crlf`, and `COA_PrintArray`.

## Build and Execution Instructions

1. Ensure Irvine32 (`Irvine32.inc`, `SmallWin.inc`, `VirtualKeys.inc`, `Irvine32.lib`) is installed at `C:\Irvine` (or copy `Irvine.local.props.example` to `Irvine.local.props` and set `<IrvineDir>` to your Irvine folder).
2. Open `COA_MASM_Starter.sln` in Microsoft Visual Studio with the **Desktop development with C++** workload installed.
   - Note: The project targets platform toolset `v143` (VS 2022) per the starter configuration. If opening in Visual Studio 2026 (`v145`), retarget the project to `v145` or pass `/p:PlatformToolset=v145` when building with `MSBuild.exe`.
3. Select configuration **Debug** and platform **x86** (project platform `Win32`).
4. Choose **Build > Rebuild Solution**, then press **Ctrl+F5** to run or set a breakpoint on `nop` at `resultsReady` and press **F5** to inspect registers and memory.

## Testing Summary

- Public tests passed: 8 / 8 (`T01`–`T08`)
- Public tests failed: 0
- Known limitations: None for the specified domain; assumes exactly four valid `SBYTE` readings within `-128..127`, `SBYTE` correction within `-128..127`, and `SWORD` reference within `-32768..32767` so all 32-bit intermediate and summed results fit in `SDWORD` without overflow.

## Team Declaration

All team members confirm that they have reviewed the submitted implementation, understand its computational logic, and can explain and modify it during the project discussion.
