[org 0x0100]
jmp start

n db 6 ;total no of terms
a db 0
b db 1

display_num:
    add al,30h ;convert to ASCII
    mov dl,al
    mov ah,2
    int 21h
ret

start:
mov cl,[n];cl means number of terms
mov al,[a];al means first term
mov bl,[b];bl means second term

call display_num

mov al,[b]
call display_num

sub cl, 2 ;as we already displayed two numbers

next_term:
    mov al,[a]
    add al,[b] ;al= a+b next term>>
    mov dl,al ;store next term in dl
call display_num

;this will update in a=b and in b=next
    mov al,[b]
    mov [a],al
    mov [b],dl
    
    dec cl
jnz next_term

done:
    mov ax,0x4c00
    int 0x21
