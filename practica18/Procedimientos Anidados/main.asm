INCLUDE Irvine32.inc
;materia: Lenguajes de Interfaz
;alumno: Jose Esteban Villalva Felix
;horario: 9:00 - 10:00
;docente: Dr. José Luis Medina Jiménez
;práctica: 02
;descripción: practica llamando a un procedimiento dentro de otro

.data
    mensaje1 BYTE "inicio del programa ", 0
    mensaje2 BYTE "Entra al procedimiento",0
    mensaje3 BYTE "Entra al segundo procedimiento",0
.code
main PROC
    mov edx, OFFSET mensaje1
    call WriteString
    call Crlf
    call MensajeAviso                       ;llama al primer procedimiento
    mov eax, 10
    mov eax, 20
    exit
main ENDP
MensajeAviso PROC                           ;inicio del primer procedimiento
    mov edx, OFFSET mensaje2
    call WriteString
    call Crlf
    call MensajeAviso2                      ;llama al segundo procedimiento
    ret                                     ;obtiene la direccion de retorno de la pila y regresa a la instruccion siguiente a call
MensajeAviso ENDP
MensajeAviso2 PROC                          ;inicio del segundo procedimiento
    mov edx , OFFSET mensaje3
    call WriteString
    call Crlf
    ret
MensajeAviso2 ENDP                          ;fin del segundo procedimiento
END main
