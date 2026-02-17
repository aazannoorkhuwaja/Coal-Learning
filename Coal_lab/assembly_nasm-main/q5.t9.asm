[org 0x100]

mov ax,1111h
mov bx,2222h

push ax ;as 1111h at top 
push bx ;as 2222h now at top of stack and 1111h below this

mov ax,0  ;clearing registers for safe side
mov bx,0  

pop ax  ; as here from stack top value:2222h to ax
pop bx  ; as here from stack top value:1111h to bx

;so now previous ax=1111h and now ax=2222h
;so now previous bx=2222h and now bx=1111h

mov ah,4Ch
int 21h