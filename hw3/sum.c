/* sum.c - 求和示例，计算 1..n 的和，默认 n=100
   并打印十进制结果 */
#include <stdio.h>
#include <stdlib.h>

int main(int argc, char **argv) {
    int n = 100;
    if (argc > 1) n = atoi(argv[1]);
    if (n < 0) return 1;
    int sum = 0;
    for (int i = 1; i <= n; ++i) sum += i;
    printf("%d\n", sum);
    return 0;
}
