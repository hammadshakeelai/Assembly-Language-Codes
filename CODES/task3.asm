
[org 0x0100]
;Write a program to find the maximum of two
;numbers using direct addressing mode.

mov ax,[num1]
mov bx,[num2]
cmp ax,bx ; is ax bigger than bx
je equal
ja bigger
jb smaller
equal:
mov [max],ax
jmp exit
bigger:
mov [max],ax
jmp exit
smaller:
mov [max],bx
jmp exit



exit:
mov ax,0x4c00
int 0x21
num1 dw 5
num2 dw 2
max  dw 0
