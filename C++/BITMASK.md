位掩码
int FLAG_A = 1 << 0; // 0001 左移0位
mask |= FLAG_A; //mask∪flag_a ||为或
mask &=~FLAG_A; //mask∩falg_a &&为与 优先级高
mask ^=flag_a; //按位异或
int a=~b  //按位取反
int a=b&c //按位与
int a=v|c //按位或
左移<< 右移>>
if (mask & FLAG_A) {
    // 第1位是否为1
    cout << "FLAG_A is active";
}


int正负号转换（第一位0表示正，1表示负）
00000001转化为负为11111110，然后加最后一位的1，事实上是11111111（由于00000000表示0，而11111111不用于表示0，正数比负数多一个）
负数11111111转化为正数也一样，每一位取反然后最后一位+1

float正负号转化直接在符号位取反即可


类型转换
隐式转换，低转高
显式转换
    int a = (int)3.14;
    static_cast常规的静态类型转换，基本类型转换，兼容指针类型转换；
    int转char return static_cast<char> last-first


    dynamic_cast运行时类型安全检查的转换
        基类指针转为派生类指针，需要检查是否真的匹配
    const_cast去掉或添加const / volatile
        const int a = 10;
        int* p = const_cast<int*>(&a);
    reinterpret_cast极限暴力位级别转换

特殊转换
    class MyClass {
    public:
        MyClass(int x) {}  // 构造函数触发类型转换
        operator int() { return 42; } // 转换函数
    };

    MyClass obj = 5;  // int → MyClass
    int value = obj;
    将myclass转换为int
指针和引用类型转换

内置函数
        __builtin_popcountll
int pop_a=__builtin_popcount(a) //返回二进制下a中1的个数


#include <bit>
    bit_width((unsigned) n) //返回其二进制下的位数（不包括之前的0）