
.model small
.stack 100h
.data
a db 'First value : $'
b db 'Second value :$'
c db 'After exchange $'

.code
main proc 
    
    mov ax,@data
    mov ds,ax
    
    mov ah,9  ;print message a
    lea dx,a
    int 21h
    
    mov ah,1   ;input character
    int 21h
    mov bl,al
    
    mov ah,2   ;output newline
    mov dl,10
    int 21h
    mov dl,13  
    int 21h
    
    mov ah,9   ;print message b
    lea dx,b
    int 21h
    
    mov ah,1   ;input character
    int 21h
    mov bh,al
    
    xchg bl,bh  ;xchg calue
    
    mov ah,2    ;output newline
    mov dl,10
    int 21h
    mov dl,13
    int 21h 
    
    mov ah,9 
    lea dx,c    ;print message c
    int 21h
    
    mov ah,2    ;output newline
    mov dl,10
    int 21h
    mov dl,13
    int 21h 
           
           
    mov ah,9 
    lea dx,a     ;print message a
    int 21h
    
    mov ah,2     ;output first value
    mov dl,bl
    int 21h
    
    
    mov ah,2    ;output newline
    mov dl,10
    int 21h
    mov dl,13
    int 21h
    
    mov ah,9 
    lea dx,b    ;print message b
    int 21h
    
    mov ah,2     ;output second value
    mov dl,bh
    int 21h

    
    exit:
    mov ah,4ch   ;exit call
    int 21h
    main endp
end main




