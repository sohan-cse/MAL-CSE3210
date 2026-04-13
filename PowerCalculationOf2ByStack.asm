.model small
.stack 100h
.data
msg db 'Enter n (0-9): $'
.code

main proc
    mov ax, @data
    mov ds, ax

    ;-----------------------
    ; input n
    ;-----------------------
    mov ah, 9
    lea dx, msg
    int 21h

    mov ah, 1
    int 21h
    sub al, '0'      ; ASCII ? number
    mov cl, al       ; n in CL

    ;-----------------------
    ; compute 2^n
    ;-----------------------
    mov ax, 1        ; result = 1

power_loop:
    cmp cl, 0
    je done

    push ax          ; save current result
    mov bx, 2
    pop ax           ; restore result
    mul bx           ; AX = AX * 2

    dec cl
    jmp power_loop

done:
    ;-----------------------
    ; print result (only works for small result)
    ;-----------------------
    add al, '0'      ; convert to ASCII (only last digit shown)
    mov dl, al
    mov ah, 2
    int 21h

    ; exit
    mov ah, 4ch
    int 21h

main endp
end main