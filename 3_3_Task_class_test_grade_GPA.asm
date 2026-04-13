.model small
.stack 100h
.data
msgAplus db 'A+ GPA:4$'
msgA db 'A GPA:3$'
msgB db 'B GPA:2$'
msgF db 'F GPA:0$'
.code
main proc
    mov ax,@data
    mov ds,ax

    ;---------------------------
    ; Input Class Test Number
    ;---------------------------
    mov ah,1
    int 21h
    sub al,'0'        ; convert ASCII to number

    ;---------------------------
    ; Determine Grade & GPA
    ;---------------------------
    cmp al,8
    jge showAplus
    cmp al,6
    jge showA
    cmp al,4
    jge showB
    jmp showF

showAplus:
    mov dx,offset msgAplus
    mov ah,9
    int 21h
    jmp exitProg

showA:
    mov dx,offset msgA
    mov ah,9
    int 21h
    jmp exitProg

showB:
    mov dx,offset msgB
    mov ah,9
    int 21h
    jmp exitProg

showF:
    mov dx,offset msgF
    mov ah,9
    int 21h

exitProg:
    mov ah,4Ch
    int 21h
main endp
end main
