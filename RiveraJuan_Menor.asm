.data
    msg_cantidad:  .asciiz "¿Cuantos numeros deseas comparar? (3 a 5): "
    msg_error:     .asciiz "Error -> debe ser entre 3 y 5.\n"
    msg_numero:    .asciiz "Ingrese un numero: "
    msg_resultado: .asciiz "\nEl menor es: "

.text
.globl main
main:
pedir_cantidad:
    # pregunto la cantidad
    li $v0, 4
    la $a0, msg_cantidad
    syscall

    li $v0, 5         # leo lo que puso
    syscall
    move $t1, $v0     # en $t1 queda la cantidad

    # validar rango (3 a 5)
    blt $t1, 3, error_cantidad
    bgt $t1, 5, error_cantidad
    j iniciar

error_cantidad:
    li $v0, 4
    la $a0, msg_error
    syscall
    j pedir_cantidad

iniciar:
    li $t0, 0          # contador de numeros leidos
    li $t2, 2147483647 # inicializo con max int (valor bien alto)

leer_loop:
    beq $t0, $t1, fin_menor   # si contador == cantidad, termino

    # pedir numero
    li $v0, 4
    la $a0, msg_numero
    syscall

    li $v0, 5
    syscall
    move $t3, $v0     # guardo en $t3 el numero que entro

    # comparar con el menor actual
    blt $t3, $t2, nuevo_menor
    j siguiente

nuevo_menor:
    move $t2, $t3     # actualizo el menor

siguiente:
    addi $t0, $t0, 1  # contador++
    j leer_loop

fin_menor:
    # mostrar resultado final
    li $v0, 4
    la $a0, msg_resultado
    syscall

    li $v0, 1
    move $a0, $t2
    syscall

    # salir
    li $v0, 10
    syscall
