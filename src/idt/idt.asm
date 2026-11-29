section .asm

extern int21h_handler
extern no_interrupt_handler

global int21h
global idt_load
global no_interrupt
global enable_interrupts
global disable_interrupts

enable_interrupts:
    sti
    ret

disable_interrupts:
    cli
    ret
    
idt_load:

    push ebp
    mov ebp, esp

    ; this is where the fn begins. everything outside is how we make it c compatible
    mov ebx, [ebp+8]
    lidt [ebx]
    ; done

    pop ebp
    ret

int21h:
    cli ; suspend interrupt handling

    pushad
    call int21h_handler
    popad

    sti ; resume interrupt handling
    iret

no_interrupt:
    cli ; suspend interrupt handling

    pushad
    call no_interrupt_handler
    popad

    sti ; resume interrupt handling
    iret
