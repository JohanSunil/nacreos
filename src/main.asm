org 0x7C00
bits 16

%define ENDL 0x0D, 0x0A
start:
 jmp main

; a function to print a string
puts:
  push si
  push ax

.loop:
  lodsb        ; load the next character into al
  or al, al    ; check if it is null
  jz .done     ; if it is, we are done

  mov ah, 0x0E ; BIOS teletype function
  mov bh, 0    ; page number
  int 0x10     ; call BIOS
  
  jmp .loop    ; NOTE: please do not forget to call jump next time

.done:
  pop ax
  pop si
  ret

main:
  ; setup data segments
  mov ax, 0 
  mov ds,  ax 
  mov es, ax 

  ;setup stack
  mov ss, ax
  mov sp, 0x7C00

  ; print the message
  mov si, message
  call puts

  hlt 

.halt:
  jmp .halt

; data section
message: db 'Hello, World!', ENDL, 0

; Fill the rest of the sector with zeros and append the boot signature
times 510 - ($ - $$) db 0  
db 0x55, 0xAA  
