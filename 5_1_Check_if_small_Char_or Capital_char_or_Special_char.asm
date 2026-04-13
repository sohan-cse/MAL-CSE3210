.model small
.stack 100h

.data
msgCap db "Capital Character$"
msgNotCap db "NOT Capital$"
msgSmall db "Small Character$"
msgNotSmall db "NOT Small$"
msgSpecial db "Special Character$"

.code
main proc
    mov ax,@data
    mov ds,ax

    ; --- Input character ---
    mov ah,1       ; DOS function 1: input char
    int 21h
    mov bl,al      ; store input in BL

    ; --- Check Capital ---
    cmp bl, 'A'
    jb NotCapital
    cmp bl, 'Z'
    ja NotCapital
    ; If between 'A' and 'Z'
    lea dx, msgCap
    jmp Print

NotCapital:
    lea dx, msgNotCap

Print:
    mov ah,9
    int 21h

    ; --- New line for clarity ---
    mov ah,2
    mov dl,0Dh
    int 21h
    mov dl,0Ah
    int 21h

    ; --- Check Small ---
    mov al, bl
    cmp al, 'a'
    jb NotSmall
    cmp al, 'z'
    ja NotSmall
    lea dx, msgSmall
    jmp Print2

NotSmall:
    lea dx, msgNotSmall

Print2:
    mov ah,9
    int 21h

    ; --- New line for clarity ---
    mov ah,2
    mov dl,0Dh
    int 21h
    mov dl,0Ah
    int 21h

    ; --- Check Special Character ---
    mov al, bl
    cmp al, 'A'
    jae CheckLower
    lea dx, msgSpecial
    jmp Print3

CheckLower:
    cmp al, 'Z'
    jbe NotSpecial
    cmp al, 'a'
    jae CheckBeyond
    lea dx, msgSpecial
    jmp Print3

CheckBeyond:
    cmp al, 'z'
    jbe NotSpecial
    lea dx, msgSpecial
    jmp Print3

NotSpecial:
    ; Not special if it is Capital or Small, nothing to print
    jmp Exit

Print3:
    mov ah,9
    int 21h

Exit:
    ; --- Terminate program ---
    mov ah,4Ch
    int 21h

main endp
end main
