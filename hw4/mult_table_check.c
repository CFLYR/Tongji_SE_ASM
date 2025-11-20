#include <stdio.h>
#include <stdlib.h>

// 九九乘法表数据（包含错误）
unsigned char table[9][9] = {
    {7,2,3,4,5,6,7,8,9},      // 第1行：1x1=1, 1x2=2, ... (错误：1*1=1)
    {2,4,6,7,10,12,14,16,18},   // 第2行：2x1=2, 2x2=4, ... (错误：2*4=8)
    {3,6,9,12,15,18,21,24,27},   // 第3行：3x1=3, 3x2=6, ... (正确)
    {4,8,12,16,20,7,28,32,36},  // 第4行：4x1=4, 4x2=8, ... (错误：4*6=24)
    {5,10,15,20,25,30,35,40,45}, // 第5行：5x1=5, 5x2=10, ... (正确)
    {6,12,18,24,30,7,42,48,54},  // 第6行：6x1=6, 6x2=12, ... (错误：6*6=36)
    {7,14,21,28,35,42,49,56,63}, // 第7行：7x1=7, 7x2=14, ... (正确)
    {8,16,24,32,40,48,56,7,72},  // 第8行：8x1=8, 8x2=16, ... (错误：8*8=64)
    {9,18,27,36,45,54,63,72,81}  // 第9行：9x1=9, 9x2=18, ... (正确)
};

// 输出错误信息
void print_error(int x, int y) {
    printf("%d %d error\n", x, y);
}

// 显示数字
void print_number(int num) {
    printf("%d", num);
}

// 检查九九乘法表
void check_multiplication_table() {
    int error_count = 0;
    
    // 外层循环：行数（从9到1）
    for (int row = 0; row < 9; row++) {
        // 内层循环：列数（从1到9）
        for (int col = 0; col < 9; col++) {
            // 计算正确的值：value = (row+1) * (col+1)
            int x = row + 1;        // 被乘数
            int y = col + 1;        // 乘数
            int correct_value = x * y;
            
            // 从table中读取存储的值
            int stored_value = table[row][col];
            
            // 比较两个值
            if (correct_value != stored_value) {
                // 发现错误，显示错误信息
                print_error(x, y);
                error_count++;
            }
        }
    }
    
    if (error_count == 0) {
        printf("All correct!\n");
    } else {
        printf("Total errors found: %d\n", error_count);
    }
}

// 显示完整的乘法表（用于调试）
void display_table() {
    printf("Stored multiplication table:\n");
    for (int row = 0; row < 9; row++) {
        for (int col = 0; col < 9; col++) {
            printf("%3d ", table[row][col]);
        }
        printf("\n");
    }
    printf("\n");
}

// 显示正确的乘法表（用于对比）
void display_correct_table() {
    printf("Correct multiplication table:\n");
    for (int row = 0; row < 9; row++) {
        for (int col = 0; col < 9; col++) {
            int x = row + 1;
            int y = col + 1;
            printf("%3d ", x * y);
        }
        printf("\n");
    }
    printf("\n");
}

int main() {
    printf("Multiplication Table Error Checker\n");
    printf("==================================\n\n");
    
    // 显示存储的表
    display_table();
    
    // 显示正确的表（用于对比）
    display_correct_table();
    
    // 检查并显示错误
    printf("Checking for errors...\n");
    check_multiplication_table();
    
    return 0;
}

// 全局变量版本（用于对比局部变量的区别）
unsigned char global_table[9][9] = {
    {7,2,3,4,5,6,7,8,9},      // 第1行：1x1=1, 1x2=2, ... (错误：第一个7应为1)
    {2,4,6,8,10,12,14,16,18},   // 第2行：2x1=2, 2x2=4, ... (正确)
    {3,6,9,12,15,18,21,24,27},   // 第3行：3x1=3, 3x2=6, ... (正确)
    {4,8,12,16,20,24,28,32,36},  // 第4行：4x1=4, 4x2=8, ... (正确)
    {5,10,15,20,25,30,35,40,45}, // 第5行：5x1=5, 5x2=10, ... (正确)
    {6,12,18,24,30,36,42,48,54},  // 第6行：6x1=6, 6x2=12, ... (正确)
    {7,14,21,28,35,42,49,56,63}, // 第7行：7x1=7, 7x2=14, ... (正确)
    {8,16,24,32,40,48,56,64,72},  // 第8行：8x1=8, 8x2=16, ... (正确)
    {9,18,27,36,45,54,63,72,81}  // 第9行：9x1=9, 9x2=18, ... (正确)
};

// 局部变量版本（在函数内部定义）
void check_with_local_table() {
    // 局部变量定义在栈上
    unsigned char local_table[9][9] = {
        {7,2,3,4,5,6,7,8,9},      // 第1行：1x1=1, 1x2=2, ... (错误：第一个7应为1)
        {2,4,6,8,10,12,14,16,18},   // 第2行：2x1=2, 2x2=4, ... (正确)
        {3,6,9,12,15,18,21,24,27},   // 第3行：3x1=3, 3x2=6, ... (正确)
        {4,8,12,16,20,24,28,32,36},  // 第4行：4x1=4, 4x2=8, ... (正确)
        {5,10,15,20,25,30,35,40,45}, // 第5行：5x1=5, 5x2=10, ... (正确)
        {6,12,18,24,30,36,42,48,54},  // 第6行：6x1=6, 6x2=12, ... (正确)
        {7,14,21,28,35,42,49,56,63}, // 第7行：7x1=7, 7x2=14, ... (正确)
        {8,16,24,32,40,48,56,64,72},  // 第8行：8x1=8, 8x2=16, ... (正确)
        {9,18,27,36,45,54,63,72,81}  // 第9行：9x1=9, 9x2=18, ... (正确)
    };
    
    printf("Checking local table...\n");
    // 同样的检查逻辑...
}