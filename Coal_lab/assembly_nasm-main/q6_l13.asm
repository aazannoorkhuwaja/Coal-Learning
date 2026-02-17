[org 0x0100]
jmp start

msg: db 'Division Error!',0
old_off: dw 0
old_seg: dw 0

;my interrupt service routine
int0_isr:
push ax
push si
mov si,msg ;moving message address
print_isr:
lodsb ;loading char
cmp al,0 ;checking if end of string
je exit_isr
mov ah,0x0E ;bios teletype function
int 0x10 ;printing char
jmp print_isr
exit_isr:
pop si
pop ax
iret ;return from interrupt

hook_int0:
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

;saving old interrupt vector 0
mov ax,0x3500 ;getting address of int 0
int 0x21
mov [old_off],bx ;saving offset
mov [old_seg],es ;saving segment

;installing new interrupt vector 0
mov dx,int0_isr ;address of my new routine
push cs
pop ds ;ensuring ds points to code
mov ax,0x2500 ;setting int 0
int 0x21

;triggering division error manually
mov bl,0
mov ax,10
div bl ;dividing by zero causes int 0

;restoring old interrupt vector
mov dx,[old_off]
mov ds,[old_seg]
mov ax,0x2500 ;setting back original int 0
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
call hook_int0

mov ax,0x4C00
int 0x21