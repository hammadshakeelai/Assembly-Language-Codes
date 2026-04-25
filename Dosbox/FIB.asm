
[org 0x100]

mov cx,[N]
mov bx,Arr
mov ax,[bx]
add bx,2
mov dx,[bx]
add bx,2

label:
    add ax,dx
    mov [bx],ax
    jmp swapAxDx
    back:
    add bx,2
    loop label

mov ax,0x4c00
int 0x21

swapAxDx:
    xor ax,dx
    xor dx,ax
    xor ax,dx
    jmp back

N: dw 6
Arr: dw 0,1,0,0,0,0
