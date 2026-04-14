section .text
global _start

_start:

    jmp short dummy

imprimir_str:
        pop ecx                 ; ecx => "ganaste seth"
        mov al,4                ; syscall write: #4
        xor ebx,ebx
        inc ebx                 ; stdout = 1
        xor edx,edx
        mov dl,13               ; longitud = 13
        int 0x80

        mov al,1                ; syscall exit
        dec ebx                 ; ebx = 0
        int 0x80

dummy:
        call imprimir_str
        db 'ganaste seth'