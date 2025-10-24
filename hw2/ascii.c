/* ascii.c - 用 C 语言打印 ASCII 小写字母，每行13个字符 */
#include <stdio.h>

int main(void) {
    int c;
    int count = 0;
    for (c = 'a'; c <= 'z'; ++c) {
        putchar(c);
        count++;
        if (count == 13) {
            putchar('\n');
            count = 0;
        }
    }
    if (count != 0) putchar('\n');
    return 0;
}
