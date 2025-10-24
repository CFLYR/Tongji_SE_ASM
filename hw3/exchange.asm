.MODEL SMALL
.STACK 100h

.DATA
    prompt DB 'Please input a Hex number : $'
    result_msg DB 'The Dec number : $'
    buffer DB 5          ; 缓冲区：长度+实际+字符+CR
           DB 0
           DB 5 DUP(0)
    newline DB 0Dh, 0Ah, '$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; 输出提示
    MOV AH, 09h
    LEA DX, prompt
    INT 21h

    ; 读取输入
    MOV AH, 0Ah
    LEA DX, buffer
    INT 21h

    ; 输入后换行
    MOV AH, 09h
    LEA DX, newline
    INT 21h

    ; 解析输入的hex字符串
    LEA SI, buffer + 2  ; 指向输入字符串
    MOV CX, 0           ; 结果
    MOV BX, 0           ; 字符计数

parse_loop:
    MOV AL, [SI]
    CMP AL, 0Dh         ; 回车结束
    JE parse_done
    ; 转换为数字
    CMP AL, '0'
    JB invalid
    CMP AL, '9'
    JBE digit
    CMP AL, 'A'
    JB invalid
    CMP AL, 'F'
    JBE upper
    CMP AL, 'a'
    JB invalid
    CMP AL, 'f'
    JBE lower
    JMP invalid

digit:
    SUB AL, '0'
    JMP add_digit

upper:
    SUB AL, 'A' - 10
    JMP add_digit

lower:
    SUB AL, 'a' - 10
    JMP add_digit

add_digit:
    ; CX = CX * 16 + AL
    MOV DX, CX          ; 保存CX
    MOV CX, 0           ; 临时
    MOV BL, 16
multiply:
    ADD CX, DX
    DEC BL
    JNZ multiply
    MOV AH, 0           ; 清除AH
    ADD CX, AX          ; AX = AL (0-15)
    INC SI
    JMP parse_loop

parse_done:
    ; 输出结果消息
    MOV AH, 09h
    LEA DX, result_msg
    INT 21h

    ; 输出CX的十进制
    CALL print_dec

    ; 换行
    MOV AH, 09h
    LEA DX, newline
    INT 21h

    JMP end_program

invalid:
    ; 简单处理无效输入，输出0或错误，但这里跳过
    MOV CX, 0
    JMP parse_done

end_program:
    MOV AH, 4Ch
    INT 21h

MAIN ENDP

; 打印CX的十进制
print_dec PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX

    MOV AX, CX          ; AX = 数字
    MOV CX, 0           ; 计数
    MOV BX, 10

    CMP AX, 0
    JNE div_loop
    MOV DL, '0'
    MOV AH, 02h
    INT 21h
    JMP done_print

div_loop:
    MOV DX, 0
    DIV BX              ; AX / 10, AX=商, DX=余
    PUSH DX             ; 保存余数
    INC CX
    CMP AX, 0
    JNE div_loop

print_loop:
    POP DX
    ADD DL, '0'
    MOV AH, 02h
    INT 21h
    LOOP print_loop

done_print:
    POP DX
    POP CX
    POP BX
    POP AX
    RET

print_dec ENDP

END MAIN
