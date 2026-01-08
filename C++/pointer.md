基础概念
    32位指针占4字节，64位占8字节
    int *p=&s直接指向int &取地址
    *p=20通过指针修改
    int *p1
    int *p2=p1 p1是指针是不用取地址
    指针不能直接由数值赋值

    指针中的0为空指针

    int *p = &arr[0]
    int *p = arr两者一样，从第一个元素开始
    p+1 -1向后向前但不能直接p=0修改位置

    指针之间相减得到距离（相差元素数），不能之间相加
    int *end = arr + 5;,int *start = arr;
    end-start=5

    指针指向数组
        int c[]={1, 3, 5};
        int *k=c+1;
        此时k指向3（第二个元素
        如果指针p指向数组可以直接用p[2]获取第三个元素

        指针指向二维数组时，只会指向每个一维数组的第一个元素
        pt[k] + 1  指向下一个元素
        pt + 1     指向下一个一维数组
        *(pt[k] + 1) 访问下一个元素
        指针数组
            int *p_array[5]; 包含5个int*指针的数组
            int (*arr)[5]; 一个指向一个int[5]数组的指针


            类似二维数组的用法
            int row1[] = {1, 2, 3};
            int row2[] = {4, 5, 6};
            int row3[] = {7, 8, 9};

            int *matrix[] = {row1, row2, row3};

            cout << matrix[1][2];

            const char *colors[] = {"Red", "Green", "Blue", "Yellow"};
            for(int i = 0; i < 4; i++) {
                cout << colors[i] << endl;
            }在这里，const用于包含变量不被修改，然后red green都被认为是字符串而不是字符，即char类型数组，当cout输出字符串时，会一直输出直到碰到\0，故会输出完整的red，green
            char *colors[] = {"Red", "Green", "Blue", "Yellow"};  // 现代编译器会报错！

    指针之间比大小比较指向元素位置的大小

    指向运算符->
    指针p->等效于(*p).

迭代器

    ->用于访问指针对象的成员(类似.)


引用和指针
    int x=10
    int& ref=x（引用）
    int* ptr=&x（指针）
    引用必须声明时初始化，不能为null，不能改变对象，只是别名
    const int& ref=x
    指针可以不初始化，可以改变，是某种对象

    有方法f(int *a)，后调用方法f(&b)，可以改变b的值（间接修改变量的方法）
    但通过这种方法（一次指针）依旧不能修改指针（指向b的事实）
    f(int **a)，后调用方法f(&p)，可以修改指针和p指向int的值

    函数之中传递指针，值，引用
    值：vector 不修改原变量
    指针：vector* 解引用后可修改
    引用：vector& 可直接修改

    int& r=*p //r是p指向元素的引用

指针的指针
    int** val=&(node->val)
    当node更新时
    node=node->next
    *val=&node->val
    使用时 **val

数组的退化
    通常情况下，声明数组后，在运行时，数组会退化为指向第一个元素的指针（其他数据依次排列），在形参为数组的方法中，也可传入指针
    int a[5]，可以用*(a+1)获取第二个元素
    指针退化后为常量，不能直接修改

顶层const 指针(对象)本身是常量
int *const p1=&i;
const int ci=42;

底层const 指针所指的对象是常量
const int *p2=&ci;

const int* const pi=&i;

const int&可以指定const或非const，不能修改值
int&只能指定非const，可以修改值
int p=0
int& s=p
s=10


浅拷贝和深拷贝
Listnode res=head是浅拷贝，只复制地址，当head修改时会修改res

函数指针
    int func(int,double);
    int (*func_ptr)(int,double);这里func_ptr是指针的名字，括号不可以省略（int *func_ptr(int,double)会被认为是返回int*的函数），指向这个函数，int是函数返回的类型
    func_ptr=&func; 写不写&都可以
    int result=func_ptr(1,1.1);