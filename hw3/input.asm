.MODEL SMALL
.STACK 100h

.DATA
buffer DB 4      ; 缓冲区长度（含回车），最多3位数字+CR
       DB 0      ; 实际读入字符数
       DB 3 DUP(0)
prompt DB 'Enter n (1-100): $'
badmsg DB 'Bad input$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; 提示
    MOV DX, OFFSET prompt
    MOV AH, 09h
    INT 21h

    ; 读取一行（最多3字符）
    LEA DX, buffer
    MOV AH, 0Ah
    INT 21h

    ; 输出换行
    MOV DL, 0Dh
    MOV AH, 02h
    INT 21h
    MOV DL, 0Ah
    INT 21h

    ; 将 ASCII 转为整数
    MOV AL, buffer+1  ; 实际输入长度
    MOV CL, AL
    MOV CH, 0
    MOV SI, OFFSET buffer+2
    CMP CX, 0
    JE bad_input

    MOV DI, 0
conv_loop:
    MOV AL, [SI]
    CMP AL, 0Dh
    JE conv_done
    ; 检查是否数字
    CMP AL, '0'
    JB bad_input
    CMP AL, '9'
    JA bad_input
    SUB AL, '0'
    MOV AH, 0  ; 清除AH，确保AX=数字
    ; DI = DI * 10 + AX
    MOV BX, DI
    ADD BX, BX  ; *2
    MOV DX, DI
    ADD DX, DX
    ADD DX, DX
    ADD DX, DX  ; *8
    ADD BX, DX  ; *10
    MOV DI, BX
    ADD DI, AX
    INC SI
    LOOP conv_loop

conv_done:
    ; DI 保存输入的整数
    MOV AX, 0
    MOV CX, DI
    CMP CX, 0
    JE bad_input
    CMP CX, 100
    JA bad_input

    ; 计算 1+...+n
    MOV BX, 1
    XOR AX, AX
sum_loop2:
    ADD AX, BX
    INC BX
    CMP BX, CX
    JBE sum_loop2

    ; 输出 AX
    CALL print_ax_decimal
    JMP done

bad_input:
    MOV DX, OFFSET badmsg
    MOV AH, 09h
    INT 21h

done:
    MOV AH, 4Ch
    INT 21h

MAIN ENDP

; 十进制打印例程
print_ax_decimal PROC
    PUSH BX
    PUSH CX
    PUSH DX

    MOV CX, 0
    MOV BX, 10
    CMP AX, 0
    JNE ploop4
    MOV DL, '0'
    MOV AH, 02h
    INT 21h
    JMP pdone4

ploop4:
    XOR DX, DX
    DIV BX
    PUSH DX
    INC CX
    CMP AX, 0
    JNE ploop4

pout4:
    POP DX
    ADD DL, '0'
    MOV AH, 02h
    INT 21h
    LOOP pout4

pdone4:
    POP DX
    POP CX
    POP BX
    RET

print_ax_decimal ENDP

END MAIN
