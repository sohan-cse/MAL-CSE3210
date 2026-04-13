.model small
.stack 100h
.data
msgAplus db 'A+$'
msgA db 'A$'
msgFail db 'Fail$'
.code
main proc
    mov ax,@data
    mov ds,ax

    ;---------------------------
    ; Input single digit
    ;---------------------------
    mov ah,1
    int 21h
    sub al,'0'          ; convert ASCII to number

    ;---------------------------
    ; Determine grade
    ;---------------------------
    cmp al,8
    jge gradeAplus
    cmp al,6
    jge gradeA
    jmp gradeFail

gradeAplus:
    mov dx,offset msgAplus
    mov ah,9
    int 21h
    jmp exitProg

gradeA:
    mov dx,offset msgA
    mov ah,9
    int 21h
    jmp exitProg

gradeFail:
    mov dx,offset msgFail
    mov ah,9
    int 21h

exitProg:
    mov ah,4Ch
    int 21h
main endp
end main
