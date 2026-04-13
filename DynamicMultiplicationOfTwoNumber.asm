
.model small
.stack 100h
.data
msg1 db 'Enter first number(0-9) : $'
msg2 db 'Enter second number(0-9) : $'
msg3 db 'Output result : $'
a db ?
b db ?

.code
main proc 
    mov ax,@data
    mov ds,ax
    
    mov ah,9
    lea dx,msg1
    int 21h
    
    mov ah,1
    int 21h 
    sub al,'0' ;ascii to num
    mov a,al
    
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
    sub al,'0' ;ascii to num 
    mov b,al
    
    mov ah,2
    mov dl,10
    int 21h
    mov dl,13
    int 21h
    
    mov ah,9
    lea dx,msg3
    int 21h  
    
    mov al,b
    mul a ; al=al*num1
    aam   ;ASCII Adjust after Multiplication
    
    mov bx,ax 
    
    mov ah,2
    mov dl,bh ;print 1
    add dl,48
    int 21h
    
    mov ah,2
    mov dl,bl
    add dl,48
    int 21h
    
    exit:
    mov ah,4ch
    int 21h
    main endp
end main




























