# MASM Mini-Project Submission

## Project Information

- Project ID: MASM-P01
- Project title: Sensor Calibration and Deviation Analyzer
- Team number: Team 12

## Team Members

| Student name | Student ID | Main contribution |
|---|---|---|
| Ibrahim Mohamed Ismail Abdelaziz | 212400013 | Team Leader; Visual Studio / Irvine32 build setup, `resultsReady` debugger verification, and final integration review |
| Mazen Ashraf Mohamed Abdelsadek | 212400707 | Stage 4 console report output in `Main.asm` (`WriteString`, `Crlf`, `COA_PrintArray` signed `SDWORD` formatting) and `T01`–`T02` console verification |
| Mark Osama Gamal Fawzy | 212401239 | `.data` declarations (`SBYTE`/`SWORD`/`SDWORD`, `READINGS_COUNT`) and Stage 1 register/index initialization |
| Mina Osama Selim | 212401873 | Stage 2 sign extension & calibration (`MOVSX`, `add eax, ebx`, and `correctedReadings` scaled indexing) |
| Haneen Hossam Eldin Hamed | 212400401 | Stage 2 deviation & `EDI` accumulation, Stage 3 `totalDeviation` storage, and `T03`–`T04` boundary testing |
| Omar Khaled Hassan Kadry Mostafa | 212400646 | Edge-case testing (`T05`–`T08`), `Evidence/` verification, and documentation (`README.md`, `TestReport.md`) |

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

## AI Assistance Declaration

The team designed, implemented, and verified the MASM solution in `Main.asm`. AI assistance was limited to minor support in formatting the debugger evidence screenshots and organizing the documentation and test report (`README.md` and `TestReport.md`).

## Team Declaration

All team members confirm that they have reviewed the submitted implementation, understand its computational logic, and can explain and modify it during the project discussion.
