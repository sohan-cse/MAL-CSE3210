

.model small
.stack 100h
.data

msg db "Hello world$"

.code
main proc
    mov ax,@data
    mov ds,ax
    
    mov ah,09
    mov dx,offset msg
    int 21h
    
    exit:
    mov ah,4ch
    int 21h
    main endp
end main
    