#include<stdio.h>

    printf()
        %d 整数 printf("%d",123)->123
        %f 浮点数 printf("%f",3.14)->3.140000
        %c 字符char printf("%c",'A')->A
        %s 字符串 printf("%s","Hello")->Hello
        %p 指针地址 printf("%p",ptr)
        %x 16进制 printf("%x",255)->ff
        %o 8进制 printf("%o",8)->10  
        %2d 不够两位补空格(右侧)
        %2s 不够两位补空格
        %-2d 不够两位补空格(左侧)
        %02d 不够两位补0(左侧)
        %.2f 保留2位小数
        %7.2f 总宽度7，保留2位小数
    
    scanf() //不读空格
        int age
        scanf("%d", &age);
        // 输入字符
        printf("输入等级: ");
        scanf(" %c", &grade);  // 注意%c前的空格，用于跳过前面的换行符

    fgets(s, 100, stdin) // 读取一行/99个/到头  的char
    会保留\n换行符，需要检查并删除
        int len = strlen(s);
        if (len > 0 && s[len-1] == '\n') {
            s[len-1] = '\0';
        }

    getchar(),
    输入\d或类似字符时，会跳过换行符和空格，不需要getchar，但输入\c时需要getchar跳过空格或换行符

#include<stdbool.h>

#include<stdlib.h>
    malloc()返回指针
        什么时候需要用malloc()
1.  大小在运行时确定 int *arr = malloc(n * sizeof(int));
2.  int* createArray() {
        int *arr = malloc(10 * sizeof(int));  // 需要malloc
        return arr;  // 函数返回后仍然有效
    }
3.  需要很大内存 int *huge = malloc(10000000 * sizeof(int));
4.  手动控制删除
   
    free()

    srand(unsigned int seed)
    int ran = rand();



#include<string.h>
    strlen(s)       //得到s的长度不包含\0
    strcmp(s1,s2)   //s1大返回正数（1），s2大返回负数，相等返回0
    memcpy(void *dest, const void *src, size_t n);
#include<math.h>



    switch(month) {
        case 1: case 3: case 5: case 7: case 8: case 10: case 12:
            printf("这个月有31天\n");
            break;
        case 4: case 6: case 9: case 11:
            printf("这个月有30天\n");
            break;
        case 2:
            printf("请输入年份: ");
            scanf("%d", &year);
            if((year % 4 == 0 && year % 100 != 0) || (year % 400 == 0)) {
                printf("这个月有29天（闰年）\n");
            } else {
                printf("这个月有28天（平年）\n");
            }
            break;
        default:
            printf("无效的月份！\n");
    }



struct Node{
    struct Node *next //指针可以 需要struct
    struct Node obj //直接用类不行
}Node;


转义字符
 \n 换行
 \t tab
 \\ \
 \` '
 \" "
 \0 字符串结束
 \r 回到行首
 \b 后退一格
 \
 
 ASCLL码
 '0'--48
 'A'--65
 'a'--97=65+32