.model small
.stack 100h
.data
a db 'Enter your department name : $'

.code
main proc 
    mov ax,@data
    mov ds,ax
    
    mov ah,9 ;print string
    lea dx,a
    int 21h
    
    mov ah,1 ;input a character
    int 21h
    mov bl,al
    
    mov ah,1
    int 21h
    mov bh,al
    
    mov ah,1
    int 21h
    mov cl,al
    
    mov ah,2 ;output
    mov dl,10
    int 21h
    mov dl,13 ;carriage return
    int 21h 
    
    mov ah,2
    mov dl,bl
    int 21h
    
    mov ah,2 ;output
    mov dl,10
    int 21h
    mov dl,13 ;carriage return
    int 21h 
    
    mov ah,2
    mov dl,bh
    int 21h
    
    mov ah,2 ;output
    mov dl,10
    int 21h
    mov dl,13 ;carriage return
    int 21h 
    
    mov ah,2
    mov dl,cl
    int 21h
    
    
    exit:
    mov ah,4ch
    int 21h
    main endp
end main




