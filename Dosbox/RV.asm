
[org 0x0100]

mov cx,5

mov bx,source
mov di,destination
add di,4
std
label:
	mov al,[bx]
	inc bx
	stosb
	loop label


mov ax,0x4c00
int 0x21

source db 1,2,3,4,5
destination db 0,0,0,0,0
