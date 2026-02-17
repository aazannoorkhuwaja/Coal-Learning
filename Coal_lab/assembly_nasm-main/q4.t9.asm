[org 0x100]
jmp start
    arr: dw 90,80,70,60,50,40,30,20,10,2
    total_sum: dw 0

sum_arr: ;subroutine for sum of array values to total sum
add [total_sum],ax
ret

start:
    mov si,0
    mov cx,10
loop1:
    mov ax,[arr+si]
    CALL sum_arr
    add si,2
   
loop loop1

mov ax ,0x4c00
int 0x21