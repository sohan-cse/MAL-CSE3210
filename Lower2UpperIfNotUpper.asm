.model small
.stack 100h
.data
 

.code
main proc
    mov ah,1
    int 21h
    mov bl,al
    
    cmp bl,'a'
    jnge U
    cmp bl,'z'
    jnle U
    jmp L
    
    U:
    mov ah,2
    mov dl,bl
    int 21h
    jmp exit
    
    L:
    mov ah,2
    mov dl,bl
    sub dl,32
    int 21h
    
    exit:
    mov ah,4ch
    int 21h
    main endp
end main







