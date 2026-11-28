section .asm

global idt_load

idt_load:

push ebp
mov ebp, esp

; this is where the fn begins. everything outside is how we make it c compatible
mov ebx, [ebp+8]
lidt [ebx]
; done

pop ebp
ret
