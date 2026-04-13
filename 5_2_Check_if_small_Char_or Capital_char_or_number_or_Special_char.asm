.model small
.stack 100h

.data
msgCap db "Capital Letter$"
msgSmall db "Small Letter$"
msgNum db "Number$"
msgSpecial db "Special Character$"

.code
main proc
    mov ax,@data
    mov ds,ax

    ; --- Input a character ---
    mov ah,1        ; DOS function 1: input char
    int 21h
    mov bl,al       ; store input in BL

    ; --- Check Capital Letter (A-Z) ---
    cmp bl,'A'
    jb NotCap
    cmp bl,'Z'
    ja NotCap
    lea dx,msgCap
    jmp Print

NotCap:
    ; --- Check Small Letter (a-z) ---
    cmp bl,'a'
    jb NotSmall
    cmp bl,'z'
    ja NotSmall
    lea dx,msgSmall
    jmp Print

NotSmall:
    ; --- Check Number (0-9) ---
    cmp bl,'0'
    jb NotNum
    cmp bl,'9'
    ja NotNum
    lea dx,msgNum
    jmp Print

NotNum:
    ; --- Else, Special Character ---
    lea dx,msgSpecial

Print:
    mov ah,9
    int 21h

    ; --- Exit Program ---
    mov ah,4Ch
    int 21h

main endp
end main
