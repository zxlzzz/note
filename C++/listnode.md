struct ListNode {
    int val;            // 存储数据（可以是任意类型）
    ListNode *next;     // 指向下一个节点的指针
    
    // 构造函数列表
    ListNode() : val(0), next(nullptr)// 默认构造
    ListNode(int x) : val(x), next(nullptr)// 带值构造
    ListNode(int x, ListNode *next) : val(x), next(next)// 带值和下一个节点构造
};

指针pointer
->运算符
    ptr->name; 和(*ptr).name;效果一样，解指针然后获取指向的对象