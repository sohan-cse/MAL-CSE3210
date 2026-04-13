.model small
.stack 100h

.data
.code
main proc
    mov ax,@data
    mov ds,ax

    ; --- Input first number ---
    mov ah,1
    int 21h
    sub al,'0'
    mov bl,al        ; BL = first number numeric

    ; --- Input second number ---
    mov ah,1
    int 21h
    sub al,'0'
    mov bh,al        ; BH = second number numeric

    ; --- Find min of first two ---
    cmp bl,bh
    jl FIRST_SMALLER
    mov dl,bh        ; second number smaller
    jmp COMPARE_THIRD
FIRST_SMALLER:
    mov dl,bl        ; first number smaller

COMPARE_THIRD:
    ; --- Input third number ---
    mov ah,1
    int 21h
    sub al,'0'
    mov al,al        ; AL = third number numeric

    ; --- Compare with current min in DL ---
    cmp dl,al
    jl PRINT_MIN
    mov dl,al        ; third number is smaller

PRINT_MIN:
    add dl,'0'       ; numeric ? ASCII for printing
    mov ah,2
    int 21h

    ; --- Exit ---
    mov ah,4Ch
    int 21h

main endp
end main
