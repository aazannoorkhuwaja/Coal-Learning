[org 0x0100]
jmp start

original_armstrong: dw 153
divisor db 10
quotient db 0
store_armstrong dw 0
yes_armstrong db 0
n_armstrong db 0

Cube_of_digit:
    mov bl,al
    mov cx,2
    mov ah,0
    multiply:
    Mul bl ;ax=al*bl
    loop multiply
ret

start:
mov ax,[original_armstrong]
mov bx,ax ;store the original one

to_get_digit_from_number:
    mov dx,0
    mov bl,[divisor]
    div bl  ;ax/10 = al=quotient,ah=remainder
    mov [quotient],al
    mov dl,ah ;remainder = last_digit
    mov al,dl ;digit in to al
    mov ah,0
    call Cube_of_digit  ;cube result in ax
    add [store_armstrong],ax ;add cube into total armstrong

    mov al,[quotient]
    mov ah,0 
    cmp al,0 ;if quotient not zero jump
jne to_get_digit_from_number

;compare now before and after cube of each digit if equal means armstrong in same way as in palindrome
mov ax,[store_armstrong] 
    cmp ax,bx
    jne not_armstrong
armstrong:
    mov byte[yes_armstrong],1
    jmp done
not_armstrong:
    mov byte[n_armstrong],1
done:
    mov ax,0x4c00
    int 0x21





