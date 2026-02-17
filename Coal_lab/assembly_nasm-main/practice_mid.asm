;for multiply numbers by using shift and add instructions 
[org 0x0100]

jmp start
result: dw 0

start:
    mov ax,5
    mov bx,3
    mov cx ,16

loop1:
    test bx , 1
    jnz multiplicand_add

    jmp skip   
multiplicand_add:
    add [result],ax
            
            skip:
                shl ax,1
                shr bx,1
                dec cx
                jnz loop1

mov ax , 0x4c00
int 0x21

; next add
[org 0x0100]
{
    mov al, 05h
    mov bl,03h
    add al ,bl
    mov cl, al

    mov ax , 0x4c00
    int 0x21
}

;subtract
{
    [org 0x0100]
    mov al, [b]
    sub al,[a]
    mov [c],al

    mov ax , 0x4c00
    int 0x21

    a: db 20h
    b: db 15h
    c: db 0
}

;multiplya and divide
[org 0x0100]
{
    mov al,[a] 
    mul al,[b]
    div al,5
    mov [res],al


 mov ax , 0x4c00
 int 0x21

    a: db 20h
    b: db 15h
    res: db 0
}

;2. Addressing Modes
[org 0x0100]
{
    ;direct addressing
    jmp start
    x: dw 20
    y: dw 42
    sum: dw 0

    start:
    {
        mov ax, [x]
        add ax, [y]
        mov [sum],ax
    }
    mov ax , 0x4c00
    int 0x21

}
; register indirect
[org 0x0100]
{
    jmp start
    x: dw 20,30,40,50,60
    sum: dw 0
    start:
    mov cx,10

    next:
 
    {

        mov bx, x
        add ax, [bx]
        add bx,2
        dec cx
        jnz next
    }
      mov [sum],ax
    mov ax , 0x4c00
    int 0x21

}
;indexed based addressing
[org 0x0100]
{
    jmp start
    x: dw 20,30,40,50,60
    sum: dw 0

    start:
   mov cx,10
    next:
 
    {

        mov bx, x
        mov si,0
        add ax, [bx+si]
        add si,2
        dec cx
        jnz next
    }
      mov [sum],ax
    mov ax , 0x4c00
    int 0x21

}

;find largest element in array
[org 0x0100]

    jmp start
    x: dw 20,30,40,50,60
    max: dw 0

    start:
    mov ax,cs
    mov ds,ax
    mov bx,x
    mov ax ,[bx]
    mov [max],ax
    mov cx,4

    next_cheak:
    add bx,2
    mov dx ,[bx]
    cmp [max],dx ;if(max>=dx)
    jae skip_update
    ;else
    mov [max],dx

    skip_update:
    loop next_cheak

    mov ax,0x4c00
    int 0x21

;find smallest
[org 0x0100]

jmp start
 data: dw 20,30,40,50,60
 min: dw 0

start:
mov ax,cs
mov ds,ax

mov bx,data
mov ax,[bx]
mov [min],ax
mov cx,4

loop1:
add bx,2
mov dx ,[bx]
cmp [min],dx ;if(min<=current)
jbe skip_upda

mov [min],dx

skip_upda:
loop loop1

mov ax,0x4c00
int 0x21

;count positive and negative numbers 
[org 0x0100]
jmp start
data: dw 10,20,-1,2,-5,4,2,5,6
c_pos: dw 0
c_neg: dw 0


start:
mov ds,cs

mov bx,data
mov si,0
mov cx,9

loop1:
mov ax,[bx+si]
cmp ax,0
jg store_pos

mov ax,[c_neg]
add ax,1
mov [c_neg],ax
jmp next_i


store_pos:
mov ax,[c_pos]
add ax,1
mov [c_pos],ax


next_i:
add si,2
loop loop1






