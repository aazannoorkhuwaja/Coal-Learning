[org 0x0100]
jmp start
num: dw 1,2,3,4,5,6,7,8,9
count: dw 9

sum_array:
    push bp
    mov bp,sp
    push si
    push cx
    sub sp,2 ;local variable created
    mov si,[bp+6] ; array address in si
    mov cx,[bp+4] ; count got in stack through bp back to cx
    mov word[bp-2],0   
loop1:
    mov ax,[si] ;getting array elements
    add [bp-2],ax ;adding and result in local variable
    add si,2 ;through si moving to next element in array
    dec cx
    jnz loop1

    mov ax,[bp-2];result in ax of sum
    pop cx ;poping back registers which i used
    pop si
    mov sp, bp
    pop bp
    ret 4 ;bcz now we have two parameters so we also have to clear them 

start:
mov ax,num
push ax
push word[count]
call sum_array
mov ax, 0x4c00
int 0x21
