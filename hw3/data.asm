.MODEL SMALL
.STACK 100h

.DATA
result DW 0

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    XOR AX, AX
    MOV CX, 100
    MOV DI, 1      ; DI 做循环计数 i
    MOV WORD PTR result, 0

.sumloop:
    ; result += di
    MOV AX, result
    ADD AX, DI
    MOV result, AX

    INC DI
    LOOP .sumloop

    ; 读 result 并打印
    MOV AX, result
    CALL print_ax_decimal

    MOV AH, 4Ch
    INT 21h

MAIN ENDP

; 复用之前的十进制打印例程
print_ax_decimal PROC
    PUSH BX
    PUSH CX
    PUSH DX

    MOV CX, 0
    MOV BX, 10
    CMP AX, 0
    JNE ploop2
    MOV DL, '0'
    MOV AH, 02h
    INT 21h
    JMP pdone2

ploop2:
    XOR DX, DX
    DIV BX
    PUSH DX
    INC CX
    CMP AX, 0
    JNE ploop2

pout2:
    POP DX
    ADD DL, '0'
    MOV AH, 02h
    INT 21h
    LOOP pout2

pdone2:
    POP DX
    POP CX
    POP BX
    RET

print_ax_decimal ENDP

END MAIN
