.MODEL SMALL
.STACK 100h

.DATA
; 数据段

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; 使用 BX 保存当前 i，AX 保存和
    XOR AX, AX
    MOV CX, 100
    MOV BX, 1

.loop_stack:
    ADD AX, BX     ; 累加和
    PUSH AX        ; 将当前和压栈
    INC BX
    LOOP .loop_stack

    ; 循环结束，栈顶是最终和
    POP AX         ; 把结果弹到 AX

    CALL print_ax_decimal

    MOV AH, 4Ch
    INT 21h

MAIN ENDP

; 十进制打印例程（同上）
print_ax_decimal PROC
    PUSH BX
    PUSH CX
    PUSH DX

    MOV CX, 0
    MOV BX, 10
    CMP AX, 0
    JNE ploop3
    MOV DL, '0'
    MOV AH, 02h
    INT 21h
    JMP pdone3

ploop3:
    XOR DX, DX
    DIV BX
    PUSH DX
    INC CX
    CMP AX, 0
    JNE ploop3

pout3:
    POP DX
    ADD DL, '0'
    MOV AH, 02h
    INT 21h
    LOOP pout3

pdone3:
    POP DX
    POP CX
    POP BX
    RET

print_ax_decimal ENDP

END MAIN
