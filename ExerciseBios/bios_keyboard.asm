.MODEL SMALL
.STACK 100h

.DATA
    prompt      DB 'Press any key to display (Press SHIFT to exit):', 0dh, 0ah, '$'
    exit_msg    DB 0dh, 0ah, 'SHIFT key pressed. Program terminated.', 0dh, 0ah, '$'
    newline     DB 0dh, 0ah, '$'
    space       DB ' ', '$'

.CODE
MAIN PROC
    ; 初始化数据段
    MOV AX, @DATA
    MOV DS, AX
    
    ; 显示提示信息
    MOV AH, 09h
    LEA DX, prompt
    INT 21h
    
main_loop:
    ; 检查SHIFT键状态（轮询）
    MOV AH, 02h         ; BIOS功能号02h：获取键盘状态
    INT 16h             ; BIOS键盘中断，返回：AL=键盘状态字节
    TEST AL, 03h        ; 测试第0位和第1位（右SHIFT和左SHIFT）
    JNZ shift_pressed   ; 如果SHIFT被按下，退出
    
    ; 检查是否有键等待（不阻塞）
    MOV AH, 01h         ; BIOS功能号01h：检查键盘缓冲区
    INT 16h             ; 如果ZF=1，表示无键；否则有键
    JZ main_loop        ; 如果无键，继续循环
    
    ; 有键，读取并显示
    MOV AH, 00h         ; 读取键（此时缓冲区有键，不会阻塞）
    INT 16h             ; 返回AH=扫描码，AL=ASCII码
    
    ; 显示字符（如果AL不为0）
    CMP AL, 0           ; 检查是否有ASCII码
    JE main_loop        ; 如果无ASCII（例如特殊键），跳过显示，继续循环
    
    MOV AH, 0Eh         ; BIOS功能号0Eh：在光标位置显示字符
    MOV BH, 00h         ; 显示页号
    MOV BL, 07h         ; 字符属性（白色）
    INT 10h             ; BIOS显示中断
    
    ; 显示空格分隔
    MOV AH, 09h
    LEA DX, space
    INT 21h
    
    JMP main_loop       ; 继续循环
    
shift_pressed:
    ; 显示退出消息
    MOV AH, 09h
    LEA DX, exit_msg
    INT 21h
    
    ; 程序正常退出
    MOV AH, 4Ch
    INT 21h

MAIN ENDP

END MAIN