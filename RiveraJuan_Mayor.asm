.data
    msg_cantidad: .asciiz "¿Cuantos numeros deseas comparar? (3 a 5): "
    msg_error:    .asciiz "Error, el valor debe ser entre 3 y 5.\n"
    msg_numeros:  .asciiz "Introduce un Numero: "
    msg_resultado:.asciiz "\nEl mayor es: "

.text
.globl main
main:
pedir_cantidad:
    # Preguntar cuantos numeros
    li $v0, 4
    la $a0, msg_cantidad
    syscall

    li $v0, 5        # leo la cantidad
    syscall
    move $t1, $v0    # $t1 guarda esa cantidad

    # Validacion simple
    blt $t1, 3, error_cantidad
    bgt $t1, 5, error_cantidad
    j iniciar

error_cantidad:
    li $v0, 4
    la $a0, msg_error
    syscall
    j pedir_cantidad   # vuelvo a preguntar

iniciar:
    li $t0, 0          # contador
    li $t2, -2147483648  # arranco con un valor bien bajo

leer_loop:
    beq $t0, $t1, fin_mayor  # si ya lei todos, salgo

    # pedir numero al usuario
    li $v0, 4
    la $a0, msg_numeros
    syscall

    li $v0, 5
    syscall
    move $t3, $v0     # lo que digite queda en $t3

    # comparar con el mayor actual
    bgt $t3, $t2, nuevo_mayor
    j siguiente

nuevo_mayor:
    move $t2, $t3     # actualizo el mayor

siguiente:
    addi $t0, $t0, 1  # sumo al contador
    j leer_loop

fin_mayor:
    # mostrar resultado final
    li $v0, 4
    la $a0, msg_resultado
    syscall

    li $v0, 1
    move $a0, $t2
    syscall

    # salir del programa
    li $v0, 10
    syscall
