
.model small
.stack 100h
.data
msg1 db 'Enter first number(0-9) : $'
msg2 db 'Enter second number(0-9) : $' 
msg3 db 'Enter second number(0-9) : $'
msg4 db 'Output result : $'

.code
main proc 
    mov ax,@data
    mov ds,ax
    
    mov ah,9
    lea dx,msg1
    int 21h
    
    mov ah,1
    int 21h 
    ;sub al,'0' ;ascii to num
    mov bl,al
    
    mov ah,2
    mov dl,10
    int 21h
    mov dl,13
    int 21h
    
    mov ah,9
    lea dx,msg2
    int 21h
    
    mov ah,1
    int 21h
    ;sub al,'0' ;ascii to num 
    mov bh,al
    
    mov ah,2
    mov dl,10
    int 21h
    mov dl,13
    int 21h
    
    mov ah,9
    lea dx,msg3
    int 21h
    
    mov ah,1
    int 21h
    ;sub al,'0' ;ascii to num 
    mov cl,al
    
    mov ah,2
    mov dl,10
    int 21h
    mov dl,13
    int 21h
    
    
    mov ah,9
    lea dx,msg4
    int 21h  
    
    cmp bl,bh
    jg L1
    cmp bl,cl
    jg L2
    mov ah,2
    mov dl,bl
    int 21h
    jmp exit
    
    L1: 
    cmp bh,cl
    jg L2 
    mov ah,2
    mov dl,bh 
    int 21h
    jmp exit
    
    
    L2: 
    mov ah,2
    mov dl,cl
    int 21h
    
    
    exit:
    mov ah,4ch
    int 21h
    main endp
end main






































