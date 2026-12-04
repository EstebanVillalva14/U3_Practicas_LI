INCLUDE Irvine32.inc
;materia: Lenguajes de Interfaz
;alumno: Jose Esteban Villalva Felix
;horario: 9:00 - 10:00
;docente: Dr. José Luis Medina Jiménez
;práctica: 05
;descripción: practicar el uso de paramtros por medio de una operacion aritmetica

MostrarMensaje MACRO texto                  ;define la macro y el parametro texto
    mov edx, OFFSET texto                   ;obtiene la direccion de memoria de cualquier string que le des por medio del parametro
    call WriteString
    call Crlf
ENDM
CalcularImporte MACRO precio, cantidad      ;define la macro y sus parametros precio y cantidad
    mov eax, precio                         ;guarda el valor de precio en eax
    imul eax, cantidad
ENDM
.data
    mensaje1 BYTE "Inicio del programa", 0
    mensaje2 BYTE "Fin del programa.", 0
    precio DWORD 50                         ;precio = 50
    cantidad DWORD 3
    importe DWORD ?                         ;importe = valor por definir
.code
main PROC
    MostrarMensaje mensaje1                 ;llama a la macro y le envia como parametro mensaje1
    CalcularImporte precio, cantidad
    mov importe, eax                        ;el resultado de la multiplicacion que se guardó en eax, se le da a importe
    call WriteInt
    call Crlf                               ;salto de linea
    MostrarMensaje mensaje2                 ;imprime el mensaje de fin al llamar a la msg2
    exit
main ENDP
END main
