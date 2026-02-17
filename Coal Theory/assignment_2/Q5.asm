[org 0x0100]
jmp start

is_palindrome db 0
not_palindrome db 0

start:
mov al,1001b
mov dl,al ;storing original value so will compare in last 
mov bl,0 ;in which reverse will store
mov cl,8

reverse: 
rcr al,1
rcl bl,1
loop reverse

cmp bl,dl ;here if bl-al == 0 means zf=1 means both same and number is palindrome 
jz palindrome

mov byte[not_palindrome],1 ;if not palindrome then set that not_palindrome memory
jmp done

palindrome:
mov byte[is_palindrome],1 ;set memory if number is palindrome


done:
mov ax,0x4c00
int 0x21


