; Main.asm - MASM-P01: Sensor Calibration and Deviation Analyzer
; 32-bit x86 MASM (Chapter 1-4 instructions + Irvine32/COAOutput)

INCLUDE Irvine32.inc
INCLUDE COAOutput.inc

.data
    ; Predefined inputs (Default: Test Case T01)
    rawReadings         SBYTE -128, -2, 0, 127
    correction          SBYTE 3
    referenceValue      SWORD 10
    READINGS_COUNT      EQU LENGTHOF rawReadings

    correctedReadings   SDWORD READINGS_COUNT DUP(?)
    deviations          SDWORD READINGS_COUNT DUP(?)
    totalDeviation      SDWORD ?

    titleText           BYTE "SENSOR CALIBRATION AND DEVIATION ANALYZER",0
    correctedLabel      BYTE "Corrected readings: ",0
    deviationsLabel     BYTE "Deviations: ",0
    totalLabel          BYTE "Total deviation: ",0

.code
main PROC
    ; Stage 1: Initialize loop counter, index, sign-extended inputs, and sum
    mov ecx, READINGS_COUNT
    mov esi, 0
    movsx ebx, correction               ; 8-bit signed -> 32-bit
    movsx edx, referenceValue           ; 16-bit signed -> 32-bit
    mov edi, 0                          ; total deviation accumulator

    ; Stage 2: Calibrate each reading and accumulate its deviation
calibrateLoop:
    movsx eax, rawReadings[esi]         ; r_i (1-byte elements) -> 32-bit
    add eax, ebx                        ; c_i = r_i + correction
    mov correctedReadings[esi * TYPE correctedReadings], eax
    sub eax, edx                        ; d_i = c_i - referenceValue
    mov deviations[esi * TYPE deviations], eax
    add edi, eax                        ; sum += d_i
    inc esi
    loop calibrateLoop

    ; Stage 3: Save total deviation and pause for debugger inspection
    mov totalDeviation, edi
resultsReady:
    nop

    ; Stage 4: Print formatted results
    mov edx, OFFSET titleText
    call WriteString
    call Crlf
    call Crlf

    COA_PrintArray correctedLabel, correctedReadings, READINGS_COUNT, TYPE correctedReadings, 1, 0
    COA_PrintArray deviationsLabel, deviations, READINGS_COUNT, TYPE deviations, 1, 0
    COA_PrintArray totalLabel, totalDeviation, 1, TYPE totalDeviation, 1, 0

    exit
main ENDP
END main
