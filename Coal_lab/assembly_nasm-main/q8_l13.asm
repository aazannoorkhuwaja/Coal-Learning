[org 0x0100]
jmp start

msg60: db 'Custom Interrupt Called!',0
old_off: dw 0
old_seg: dw 0

;my custom interrupt routine
int60_isr:
push ax
push si
mov si,msg60 ;moving string address
print_60:
lodsb
cmp al,0
je exit_60
mov ah,0x0E ;bios print function
int 0x10
jmp print_60
exit_60:
pop si
pop ax
iret

hook_int60:
push bp
mov bp,sp
;saving registers which i will use
push es
push ax
push bx
push cx
push dx
push si
push di

;saving old vector 60h
mov ax,0x3560 ;getting int 60 address
int 0x21
mov [old_off],bx
mov [old_seg],es

;installing new vector 60h
mov dx,int60_isr ;my isr address
push cs
pop ds
mov ax,0x2560 ;setting int 60
int 0x21

;triggering interrupt manually
int 0x60

;restoring old vector
mov dx,[old_off]
mov ds,[old_seg]
mov ax,0x2560
int 0x21

;restore registers
pop di
pop si
pop dx
pop cx
pop bx
pop ax
pop es
pop bp
ret ;no parameters pushed

start:
call hook_int60

mov ax,0x4C00
int 0x21