.data
    msg_pedir:   .asciiz "¿Cuantos terminos de Fibonacci quieres? "
    msg_serie:   .asciiz "\nSerie: "
    msg_suma:    .asciiz "\nSuma total: "

.text
.globl main
main:
    # pedir cantidad de terminos
    li $v0, 4
    la $a0, msg_pedir
    syscall

    li $v0, 5        # leo el numero
    syscall
    move $t0, $v0    # $t0 = cantidad de terminos (n)

    # inicializo variables
    li $t1, 0        # primer valor fibo
    li $t2, 1        # segundo valor fibo
    li $t3, 0        # contador
    li $t4, 0        # acumulador de la suma

    # imprimir titulo de la serie
    li $v0, 4
    la $a0, msg_serie
    syscall

loop_fibo:
    beq $t3, $t0, fin_fibo   # si contador == n termino

    # imprimir el valor actual ($t1)
    li $v0, 1
    move $a0, $t1
    syscall

    # espacio despues del numero
    li $v0, 11
    li $a0, 32     # ASCII espacio
    syscall

    # acumular en suma
    add $t4, $t4, $t1

    # calcular siguiente numero
    add $t5, $t1, $t2
    move $t1, $t2
    move $t2, $t5

    # contador++
    addi $t3, $t3, 1
    j loop_fibo

fin_fibo:
    # imprimir mensaje suma
    li $v0, 4
    la $a0, msg_suma
    syscall

    # imprimir la suma
    li $v0, 1
    move $a0, $t4
    syscall

    # salir del programa
    li $v0, 10
    syscall
