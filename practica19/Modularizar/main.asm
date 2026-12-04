INCLUDE Irvine32.inc
;materia: Lenguajes de Interfaz
;alumno: Jose Esteban Villalva Felix
;horario: 9:00 - 10:00
;docente: Dr. José Luis Medina Jiménez
;práctica: 03
;descripción:

.data
    mensaje1 BYTE "Inicio del programa", 0
    mensaje2 BYTE "Entra al procedimiento", 0
    mensaje3 BYTE "Fin del programa.", 0
.code
main PROC
    mov edx, OFFSET mensaje1
    call WriteString                        ;imprime mensaje1
    call Crlf
    call MensajeAviso                       ;entra al procedimiento
    mov eax, 10
    call MensajeAviso                       ;entra al prcedimiento
    mov eax, 20
    mov edx, OFFSET mensaje3
    call WriteString
    call Crlf
    exit                                    ;termina el programa
main ENDP
MensajeAviso PROC                           ;inicio del procedimiento
    mov edx, OFFSET mensaje2
    call WriteString                        ;iprime mensaje3
    call Crlf
    ret                                     ;obtiene la direccion de retorno de la pila de la siguiente instruccion al call
MensajeAviso ENDP
END main
