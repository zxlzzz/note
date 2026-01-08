const
void print()const{ //这个函数不会修改任何类的任何成员变量

}

const int getSize(){ //返回常量

}

void print(const int *ptr){  //这个指针不会被修改

}

constexpr 编译时就是常量
const 编译时可能不是常量，运行时一定是


范围for循环
    



类的方法
    构造方法vehicle
    默认构造vehicle()=default;  默认构造，=default可不写
    初始值列表vehicle(int Speed,float Weight):Speed(Speed),Weight(Weight){}
    拷贝构造vehicle(const vehicle&)
        如果只有基本类型，可以不写方法体（浅拷贝），有指针或其他类需要手动拷贝
    析构~vehicle(){}
继承
    class student:public people{} 只能使用public和protected中的东西，构造student时如果需要people的成员变量需要调用people的构造方法
    
