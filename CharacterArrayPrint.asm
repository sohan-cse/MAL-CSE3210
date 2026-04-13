.model small
.stack 100h
.data
arr db 3 dup(?)   ; 3-character array

.code
main proc
    mov ax, @data
    mov ds, ax

    mov si, 0        ; index = 0
    mov cx, 3        ; number of elements  
    
    take_loop:

    mov ah, 1
    int 21h
    mov arr[si],al          ; print character

    inc si           ; next index
    loop take_loop  ; repeat 3 times 
    
    mov si, 0        ; index = 0
    mov cx, 3

print_loop:
    mov dl, arr[si]  ; load character
    mov ah, 2
    int 21h          ; print character

    inc si           ; next index
    loop print_loop  ; repeat 3 times

    ; exit
    mov ah, 4ch
    int 21h

main endp
end main




