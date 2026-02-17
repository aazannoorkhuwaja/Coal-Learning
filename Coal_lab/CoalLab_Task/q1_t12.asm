[org 0x0100]
jmp start
name: db 'Aazan' ;my name to print
name_length: dw 5 ; length
print_at_address:
    push bp
    mov  bp,sp
    ;saved registers which i will use in subroutine
    push es
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    mov  ax,0B800h; to access video memory
    mov  es,ax

    mov  si,[bp+10] ; storing string address in si
    mov  cx,[bp+8] ; cx in which moving length
    mov  bx,[bp+6] ; bx which will contain row from stack from bp+6
    mov  dx,[bp+4] ; dx will contain columns from bp+4
    mov  ax,80 ; col in each row
    mul  bx ;ax=80*row this will give us total columns in rows
    add  ax,dx ;ax=row*80 + col now adding that col with given columns
    shl  ax,1 ;ax=(row*80 + col)*2 to as each cell is of 2 bytes to get exact cell multiply by 2
    mov  di,ax ;moving offset in di 
print_loop:
mov al,[si] ;character from string in al
mov ah,0x0F ;this is attribute
mov [es:di],ax;will write at calculated position
add si,1 ; move to next character
add di,2 ; now move to next video memory cell
loop print_loop
    ; restore registers
    pop  di
    pop  si
    pop  dx
    pop  cx
    pop  bx
    pop  ax
    pop  es
    pop  bp
    ret  8 ;4 parameters col,row,len,name 8 bytes
start:
    mov  bx,12 ; row i choosed
    mov  dx,40 ; the col i choose means these will be coordinates to show my name in that es          
    mov  ax,name ;moving address of my name label in ax

    push ax ;pushing them on stack
    push word[name_length] ;pushing them on stack
    push bx ;pushing them on stack
    push dx ;pushing them on stack
    call print_at_address
    
    mov  ax,0x4c00
    int  0x21
