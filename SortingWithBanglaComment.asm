                                   .MODEL SMALL
.STACK 1000H 

.DATA
    ; Main menu and messages
    MSG_SIZE DB 10, 13, 10, 13, '-----------------------------------------'
             DB 10, 13, 'How many numbers do you want to sort? (1-9): $'
    MSG_ELEM DB 10, 13, 'Enter single-digit number (0-9): $'
    
    MENU_MSG DB 10, 13, 10, 13, '=== SORTING PROJECT ==='
             DB 10, 13, '1. Insertion Sort'
             DB 10, 13, '2. Quick Sort'
             DB 10, 13, '3. Merge Sort'
             DB 10, 13, '4. Exit'
             DB 10, 13, 'Choose an option (1-4): $'
             
    MSG_BEF  DB 10, 13, 'Before Sorting: $'
    MSG_AFT  DB 10, 13, 'After Sorting:  $'
    MSG_INV  DB 10, 13, 'Invalid Choice! $'
    NEWLINE  DB 10, 13, '$'

    ; Arrays for storing data
    ARR_ORIG DB 9 DUP(?)   ; User input will be stored here
    ARR_SIZE DW ?          ; Size will be determined by the user
    
    ARR      DB 9 DUP(?)   ; Working array
    TEMP_ARR DB 9 DUP(?)   ; Temporary array for Merge Sort

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

NEW_INPUT_ROUND:
    ; 1. First, take array input from user
    CALL TAKE_INPUT
    
    ; 2. Copy data to working array
    CALL COPY_ARRAY

MENU_PROMPT:
    ; 3. Print the menu
    MOV AH, 09H
    LEA DX, MENU_MSG
    INT 21H

    ; 4. Take menu choice input
    MOV AH, 01H
    INT 21H
    MOV BL, AL

    ; Print new line
    MOV AH, 09H
    LEA DX, NEWLINE
    INT 21H

    ; === SWITCH CASE ===
    CMP BL, '1'
    JE DO_INSERTION
    CMP BL, '2'
    JE DO_QUICK
    CMP BL, '3'
    JE DO_MERGE
    CMP BL, '4'
    JE EXIT_PROG
    
    ; Default / Invalid case
    MOV AH, 09H
    LEA DX, MSG_INV
    INT 21H
    JMP MENU_PROMPT  ; If invalid choice, ask for menu again

DO_INSERTION:
    CALL SHOW_BEFORE
    CALL INSERTION_SORT
    CALL SHOW_AFTER
    JMP NEW_INPUT_ROUND ; After sorting, jump to take input again!

DO_QUICK:
    CALL SHOW_BEFORE
    MOV AX, 0
    MOV BX, ARR_SIZE
    DEC BX
    PUSH AX ; low
    PUSH BX ; high
    CALL QUICK_SORT
    CALL SHOW_AFTER
    JMP NEW_INPUT_ROUND ; After sorting, jump to take input again!

DO_MERGE:
    CALL SHOW_BEFORE
    MOV AX, 0
    MOV BX, ARR_SIZE
    DEC BX
    PUSH AX ; low
    PUSH BX ; high
    CALL MERGE_SORT
    CALL SHOW_AFTER
    JMP NEW_INPUT_ROUND ; After sorting, jump to take input again!

EXIT_PROG:
    MOV AH, 4CH
    INT 21H
MAIN ENDP

; =========================================
; USER INPUT PROCEDURE
; =========================================
TAKE_INPUT PROC
    ; Ask for array size
    MOV AH, 09H
    LEA DX, MSG_SIZE
    INT 21H

    ; Read size
    MOV AH, 01H
    INT 21H
    SUB AL, '0'        ; Convert ASCII to number (e.g., '5' to 5)
    MOV AH, 0
    MOV ARR_SIZE, AX   ; Save size
    MOV CX, AX         ; Store size in CX for looping
    
    MOV SI, 0          ; Array index starts from 0
    
INPUT_LOOP:
    ; Message to enter element
    MOV AH, 09H
    LEA DX, MSG_ELEM
    INT 21H

    ; Read element
    MOV AH, 01H
    INT 21H
    SUB AL, '0'        ; Convert ASCII to number
    MOV ARR_ORIG[SI], AL

    INC SI
    LOOP INPUT_LOOP
    RET
TAKE_INPUT ENDP

; =========================================
; 1. INSERTION SORT PROCEDURE
; =========================================
INSERTION_SORT PROC
    MOV CX, ARR_SIZE
    DEC CX          ; Loop size = n-1
    MOV SI, 1       ; i = 1

INS_OUTER:
    CMP SI, ARR_SIZE
    JGE INS_DONE
    
    MOV AL, ARR[SI] ; key = ARR[i]
    MOV DI, SI
    DEC DI          ; j = i - 1

INS_INNER:
    CMP DI, 0
    JL INS_PLACE    ; If j < 0, break loop
    
    MOV BL, ARR[DI]
    CMP BL, AL
    JLE INS_PLACE   ; If ARR[j] <= key, break
    
    MOV ARR[DI+1], BL ; ARR[j+1] = ARR[j]
    DEC DI
    JMP INS_INNER

INS_PLACE:
    INC DI
    MOV ARR[DI], AL ; ARR[j+1] = key
    INC SI
    JMP INS_OUTER

INS_DONE:
    RET
INSERTION_SORT ENDP

