.model small
.stack 100h
.data
 

.code
main proc
    mov cx,256
    mov dl,0
    
    Loop:
    mov ah,2
    int 21h
    inc dl
    dec cx
    jnz Loop
    
    exit:
    mov ah,4ch
    int 21h
    main endp
end main



