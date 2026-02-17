[org 0x0100]
jmp start
numbers: dw 60,50,40,30,20,10
count: dw 6

rev_array:
push bp
mov bp,sp

;for local variable
sub sp,2

mov si,[bp+6]
mov cx,[bp+4]

;set right pointer
mov ax,cx ; as total elements are 6
dec ax ;decreasing because in real count from 0 to 5 which is 6 elements
shl ax,1 ;mul by 2 bcz dw as 2 bytes each value of array this will give us index of last value in array 
mov di,si ;first moving address of first element 
add di,ax ; now di will point at last element which is right pointer
; and si is left pointer

rev_loop:
    cmp si,di ;compare if left pointer >= right pointer
    jge done ;if yes, array is fully reversed

; else swap logic
mov ax,[si]      
mov [bp-2],ax ;left element in local variable as local here is just like temp

mov ax,[di]      
mov [si],ax ;right element on the place of left

mov ax,[bp-2]    
mov [di],ax ;left element from local variable on the place of right

;moving left and right pointers
add si,2 
sub di,2 
jmp rev_loop

done:
add sp,2; removing local variable
pop bp
ret 4 ;4 bcz 2 variables 

start:
mov ax,numbers
push ax
push word[count]

call rev_array

mov ax,0x4c00
int 0x21