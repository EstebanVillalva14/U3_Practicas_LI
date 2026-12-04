INCLUDE Irvine32.inc
;materia: Lenguajes de Interfaz
;alumno: Jose Esteban Villalva Felix
;horario: 9:00 - 10:00
;docente: Dr. José Luis Medina Jiménez
;práctica: 04
;descripción: practicar el uso de paramtros por medio de una operaciones aritmetica

MostrarMensaje MACRO texto                  ;crea la macro y obtiene como parametro texto
    mov edx, OFFSET texto
    call WriteString
    call Crlf
ENDM
multiplicacion MACRO num1, num2             ;crea la macro y obtiene como parametros num1 y num2
    mov eax, num1
    imul eax, num2                          ;multiplica eax (num1) por num2
    call WriteInt
    call Crlf                               ;imprime un salto de linea
ENDM
.data
    mensaje1 BYTE "Inicio del programa", 0
    mensaje2 BYTE "Fin del programa.", 0
.code
main PROC
    MostrarMensaje mensaje1                 ;llama a la macro y le manda como parametro mensaje1
    MostrarMensaje mensaje2
    multiplicacion 5, 3                     ;llama a la macro y le manda como parametros 5 y 3 (5 para num1 y 3 para num2)
    exit
main ENDP
END main
