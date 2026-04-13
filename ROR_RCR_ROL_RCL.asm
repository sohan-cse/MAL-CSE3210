.model small
.stack 100h
.code
main proc
    mov ax,4
    
    ROL ax,1
    mov dx,ax
    add dx,48
    mov ah,2
    int 21h
    
    mov ax,4
    
    RCL ax,1
    mov dx,ax
    add dx,48
    mov ah,2
    int 21h
    
    mov ax,4
    
    ROR ax,1
    mov dx,ax
    add dx,48
    mov ah,2
    int 21h
    
    mov ax,4
    
    RCR ax,1
    mov dx,ax
    add dx,48
    mov ah,2
    int 21h 
    
    
    
    exit:
    mov ah,4ch
    int 21h
    main endp
end main









