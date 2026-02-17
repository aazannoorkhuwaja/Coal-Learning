[org 0x0100]

mov ax,0xb800
mov es,ax

mov di,5 ;row 5 here in di 
mov ax,80; as 80 col in each row
mul di  ;ax=ax*di this will give 400 means these are spaces which before 5 rows taken
shl ax,1 ;multiply by 2 bcz each character takes 2 bytes so ax will be 800 which is row 5th and col 0 
mov di,ax ; moving back ax in di through which we move in es

;total columns=80*3=240 to clear from row 5 to row 7
mov cx,240

clr_loop:
    mov word[es:di], 0x0720 ;space 0x20 , attribute 07h
    add di,2
    loop clr_loop
    
mov ax, 0x4c00
int 0x21
