[org 0x0100]
jmp start

array db 5,10,15,20,25
encrypted db 0,0,0,0,0
decrypted db 0,0,0,0,0
key db 0A5h
count db 5

start:
    mov bl,0              
    mov cl,[count]        

encrypt_loop:
    mov al,[array+bl]     
    mov dl,bl             
    inc dl                
    mov cl,dl             
    shl al,cl             
    xor al,[key]          
    mov [encrypted+bl],al 
    inc bl               
    loop encrypt_loop

;now for decript
;mov si,0 same as previous starting index
;here we will reverse the whole process by using shr and xor to get original values decrypted
    mov bl,0
    mov cl,[count]
decrypt_loop:
    mov al,[encrypted+bl] ;this will load encrypt numbers in al
    xor al,[key] ;this will reverse encription by using constant key
    mov dl,bl
    inc dl ;as dl=index+1 there it is same as encryption logic
    mov cl,dl ;here cl = shift amount
    shr al,cl ;here shifting right to get back original which we shifted left
    mov [decrypted+bl],al ;storing back into the array of decrypted data
    inc bl
    loop decrypt_loop

done:
mov ax,0x4c00
int 0x21
