需要引入
#include <vector>

声明方式
    C c; 默认构造，如果是array会默认赋值，其他的不会

    C c1(c2) 拷贝构造
    C c1=c2
    
    C c{a,b,c...} 初始化列表
    C c={a,b,c...}

    C c(b,e) 其中be是迭代器，可以是其他容器的某些元素，反向拷贝，字符串拷贝 //只能构造，不能赋值，赋值用assign()

    顺序容器（vector等）
    C seq(n) 含n个元素且默认初始化
    C seq(n,t) 含n个t

1. 顺序容器（线性排列）
vector：动态数组，尾部插入快，支持随机访问。

    vector<vector<int>> vec(3)  只声明行数，有几个vector
    vector<vector<int>> vec(3,vector<int>(2));  声明行数和每行默认几列

    push_back(n)
    emplace_back(n)   //也是插入到最后，但插入自定义类型时更高效std::vector<Person>                 people;std::vector<Person> people;
                                                            people.emplace_back("Bob", 30);     people.push_back(Person("Bob", 30));

    pop_back()      返回最后一位元素
    size()
    at(n)检查越界和operator[]不检查
    insert(pos,val) pos是迭代器，类似(v.begin(),val)
    resize(val)     如果resize大于当前大小，会默认增加元素，小于会删除最后的元素
    reserve(val)    相比resize，reserve不会增加元素，只是预留位置，防止频繁更改

deque：双端队列，头尾插入删除都快，支持随机访问。
    push_front(n) push_back(n)
    pop_front() pop_back
    front back 访问头尾元素
    deque[0]和at(n)
    构造时可以(10,0)直接赋10个值

list：双向链表，任意位置插入删除快，不支持随机访问。
    push_front(n) push_back
    insert(pos,val)
    remove(n)删除所有等于n的元素
    sort()排序 从小到达，按字典顺序
    不能直接使用list[0]的方法获取元素

forward_list：单向链表，更省内存，只能单向遍历。
array

2. 关联容器（自动排序，查找快）
set：有序集合，元素唯一，按值排序。
    insert(n)
    erase(n)
    find(n)
    count()是否含有

multiset：允许重复元素的set。
    insert(n)
    erase(n)
    find(n)
    count()出现次数

map：键值对集合，按键排序，键唯一。
    insert({key,value})
    emplace(key,val)插入键值对
    insert_or_assign(key,value)

    map[key]直接访问或创建
    map.at(key) 访问元素，不存在则抛出异常

    find(key)查找
    count(key)返回01

    erase(key)

    迭代器
    erase(it)   按迭代器删除
    erase(it1,it2)范围删除
    it->first  键
    it->second  值
    for(auto& [key, value] : m) {
        // 直接使用key和value
    }

    clear()

multimap：允许重复键的map。
    emplace(key,val)插入键值对
    map[key]直接访问或创建
    find(key)查找
    erase(key)
    


3. 无序关联容器（哈希实现，查找最快）
unordered_set：哈希集合，元素唯一，无序。
unordered_multiset：允许重复的unordered_set。
unordered_map：哈希键值对，键唯一，无序。
unordered_multimap：允许重复键的unordered_map。


4. 容器适配器（基于其他容器封装） 无迭代器
stack：后进先出（LIFO），默认基于deque。
    定义 std::stack<chat> t
    t.push(val)
    t.pop()
    t.top()访问栈顶

queue：先进先出（FIFO），默认基于deque。
    push(val)
    pop()
    front() back()访问队首队尾

priority_queue：优先级队列，默认基于vector，按优先级排序。
    push(val)在push元素之后会调整顺序，保证top是优先级最高的元素
    pop()
    top()


priority_queue<int> pq;普通的优先队列从大到小


lambda比较器，通过decltype获取类型
    auto cmp = [](ListNode* a, ListNode* b) {
        return a->val > b->val; // 注意是>，表示小顶堆
    };
    priority_queue<ListNode*, vector<ListNode*>, decltype(cmp)> pq(cmp);
    其中 int是数据类型，vector<int>是底层容器（可用queue），decltype(cmp) 是cmp的类型，cmp是比较函数，pq 

    struct ListNodeGreater {
        bool operator()(ListNode* a, ListNode* b) const {
            return a->val > b->val;
        }
    };

    // 使用比较器类型
    priority_queue<ListNode*, vector<ListNode*>, ListNodeGreater> pq;


迭代器 iterator
    auto b=v.begin(),e=v.end();be类型相同，b是第一个元素，e是尾元素的下一个元素（尾后）
    使用迭代器获取元素，直接*b即可（类似指针）
    while(b!=e){类似这种迭代方式
        b++
    }
    使用迭代器的循环体不能增加或删除元素
    反向迭代 b=v.rbegin(),e=v.rend()此时，b++为指向头部的方向（看作是--）,next指的是前一个元素
    常量迭代器 b=v.cbegin(),e=v.cend() constiterator

    auto val=*v.begin(),auto val=v.front();
    auto val=*v.end(),auto val=v.back();

遍历常量容器
    const auto& 只读引用，无拷贝 范围遍历map时 for(const auto&[c,i]:map)使用，可以不用克隆，提高性能
    auto& 无拷贝，可修改
    auto 拷贝
    const std::vector<std::pair<std::string,int>>={{},{},{}}
    for(const auto&[str,num]:match){}

    std::pair 轻量级二元组
    std::pair<int,string>vec={1,n};
    vec.first
    vec.second

使用外部方法修改vector，传入引用，取决于方法本身
    void modifyVector(std::vector<int>& vec) { 
        vec.push_back(100);  // 修改引用
    }

    void modifyVector(std::vector<int> vec) { 
        vec.push_back(100);  // 不会修改vec
    }

find查找函数
    string name("annabelle");
    auto pos1=name.find("anna"); //返回0

数组
    动态数组声明 
    int* arr11 = new int[5]();
    int* nums = new int[5]{1,2,3,4,5};


<numeric>库，
    reduce函数,求和
    reduce(vec.begin(),vec.end())