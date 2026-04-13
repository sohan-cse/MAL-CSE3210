.model small
.stack 100h
.data

.code
main proc
    mov ax,@data
    mov ds,ax

    ;---------------------------
    ; Input first number
    ;---------------------------
    mov ah, 1      ; DOS function 1: input char
    int 21h
    sub al, '0'    ; convert ASCII to number
    mov bl, al     ; store in BL

    ;---------------------------
    ; Input second number
    ;---------------------------
    mov ah, 1
    int 21h
    sub al, '0'
    mov bh, al     ; store in BH

    ;---------------------------
    ; Add numbers
    ;---------------------------
    add bl, bh     ; BL = BL + BH

    ;---------------------------
    ; Convert sum to ASCII and print
    ;---------------------------
    add bl, '0'    ; convert to ASCII
    mov dl, bl
    mov ah, 2      ; DOS function 2: print character
    int 21h

    ;---------------------------
    ; Exit program
    ;---------------------------
    mov ah, 4Ch
    int 21h
main endp
end main
