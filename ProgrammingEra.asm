

.model small
.stack 100h

.data

msg db "Hello World   $"
msg2 db "Welcome to the era of assembly programming$"

.code

main proc
    mov ax,@data
    mov ds,ax
    
    mov ah,09h
    mov dx,offset msg
    int 21h
    
    mov ah,09h
    mov dx,offset msg2
    int 21h
    
    exit:
    mov ah,4ch
    int 21h
    main endp
end main
    