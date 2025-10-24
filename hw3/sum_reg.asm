.MODEL SMALL
.STACK 100h

.DATA
; 数据段

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    XOR AX, AX        ; AX = 0
    XOR BX, BX        ; BX = i
    MOV CX, 100       ; CX = 100
    MOV BX, 1         ; i = 1

.loop:
    ADD AX, BX        ; AX += i
    INC BX            ; i++
    LOOP .loop        ; CX--，循环直到 CX==0 

    ; AX 现在包含和：5050 (fits在16位)
    ; 将 AX 的十进制形式输出到屏幕 — 我们把数转换为字符串
    PUSH AX
    CALL print_ax_decimal
    POP AX

    MOV AH, 4Ch
    INT 21h

MAIN ENDP

; ------- 输出 AX 的十进制 -------
; 期望 AX 非负且 <= 65535
print_ax_decimal PROC
    ; 使用栈保存寄存器
    PUSH BX
    PUSH CX
    PUSH DX

    MOV CX, 0      ; digit count
    MOV BX, 10
    MOV DX, 0

    CMP AX, 0
    JNE pad_loop
    ; 若 AX==0, 输出 '0'
    MOV DL, '0'
    MOV AH, 02h
    INT 21h
    JMP pad_done

pad_loop:
    ; 除法，AX 
    XOR DX, DX
    DIV BX         ; AX / 10 
    PUSH DX        ; 保存余数
    INC CX
    CMP AX, 0
    JNE pad_loop

    ; 现在弹出余数并输出
print_digits:
    POP DX
    ADD DL, '0'
    MOV AH, 02h
    INT 21h
    LOOP print_digits

pad_done:
    ; 恢复寄存器
    POP DX
    POP CX
    POP BX
    RET

print_ax_decimal ENDP

END MAIN
