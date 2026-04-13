.model small
.stack 100h
.data
.code
main proc
    mov ax, @data        ; initialize data segment
    mov ds, ax

    ;-----------------------
    ; PUSH operations
    ;-----------------------
    mov ax, 5            ; load 5 into AX
    push ax              ; push 5 into stack

    mov ax, 3            ; load 3 into AX
    push ax              ; push 3 into stack

    ; Stack now (top ? bottom): 3, 5

    ;-----------------------
    ; POP operations
    ;-----------------------
    pop bx               ; BX = 3 (last pushed)
    pop cx               ; CX = 5

    ;-----------------------
    ; Display result (BX)
    ;-----------------------
    add bl, '0'          ; convert number to ASCII
    mov dl, bl
    mov ah, 2
    int 21h              ; print 3

    ; newline
    mov dl, 13
    int 21h
    mov dl, 10
    int 21h

    ; print CX
    add cl, '0'
    mov dl, cl
    mov ah, 2
    int 21h              ; print 5

    ;-----------------------
    ; exit
    ;-----------------------
    mov ah, 4ch
    int 21h

main endp
end main