.model small
.stack 100h
.data
.code
main proc
    mov ax,@data
    mov ds,ax

    ;---------------------------
    ; Read first character
    ;---------------------------
    mov ah,1
    int 21h           ; AL = first char

    cmp al,'-'        ; check for negative sign
    jne positive
    mov bl,1          ; flag = negative

    ; read actual digit
    mov ah,1
    int 21h           ; AL = digit character
    jmp got_digit

positive:
    mov bl,0          ; flag = positive

got_digit:
    ;---------------------------
    ; Convert ASCII digit to number
    ;---------------------------
    ;sub al,'0'        ; AL = numeric value
    ; we **do NOT negate**, absolute value = just the number
    ;add al,'0' 

    mov ah,2       ; convert back to ASCII for printing
    mov dl, al
    
    int 21h   

    ;---------------------------
    ; Exit program
    ;---------------------------
    mov ah,4Ch
    int 21h
main endp
end main
