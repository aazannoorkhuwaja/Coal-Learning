[org 0x0100]
jmp start

string: db 'Assembly Language',0
len: dw 17

search_char:
push bp
mov bp,sp
;saving registers which i will use
push es
push ax
push bx
push cx
push si
push di

push ds
pop es ;es must conform to ds for scasb

mov di,[bp+6] ;param1 string address
mov cx,[bp+4] ;param2 length
mov al,'a'    ;character i want to search

cld ;forward direction
repne scasb ;scanning string until match or end
jnz not_found ;if not found jump

;calculating position
mov dx,[bp+4] ;total length
sub dx,cx ;length minus remaining count
dec dx ;adjusting index
jmp done_search

not_found:
mov dx,0FFFFh ;indicator that not found

done_search:
;restore registers
pop di
pop si
pop cx
pop bx
pop ax
pop es
pop bp
ret 4 ;removing 2 parameters

start:
mov ax,string
push ax ;pushing string address
mov ax,[len]
push ax ;pushing length
call search_char

;dx now has the position
mov ax,0x4C00
int 0x21