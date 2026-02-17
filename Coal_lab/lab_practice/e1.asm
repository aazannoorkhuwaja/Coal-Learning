;[org 0x0100]
;jmp start
;save_demo:
;push ax
;push bx
;mov ax, 1111h
;mov bx, 2222h
;pop bx
;pop ax
;ret
;start:
;mov ax, 9999h
;mov bx, 8888h
;call save_demo
;mov ax, 0x4c00
;int 0x21
;





;[org 0x0100]
;jmp start
;string: db 'aazan noor'
;length: dw 10
;
;print_at_address:
;push bp
;mov bp,sp
;push ax
;push bx
;push dx
;push di
;push si
;push cx
;;mov si,[bp+10]
;;mov cx,[bp+8]
;;mov bx,[bp+6]
;;mov dx,[bp+4]
;mov ax,80
;mov bx,[bp+6]
;mul bx
;mov dx,[bp+4]
;add ax,dx
;shl ax,1
;mov di,ax
;mov ax,0xb800
;mov es,ax
;mov si,[bp+10]
;mov cx,[bp+8]
;mov ah,0Fh
;loop1
;mov al,[si]
;mov [es:di],ax
;add si,1
;add di,2
;loop loop1
;pop cx
;pop si
;pop di
;pop dx
;pop bx
;pop ax
;
;ret 8
;
;start:
;mov bx,23 ;row i taken
;mov dx,40 ;col i taken
;
;mov ax,string ;address of string
;
;;pushing as parameters in stack
;push ax
;push word[length]
;push bx ;this is row 
;push dx ;this is column
;call print_at_address
;
;mov ax,0x4c00
;int 0x21
;




;
;;to reverse numbers
;[org 0x0100]
;jmp start
;numbers: dw 60,50,40,30,20,10
;count: dw 6
;
;rev_array:
;push bp
;mov bp,sp
;push ax
;push bx
;push cx
;push si
;push di
;push dx
;mov si,[bp+6]
;mov cx,[bp+4]
;mov dx,cx
;dec dx
;shl dx,1;10
;mov di,si ;in si points to 60
;add di,dx ;now  di points to 10
;rev:
;cmp si,di
;jge done
;
;mov ax,[si]
;xchg ax,[di]
;mov [si],ax
;add si,2
;sub di,2
;jmp rev
;
;done:
;pop dx
;pop di
;pop si
;pop cx
;pop bx
;pop ax
;pop bp
; 
;ret 4
;
;start:
;mov ax,numbers
;push ax
;push word[count]
;
;call rev_array
;
;mov ax,0x4c00
;int 0x21


;for printing boundaries

[org 0x0100]
jmp start
draw_box:
push bp
mov bp,sp
push ax
push bx
push cx
push dx
push si
push di

;width 
mov cx,[bp+6]
mov bx,[bp+10];row
mov dx,[bp+8];col
;offset
mov ax,80
mul bx
add ax,dx
shl ax,1
mov di,ax

mov ax,0xb800
mov es,ax

;for top line
mov al,'#'
mov ah,0x0F
rep stosw


mov cx,[bp+4];height
mov bx,[bp+10]
add bx,1
;vertical line from left and right
vertical_col:
push cx
mov ax,80
mul bx
mov dx,[bp+8]
add ax,dx
shl ax,1
mov di,ax
mov [es:di],0xF23


mov ax,80
mul bx
mov dx,[bp+8];col
add dx,[bp+6];col+width
dec dx ;remaining for last vertical line on right
add ax,dx
shl ax,1
mov di,ax
mov [es:di],0x0F23

inc bx
pop cx
loop vertical_col

;now last width
mov bx,[bp+10]
add bx,[bp+4];adding height
dec bx
mov ax,80
mul bx
add ax,[bp+8]
shl ax,1
mov cx,[bp+6]
mov di,ax
mov ax,0x0F23
rep stosw

pop di
pop si
pop dx
pop cx
pop bx
pop ax
pop bp
ret 8


start:
mov bx,10 ;row
mov dx,5 ;col
mov si,30 ;width
mov cx,8 ;height
push bx ;pushing row
push dx ;pushing col
push si ;pushing width
push cx ;pushing height
call draw_box

mov ax,0x4c00
int 21h




[org 0x0100]
mov ax, 0xb800
mov es, ax
mov di, 0 ; Start position (Top Left)
mov cx, 20 ; Move 50 steps
forward:
mov byte [es:di], 'O' ; Draw character
mov byte [es:di+1], 0x07 ; Draw attribute (White on Black)
call delay ; Pause execution
mov byte [es:di], ' ' ; Clear character (erase)
add di, 2 ; Move to next cell (2 bytes per cell)
loop forward

mov cx,20
backward:
mov byte [es:di], 'O' ; Draw character
mov byte [es:di+1], 0x07 ; Draw attribute (White on Black)
call delay ; Pause execution
mov byte [es:di], ' ' ; Clear character (erase)
sub di, 2 ; Move to next cell (2 bytes per cell)
loop backward
mov ax, 0x4c00
int 21h
delay:
mov ax, 0ffffh ; Load max value
d1: dec ax
jnz d1 ; Jump if not zero
ret