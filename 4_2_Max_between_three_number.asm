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

    ; --- Find max of first two ---
    cmp bl,bh
    jg FIRST_LARGER
    mov dl,bh        ; second number larger
    jmp COMPARE_THIRD
FIRST_LARGER:
    mov dl,bl        ; first number larger

COMPARE_THIRD:
    ; --- Input third number ---
    mov ah,1
    int 21h
    sub al,'0'
    mov al,al        ; AL = third number numeric

    ; --- Compare with current max in DL ---
    cmp dl,al
    jg PRINT_MAX
    mov dl,al        ; third number is largest

PRINT_MAX:
    add dl,'0'       ; numeric ? ASCII for printing
    mov ah,2
    int 21h

    ; --- Exit ---
    mov ah,4Ch
    int 21h

main endp
end main
