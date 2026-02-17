[org 0x0100]
jmp start

arr db 5,10,15,20,25
encryp db 0,0,0,0,0 ;where we will store numbers 
key db 0A5h ;key with which we encrypt our data
count db 5

start:
    mov bl,0 ; this will keep index for array
    mov cl,[count] ; in cl will keep loop iteration data
encrypt_loop:
    mov al,[arr+bl]
    mov dl,bl ;copying index to dl to dont change index original it self
    inc dl
    mov cl,dl ;move shift amount into cl
    shl al,cl ;shifting left by index+1 according to instructions
    xor al,[key] ;as to encrypt xor with constant key
    mov [encryp+bl],al ;storing encrypted values in encryp array
    inc bl ;now moving original index to next
    mov cl,[count] ;restore cl for loop
loop encrypt_loop

done:
    mov ax,0x4c00
    int 0x21
