变量的属性
    数据类型 int等
    存储类型 static
    名字
    值
    地址 用&获取
    作用域
    链接性
    常量性 const constexpr
        可变性 mutable
    对齐方式

存储类型，决定了变量的生命周期和作用域
auto 作用域：局部
    生命周期：代码块开始而创建，结束而销毁
    auto int x=10
register 建议编译器将变量存储在CPU寄存器（而非内存）以加快访问，不能取地址，无内存地址
    register int counter=0
static 局部static和全局static
    整个期间存在
    当后续被调用语句时，如果该变量已被声明就不会执行语句
    static int count=0；
extern 表明一个变量在所有文件中定义，全局共享
    int globalval=42
    extern globalval //其他文件中通过这个语句获取上一个文件的globalval


typedef 对类型的别名
    typedef double volume area

enum 枚举
    enum e{win,lose,tie};
    enum class或enum struct(没有区别)
        enum class Color { Red, Green, Blue };  // enum class
        Color c = Color::Red;  // 必须加作用域  // 可以同时定义 Color::Red 和 TrafficLight::Red
        int n = static_cast<int>(c);  // 必须显式转换
        if (c == Color::Red)         // 类型安全比较
    enum {red,bule} //匿名枚举

struct和class
    基本完全一样，struct默认public，class默认private


对数组排序 std::sort(arr, arr + n)

前置++返回对象的引用（或值）
int a=0;
int b=++a &c=++a
后置++返回对象的值
int b=a++
重载运算符 重载的是后置++
    point operator++(const point& other)
    point operator++(int)
    point& operator++(const point& other)
    point& operator++()

int 为正时可以转化为unsigned int（值不变），负值会倒数