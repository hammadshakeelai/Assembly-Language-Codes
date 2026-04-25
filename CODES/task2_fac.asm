
[org 0x0100]
;using direct addressing mode.

mov ax,[factorial_of]
mov cx,ax
sub cx,1

back:
mul cx
loop back

mov ax,0x4c00
int 0x21

factorial_of dw 6
