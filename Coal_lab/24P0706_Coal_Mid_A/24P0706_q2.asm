[org 0x0100]

jmp start
num: db 3,6,9,12,15,18,21,24
sum_total: db 0
count_greater: db 0


start:
mov ax,cs
mov ds,ax
;making cs and ds same to point them at soame address
xor ax,ax

mov si,0
mov cl,7
mov al,0
loop1:
mov dl,[num+si]
add al,dl
add si,1

cmp dl,10
jg count

    count:
    add bl,1

loop loop1

mov [sum_total],al
mov [count_greater],bl

mov ax,0x4c00
int 0x21



