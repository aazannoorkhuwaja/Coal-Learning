[org 0x0100]
jmp start
array: dw 10,20,30,40,50 
array_count: dw 5
sum_array:
    push bp
    mov bp,sp
    push si
    push cx
    mov si,[bp+6]
    mov cx,[bp+4]
    xor ax,ax

sum_loop:
    add ax,[si]
    add si,2
    loop sum_loop

    pop cx ;restore used registers
    pop si
    pop bp                  
ret 4 ;removing addresses and count

;to find average subroutine here
avg_array:
    push bp
    mov bp,sp
    push dx ;saving dx will be used in div
    push bx ;saving bx will be used as divisor
    
    ;pushing parameters for sum_array call:
    mov ax,[bp+6] ;getting address
    push ax ;push address p1 from sub array
    mov ax,[bp+4] ;getting count
    push ax ;push count p2 from sub array

    call sum_array
    ;the sum_array uses ret 4 so no sp adjustment needed here.
    ;for sum/count
    mov bx, [bp+4] ;bx=count as divisor
    xor dx, dx ;dx=0 high word for divison
    div bx ;ax=ax/bx

    pop bx
    pop dx
    pop bp
    ret 4;removes address and count for avg_array

start:
    mov ax,array
    push ax 
    mov ax,[array_count]
    push ax
    
    call avg_array
    ;ax now holds the average 150/5=30

    mov ax, 0x4c00
    int 0x21