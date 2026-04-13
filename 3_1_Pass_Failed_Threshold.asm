.model small
.stack 100h
.data
msgPass db 'Pass$'
msgFail db 'Fail$'
.code
main proc
    mov ax,@data
    mov ds,ax

    ;---------------------------
    ; Input number (0-9)
    ;---------------------------
    mov ah,1
    int 21h
    sub al,'0'        ; convert ASCII to number

    ;---------------------------
    ; Compare with 4
    ;---------------------------
    cmp al,4
    jl showFail       ; if AL < 4 jump to Fail

showPass:
    mov dx,offset msgPass
    mov ah,9
    int 21h
    jmp exitProg

showFail:
    mov dx,offset msgFail
    mov ah,9
    int 21h

exitProg:
    mov ah,4Ch
    int 21h
main endp
end main
