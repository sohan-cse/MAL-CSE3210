.model small
.stack 100h
.code
main proc
    mov ah,1
    int 21h
    sub al,48
    mov bl,al
    
    shl bl,1
    mov dl,bl
    add dl,48
    mov ah,2
    int 21h 
    
    mov ah,1
    int 21h
    sub al,48
    mov bl,al
    
    shr bl,1
    mov dl,bl
    add dl,48
    mov ah,2
    int 21h
    
    exit:
    mov ah,4ch
    int 21h
    main endp
end main




