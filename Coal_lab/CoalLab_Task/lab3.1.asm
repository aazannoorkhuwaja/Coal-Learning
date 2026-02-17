[org 0x0100]

mov ax, [population]	; here al is 8bit lower regiter which accepts only definebyte(db) not defineword (dw) like population which is define word can't be moved into 			; al 8bit register thats why this is size mismatch.
mov bl, [score]		; here bx is 16bit register which can't accepts (db) like score thats why this is size mismatch.


mov ax, 0x4c00
int 0x21

score: db 100
population: dw 2500h
initial: db 'F'
numbers: db 10,20,30,40
