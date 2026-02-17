[org 0x0100]
mov ax, 0xb800
mov es, ax
mov di, 0
 ; Start position (Top Left)
mov cx, 50
 ; Move 50 steps
next_step:
mov byte [es:di], 'A'
 ; Draw character
mov byte [es:di+1], 0x07 ; Draw attribute (White on Black)
call delay
 ; Pause execution
mov byte [es:di], ' '
 ; Clear character (erase)
add di, 2
 ; Move to next cell (2 bytes per cell)
loop next_step
mov ax, 0x4c00
int 21h
delay:
mov ax, 0ffffh ; Load max value
d1: dec ax
jnz d1
 ; Jump if not zero
ret