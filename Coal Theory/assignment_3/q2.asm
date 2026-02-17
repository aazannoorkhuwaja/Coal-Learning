[org 0x0100]
jmp start
src: db "Assembly Language Programming is powerful, efficient, and close to the hardware.", 0
des: times 100 db 0  ;according to an article from internet 100 generates space of 100
main_copy:
    ;saving registers which i will use
    push es
    push ax
    push si
    push di
    ;setting registers 
    push ds
    pop es ;making sure es is pointing to my data segment (where des is)

    mov si,src ;si is the source address
    mov di,des ; di is the destination address
    
    cld ;for forward movement

copy_loop:
    lodsb ;loading byte from [ds:si] into al then si moves next
    stosb ;storing byte from al into [es:di] then di moves next
    cmp al, 0 ;checking for null 
    jne copy_loop ;if not zero continuing the copy loop
    ;restoring registers
    pop di
    pop si
    pop ax
    pop es
    ret

start:
    call main_copy
    mov ax, 0x4c00
    int 0x21