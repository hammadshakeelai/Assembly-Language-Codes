
[org 0x100]

mov bx,arr
mov cx,8
;loop
label:
    ; bring val
    mov ax,[bx]
    ; even
    and ax,1
    jz iseven
    eback:
    and ax,1
    jnz isodd
    oback:

    add bx,2
    loop label



mov ax,0x4c00
int 0x21

iseven:
    mov dx,[even]
    inc dx
    mov [even],dx
    jmp eback
isodd:
    mov dx,[odd]
    inc dx
    mov [odd],dx
    jmp oback

arr dw 1,3,5,2,7,4,1,3
even dw 0
odd dw 0
