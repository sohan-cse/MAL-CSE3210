.model small
.stack 100h

.code
main proc

    ; -------- Input first number --------
    mov ah, 1          ; DOS function 1: input character
    int 21h
    mov bl, al         ; store first number in BL

    ; -------- Input second number --------
    mov ah, 1
    int 21h
    mov bh, al         ; store second number in BH

    ; -------- Compare numbers --------
    cmp bl, bh
    jg BL_GREATER      ; if BL > BH, jump

    mov dl, bh         ; else BH is larger or equal
    jmp PRINT

BL_GREATER:
    mov dl, bl         ; BL is larger

PRINT:
    mov ah, 2          ; DOS function 2: print character
    int 21h

    ; -------- Exit program --------
    mov ah, 4Ch
    int 21h
main endp
end main
