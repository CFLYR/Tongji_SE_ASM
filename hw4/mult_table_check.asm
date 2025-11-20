.MODEL SMALL
.STACK 100h

.DATA
; 九九乘法表数据（包含错误）
table DB 7,2,3,4,5,6,7,8,9      ; 第1行：1x1=1, 1x2=2, ... (错误：第一个7应为1)
     DB 2,4,7,8,10,12,14,16,18   ; 第2行：2x1=2, 2x3=7, ... (错误：2*3=6)
     DB 3,6,9,12,15,18,21,24,27   ; 第3行：3x1=3, 3x2=6, ... (正确)
     DB 4,8,12,16,7,24,28,32,36  ; 第4行：4x1=4, 4x2=8, ... (错误：4*5=20)
     DB 5,10,15,20,25,30,35,40,45 ; 第5行：5x1=5, 5x2=10, ... (正确)
     DB 6,12,18,24,30,7,42,48,54  ; 第6行：6x1=6, 6x2=12, ... (错误：6*6=36)
     DB 7,14,21,28,35,42,49,56,63 ; 第7行：7x1=7, 7x2=14, ... (正确)
     DB 8,16,24,32,40,48,56,7,72  ; 第8行：8x1=8, 8x2=16, ... (错误：8*8=64)
     DB 9,18,27,36,45,54,63,72,81  ; 第9行：9x1=9, 9x2=18, ... (正确)

error_msg DB ' error', 0dh, 0ah, '$'
correct_msg DB 'All correct!', 0dh, 0ah, '$'
header_msg DB 'x y', 0dh, 0ah, '$'
accomplish_msg DB 'accomplish!', 0dh, 0ah, '$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    ; 检查九九乘法表
    CALL check_multiplication_table
    
    ; 程序结束
    MOV AH, 4Ch
    INT 21h

MAIN ENDP

; 过程：检查九九乘法表
; 输入：无
; 输出：显示错误位置
; 使用寄存器：AX, BX, CX, DX, SI, DI
check_multiplication_table PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH SI
    PUSH DI
    
    ; 输出表头
    MOV AH, 09h
    LEA DX, header_msg
    INT 21h
    
    MOV CX, 9          ; 外层循环：行数（从9到1）
    MOV SI, 0          ; 行索引（0-8）
    
check_outer_loop:
    PUSH CX            ; 保存外层循环计数
    PUSH SI            ; 保存行索引
    
    MOV CX, 9          ; 内层循环：列数（从1到9）
    MOV DI, 0          ; 列索引（0-8）
    
check_inner_loop:
    PUSH CX            ; 保存内层循环计数
    PUSH SI            ; 保存行索引
    PUSH DI            ; 保存列索引
    
    ; 计算正确的值：value = (SI+1) * (DI+1)
    MOV AX, SI
    INC AX             ; AX = SI + 1 (被乘数)
    MOV BX, DI
    INC BX             ; BX = DI + 1 (乘数)
    MUL BX             ; AX = AX * BX (正确的乘积)
    
    ; 从数据段读取存储的值
    POP DI             ; 恢复列索引
    POP SI             ; 恢复行索引
    PUSH AX            ; 保存正确的值
    
    ; 计算table中的偏移地址：offset = SI * 9 + DI
    MOV AX, SI
    MOV BX, 9
    MUL BX             ; AX = SI * 9
    ADD AX, DI         ; AX = SI * 9 + DI
    MOV BX, AX         ; BX = 偏移地址
    
    ; 读取table中的值
    MOV AL, table[BX]  ; AL = table[SI][DI]
    MOV BL, AL         ; BL = 存储的值
    
    POP AX             ; AX = 正确的值
    
    ; 比较两个值
    CMP AL, BL         ; 比较正确值和存储值
    JE check_next      ; 如果相等，检查下一个
    
    ; 发现错误，显示错误信息
    CALL print_error   ; 显示错误位置
    
check_next:
    POP CX             ; 恢复内层循环计数
    INC DI             ; 列索引加1
    LOOP check_inner_loop
    
    POP SI             ; 恢复行索引
    POP CX             ; 恢复外层循环计数
    INC SI             ; 行索引加1
    LOOP check_outer_loop
    
    ; 输出完成信息
    MOV AH, 09h
    LEA DX, accomplish_msg
    INT 21h
    
    POP DI
    POP SI
    POP DX
    POP CX
    POP BX
    POP AX
    RET

check_multiplication_table ENDP

; 过程：显示错误信息
; 输入：SI=行索引(0-8), DI=列索引(0-8)
; 输出：显示"x y error"
print_error PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH SI
    PUSH DI
    
    ; 转换索引为实际的x,y值
    ; x = SI + 1, y = DI + 1
    MOV AX, SI
    INC AX             ; AX = x (被乘数)
    MOV BX, DI
    INC BX             ; BX = y (乘数)
    
    ; 显示x值
    CALL print_number_ax ; 显示AX中的数字
    
    ; 显示空格
    MOV DL, ' '
    MOV AH, 02h
    INT 21h
    
    ; 显示y值
    MOV AX, BX         ; AX = y
    CALL print_number_ax ; 显示AX中的数字
    
    ; 显示" error"
    MOV AH, 09h
    LEA DX, error_msg
    INT 21h
    
    POP DI
    POP SI
    POP DX
    POP CX
    POP BX
    POP AX
    RET

print_error ENDP

; 过程：显示AX中的数字（简化版）
; 输入：AX = 要显示的数字（1-81）
; 输出：显示数字
print_number_ax PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    
    ; 这里只处理1-9的简单情况
    CMP AX, 10
    JAE print_two_digits
    
    ; 显示个位数
    ADD AL, '0'
    MOV DL, AL
    MOV AH, 02h
    INT 21h
    JMP print_number_done
    
print_two_digits:
    ; 处理两位数（简化实现）
    MOV CX, 0
    MOV BX, 10
    
print_div_loop:
    XOR DX, DX
    DIV BX
    PUSH DX
    INC CX
    CMP AX, 0
    JNE print_div_loop
    
print_digit_loop:
    POP DX
    ADD DL, '0'
    MOV AH, 02h
    INT 21h
    LOOP print_digit_loop
    
print_number_done:
    POP DX
    POP CX
    POP BX
    POP AX
    RET

print_number_ax ENDP

END MAIN