[org 0x0100]
jmp start

array: dw 10,20,30,40,50,60,70,80,90,100
array_count: dw 10

sum_array:
;same as before using bp
    push bp
    mov bp,sp
    push si
    push cx

    mov si,[bp+6] ;si=array start address at bp+6
    mov cx,[bp+4] ;cx=loop count 
    xor ax,ax ;clearing ax=0

next_element:
    add ax,[si] ;adding cuurent element with ax
    add si,2
    loop next_element ;will dec cx and jump if not zero 

    pop cx; restoring used registers
    pop si
    pop bp ;restoring back bp
    ret 4 ; this will help in clearing stack and removing 4 bytes of parameters

start:
    mov ax,array ;array label address will be in ax
    push ax ;array address pushed in stack as parameter
    
    mov ax,[array_count]
    push ax ;pushing array_count value in stack as parameter 2

    call sum_array
    mov ax, 0x4c00
    int 0x21