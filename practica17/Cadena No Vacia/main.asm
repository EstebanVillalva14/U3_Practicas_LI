INCLUDE Irvine32.inc
;materia: Lenguajes de Interfaz
;alumno: Jose Esteban Villalva Felix
;horario: 9:00 - 10:00
;docente: Dr. José Luis Medina Jiménez
;práctica: 01
;descripción: crear un programa que valide si una cadena esta vacia o no

.data
    mensaje1 BYTE "Ingresa una cadena, o no", 0
    mensaje2 BYTE "Entrada Vacia", 0
    mensaje3 BYTE "Entrada no Vacia", 0
    buffer BYTE 50 DUP(0)                   ;reserva 50 bytes que son donde readstring va a guardar lo que se escriba
.code
main PROC
    mov edx, OFFSET mensaje1
    call WriteString
    call crlf
    mov edx, OFFSET buffer                  ;le dice donde se va a guardar
    mov ecx, 49
    call ReadString                         ;lee del teclado
    call ValidarNoVacia                     ;llama al proceso validarnovacia
main ENDP
ValidarNoVacia PROC
    mov ebx, 0                              ;ebx se le da el valor de 0
    CMP eax, ebx                            ;se compara eax (la cantidad de caracteres) con ebx (0)
    JE Vacia                                ;si los dos tienen 0, salta a vacia
NoVacia:                                    ;imprime el mensaje de que no esta vacia y salta a fin
    mov edx, OFFSET mensaje3
    call WriteString
    JMP fin
Vacia:
    mov edx, OFFSET mensaje2
    call WriteString
    JMP fin
fin:                                        ;termina el codigo
    exit
ValidarNoVacia ENDP
END main
