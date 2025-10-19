; section .data ; La sesión de 'data' es para declarar datos que son estaticos
    ; msg db "Hello world",10 
    ; 'msg' es la variable que almacena el string
    ;'db' significa 'define bytes' asigna los bytes necesarios para para almacenar el string

section .text ; La sesión de inicio de programa que se puede escribir codigo ejecutable
    global _start ; Llama a la función _start

squart:
    push rbp
    mov  rbp, rsp

    sub  rsp, 16
    mov  [rbp-4], rbx
    mov  rcx, [rbp-4]
    imul rcx, rcx

    mov rsp, rbp
    pop rbp
    ret

_start:
    push rbp
    mov  rbp, rsp

    mov  rbx, 10

    call squart

    mov  rax, 1
    mov  rdi, 1
    mov  rsi, rcx
    mov  rdx, 12
    syscall
    mov  rcx, 0
    mov  rsp, rbp
    pop  rbp
    jmp .exit

.exit:
    mov rax, 60
    mov rdi, 0
    syscall