; =========================================
; 2. QUICK SORT PROCEDURE
; =========================================
QUICK_SORT PROC
    PUSH BP
    MOV BP, SP
    MOV CX, [BP+6]  ; low
    MOV DX, [BP+4]  ; high
    CMP CX, DX
    JGE QS_END      ; if low >= high, return
    
    MOV SI, CX      ; i = low - 1
    DEC SI
    MOV DI, CX      ; j = low
    MOV BX, DX      ; pivot index = high
    MOV AL, ARR[BX] ; pivot value = ARR[high]

QS_PARTITION_LOOP:
    CMP DI, DX
    JGE QS_SWAP_PIVOT
    MOV AH, ARR[DI]
    CMP AH, AL
    JG QS_SKIP_SWAP ; if ARR[j] > pivot, skip
    
    ; i++ and Swap(ARR[i], ARR[j])
    INC SI
    MOV CH, ARR[SI]
    MOV ARR[SI], AH
    MOV ARR[DI], CH

QS_SKIP_SWAP:
    INC DI
    JMP QS_PARTITION_LOOP

QS_SWAP_PIVOT:
    INC SI
    ; Swap ARR[i+1] and ARR[high]
    MOV AH, ARR[SI]
    MOV BX, DX       
    MOV CH, ARR[BX]  
    MOV ARR[SI], CH
    MOV ARR[BX], AH  

    ; QuickSort(low, pi - 1)
    MOV AX, SI
    DEC AX
    PUSH [BP+6] ; low
    PUSH AX     ; pi - 1
    CALL QUICK_SORT

    ; QuickSort(pi + 1, high)
    MOV AX, SI
    INC AX
    PUSH AX     ; pi + 1
    PUSH [BP+4] ; high
    CALL QUICK_SORT

QS_END:
    POP BP
    RET 4       ; Clean up 4 bytes from stack
QUICK_SORT ENDP

; =========================================
; 3. MERGE SORT PROCEDURE 
; =========================================
MERGE_SORT PROC
    PUSH BP
    MOV BP, SP
    PUSH BX
    PUSH CX
    PUSH DX
    
    MOV AX, [BP+6] ; low
    MOV BX, [BP+4] ; high
    CMP AX, BX
    JGE MS_END     ; if low >= high, return

    ; mid = (low + high) / 2
    ADD AX, BX
    SHR AX, 1      ; Divide by 2
    MOV CX, AX     ; CX = mid

    ; MergeSort(low, mid)
    PUSH [BP+6]    ; low
    PUSH CX        ; mid
    CALL MERGE_SORT

    ; MergeSort(mid+1, high)
    MOV AX, CX
    INC AX
    PUSH AX        ; mid + 1
    PUSH [BP+4]    ; high
    CALL MERGE_SORT

    ; Merge(low, mid, high)
    MOV SI, [BP+6] ; I = low
    MOV DI, CX
    INC DI         ; J = mid + 1
    MOV BX, [BP+6] ; K = low

MERGE_LOOP:
    CMP SI, CX
    JG COPY_REMAIN_J ; I > mid
    CMP DI, [BP+4]
    JG COPY_REMAIN_I ; J > high

    MOV AL, ARR[SI]
    MOV AH, ARR[DI]
    CMP AL, AH
    JLE MERGE_TAKE_I

MERGE_TAKE_J:
    MOV TEMP_ARR[BX], AH
    INC DI
    INC BX
    JMP MERGE_LOOP

MERGE_TAKE_I:
    MOV TEMP_ARR[BX], AL
    INC SI
    INC BX
    JMP MERGE_LOOP

COPY_REMAIN_I:
    CMP SI, CX
    JG MERGE_COPY_BACK
    MOV AL, ARR[SI]
    MOV TEMP_ARR[BX], AL
    INC SI
    INC BX
    JMP COPY_REMAIN_I

COPY_REMAIN_J:
    CMP DI, [BP+4]
    JG MERGE_COPY_BACK
    MOV AH, ARR[DI]
    MOV TEMP_ARR[BX], AH
    INC DI
    INC BX
    JMP COPY_REMAIN_J

MERGE_COPY_BACK:
    ; Copy from TEMP_ARR back to ARR
    MOV SI, [BP+6] ; I = low
COPY_BACK_LOOP:
    CMP SI, [BP+4]
    JG MS_END
    MOV AL, TEMP_ARR[SI]
    MOV ARR[SI], AL
    INC SI
    JMP COPY_BACK_LOOP

MS_END:
    POP DX
    POP CX
    POP BX
    POP BP
    RET 4
MERGE_SORT ENDP

; =========================================
; UTILITY PROCEDURES
; =========================================
SHOW_BEFORE PROC
    MOV AH, 09H
    LEA DX, MSG_BEF
    INT 21H
    CALL PRINT_ARRAY
    RET
SHOW_BEFORE ENDP

SHOW_AFTER PROC
    MOV AH, 09H
    LEA DX, MSG_AFT
    INT 21H
    CALL PRINT_ARRAY
    RET
SHOW_AFTER ENDP

PRINT_ARRAY PROC
    MOV CX, ARR_SIZE
    MOV SI, 0
PRINT_LOOP:
    MOV DL, ARR[SI]
    ADD DL, '0'     ; Convert number back to ASCII for printing
    MOV AH, 02H
    INT 21H
    
    MOV DL, ' '     ; Print space
    INT 21H
    
    INC SI
    LOOP PRINT_LOOP
    RET
PRINT_ARRAY ENDP

COPY_ARRAY PROC
    MOV CX, ARR_SIZE
    MOV SI, 0
COPY_LOOP:
    MOV AL, ARR_ORIG[SI]
    MOV ARR[SI], AL
    INC SI
    LOOP COPY_LOOP
    RET
COPY_ARRAY ENDP

END MAIN