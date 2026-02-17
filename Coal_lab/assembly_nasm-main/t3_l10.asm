[org 0x0100]
jmp start

sub3:
    mov ah,0x02 ;here make changes in sub 3
    mov dl,'C'
    int 0x21
    ret ;here return to sub2

sub2:
    call sub3 ;directly enter into sub3
    mov ah,0x02
    mov dl,'B'
    int 0x21
    ret ;here return to sub1

sub1:
    call sub2 ;go into sub 2 function
    mov ah,0x02
    mov dl,'A'
    int 0x21
    ret ;here return to start label and continue

start:
    call sub1 ;start into sub 1 function
    mov ah,0x02
    mov dl,' '
    int 0x21

    mov ax, 0x4c00
    int 0x21