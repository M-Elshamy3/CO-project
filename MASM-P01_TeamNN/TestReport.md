# Project Test Report

**Project:** MASM-P01 — Sensor Calibration and Deviation Analyzer

| Test | Result | Observed results / notes |
|---|---|---|
| T01 | Pass | Corrected readings: `-125, +1, +3, +130`; Deviations: `-135, -9, -7, +120`; Total deviation: `-31` (`EDI = FFFFFFE1h`). Inputs preserved in memory. Evidence: `Evidence/T01_ConsoleOutput.png`, `Evidence/T01_DebuggerEvidence.png` |
| T02 | Pass | Corrected readings: `+0, +0, +0, +0`; Deviations: `+0, +0, +0, +0`; Total deviation: `+0` (`EDI = 00000000h`). Inputs preserved in memory. Evidence: `Evidence/T02_ConsoleOutput.png`, `Evidence/T02_DebuggerEvidence.png` |
| T03 | Pass | Corrected readings: `+254, +254, +254, +254`; Deviations: `+33022, +33022, +33022, +33022`; Total deviation: `+132088` (`EDI = 000203F8h`). Verifies 32-bit storage above 8-bit/16-bit limits. Evidence: `Evidence/T03_ConsoleOutput.png`, `Evidence/T03_DebuggerEvidence.png` |
| T04 | Pass | Corrected readings: `-256, -256, -256, -256`; Deviations: `-33023, -33023, -33023, -33023`; Total deviation: `-132092` (`EDI = FFFDFC04h`). Verifies negative sign extension and 32-bit lower boundary. Evidence: `Evidence/T04_ConsoleOutput.png`, `Evidence/T04_DebuggerEvidence.png` |
| T05 | Pass | Corrected readings: `-1, +0, +1, +2`; Deviations: `-1, +0, +1, +2`; Total deviation: `+2` (`EDI = 00000002h`). Inputs preserved in memory. Evidence: `Evidence/T05_ConsoleOutput.png`, `Evidence/T05_DebuggerEvidence.png` |
| T06 | Pass | Corrected readings: `-4, -2, +2, +4`; Deviations: `-4, -2, +2, +4`; Total deviation: `+0` (`EDI = 00000000h`). Positive/negative cancellation verified. Evidence: `Evidence/T06_ConsoleOutput.png`, `Evidence/T06_DebuggerEvidence.png` |
| T07 | Pass | Corrected readings: `+5, +5, +5, +5`; Deviations: `+0, +0, +0, +0`; Total deviation: `+0` (`EDI = 00000000h`). Exact reference match verified. Evidence: `Evidence/T07_ConsoleOutput.png`, `Evidence/T07_DebuggerEvidence.png` |
| T08 | Pass | Corrected readings: `+128, -127, +128, -127`; Deviations: `+128, -127, +128, -127`; Total deviation: `+2` (`EDI = 00000002h`). Mixed 8-bit signed extremes verified. Evidence: `Evidence/T08_ConsoleOutput.png`, `Evidence/T08_DebuggerEvidence.png` |

Passed: 8 · Failed: 0 · Not run: 0

## Verification Notes

- All eight test cases were executed independently by replacing only the three `.data` input declarations (`rawReadings`, `correction`, `referenceValue`), rebuilding the 32-bit x86 binary with Microsoft Macro Assembler (`ml.exe`) and `link.exe` against `Irvine32.lib`, pausing at the `resultsReady` (`nop`) breakpoint under the Win32 debugger to inspect CPU registers and live `.data` memory, and running to normal completion (`exit` code `0`).
- No arithmetic overflow or unintended memory modification occurred in any test case; all input variables remained unchanged in memory.
- **Problems & Environment Notes:** Initial builds required configuring a local `Irvine.local.props` path and matching the installed Visual Studio platform toolset (`v145` on VS 2026 vs starter `v143` on VS 2022). Additionally, inputs outside signed `SBYTE` (`-128..127`) such as `128..255` assemble in MASM as negative two's-complement bytes, so valid test inputs must stay within the documented `SBYTE`/`SWORD` bounds.
- Default `T01` input declarations have been restored in `Main.asm` prior to packaging.
