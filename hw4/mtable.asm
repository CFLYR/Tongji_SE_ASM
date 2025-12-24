.MODEL SMALL
.STACK 100h

.DATA
    header DB 'The 9x9 table:', 0dh, 0ah, '$'
    space DB '  ', '$'
    newline DB 0dh, 0ah, '$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    ; 输出标题
    MOV AH, 09h
    LEA DX, header
    INT 21h
    
    ; 外层循环：从9到1
    MOV CX, 9
    MOV BX, 9
    
outer_loop:
    PUSH CX        ; 保存外层循环计数
    PUSH BX        ; 保存当前行数
    
    ; 内层循环：从1到当前行数
    MOV CX, BX
    MOV SI, 1
    
inner_loop:
    PUSH CX        ; 保存内层循环计数
    PUSH BX        ; 保存被乘数
    PUSH SI        ; 保存乘数
    
    ; 计算乘法并输出
    CALL print_multiplication
    
    POP SI         ; 恢复寄存器
    POP BX
    POP CX
    
    INC SI
    LOOP inner_loop
    
    ; 输出换行
    MOV AH, 09h
    LEA DX, newline
    INT 21h
    
    POP BX         ; 恢复外层寄存器
    POP CX
    DEC BX
    LOOP outer_loop
    
    ; 程序结束
    MOV AH, 4Ch
    INT 21h

MAIN ENDP

; 过程：输出一个乘法表达式 (如 "9x1=9")
; 输入参数：BX = 被乘数, SI = 乘数
; 影响寄存器：AX, DX
print_multiplication PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    
    ; 输出被乘数
    MOV AX, BX
    CALL print_number
    
    ; 输出 'x'
    MOV DL, 'x'
    MOV AH, 02h
    INT 21h
    
    ; 输出乘数
    MOV AX, SI
    CALL print_number
    
    ; 输出 '='
    MOV DL, '='
    MOV AH, 02h
    INT 21h
    
    ; 输出乘积
    MOV AX, BX
    MUL SI        ; AX = BX * SI
    CALL print_number
    
    ; 输出空格
    MOV AH, 09h
    LEA DX, space
    INT 21h
    
    POP DX
    POP CX
    POP BX
    POP AX
    RET

print_multiplication ENDP

; 过程：输出一个数字（1-81）
; 输入参数：AX = 要输出的数字
; 影响寄存器：AX, BX, CX, DX
print_number PROC
    PUSH BX
    PUSH CX
    PUSH DX
    
    CMP AX, 0
    JNE print_num_start
    MOV DL, '0'
    MOV AH, 02h
    INT 21h
    JMP print_num_done

print_num_start:
    MOV CX, 0      ; 计数器清零
    MOV BX, 10     ; 除数

convert_loop:
    XOR DX, DX     ; 清零DX
    DIV BX         ; AX / 10，余数在DX
    PUSH DX        ; 保存余数（数字的低位）
    INC CX         ; 计数器加1
    CMP AX, 0
    JNE convert_loop

print_digits:
    POP DX         ; 取出数字
    ADD DL, '0'    ; 转换为ASCII
    MOV AH, 02h
    INT 21h
    LOOP print_digits

print_num_done:
    POP DX
    POP CX
    POP BX
    RET

print_number ENDP

END MAIN