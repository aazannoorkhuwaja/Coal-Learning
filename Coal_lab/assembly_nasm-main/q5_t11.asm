[org 0x0100]
jmp start
string: db 'aazan noor'
length: dw 10

print_at_address:
;first push bp to access parameters
push bp
mov bp,sp

;pushing the registers thorough which i access vga and then moving through row and col
push es
push ax
push bx
push cx
push dx
push si
push di

mov ax,0xb800 ;vga access
mov es,ax

;accessing parameters in subroutine
mov si,[bp+10] ;string address at bp+10 into si
mov cx,[bp+8] ;length at bp+8 accessing through cx
mov bx,[bp+6] ;row at bp+6
mov dx,[bp+4] ;col at bp+4

    mov ax,80 ;as total 80 col
    mul bx ;ax= 23* 80 which is 1840
    add ax,dx ; ax=1840+40
    shl ax,1 ;1880*2
    mov di,ax ;in di we have 3760 which is offset in bytes


print_loop:
    mov al,[si] ; each character of that string in first byte of ax
    mov ah,0x0F ; attributes bright white
    mov [es:di],ax ;moving at es:3760

    add si,1 ;next character in aazan noor as total 10
    add di,2 ;means at row 23 and 40 col we are printing
    loop print_loop

;before coming out from stack poping back data
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    pop es
    pop bp
    ret 8 ;as 4 parameters so ret 8


start:
mov bx,23 ;row i taken
mov dx,40 ;col i taken

mov ax,string ;address of string

;pushing as parameters in stack
push ax
push word[length]
push bx ;this is row 
push dx ;this is column
call print_at_address

mov ax,0x4c00
int 0x21

