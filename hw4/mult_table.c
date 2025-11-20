#include <stdio.h>

// 输出乘法表达式
void print_multiplication(int a, int b) {
    printf("%dx%d=%d  ", a, b, a * b);
}

// 输出数字
void print_number(int num) {
    if (num == 0) {
        putchar('0');
        return;
    }
    
    char buffer[10];
    int i = 0;
    
    while (num > 0) {
        buffer[i++] = (num % 10) + '0';
        num /= 10;
    }
    
    // 反向输出
    for (int j = i - 1; j >= 0; j--) {
        putchar(buffer[j]);
    }
}

int main() {
    printf("The 9x9 table:\n");
    
    // 外层循环：从9到1
    for (int i = 9; i >= 1; i--) {
        // 内层循环：从1到i
        for (int j = 1; j <= i; j++) {
            print_multiplication(i, j);
        }
        printf("\n");
    }
    
    return 0;
}