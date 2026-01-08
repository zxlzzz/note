# C++ `string` 类型方法大全

## 1. 构造与赋值
```cpp
string();                                // 默认构造 空字符串
string(const char*);                     // C字符串构造
string(size_t n, char c);                // n个字符构造
string(const string&);                   // 拷贝构造
operator=(const string&);                 // 赋值操作
assign(const char*);                     // 赋值内容

容量
size()/length();                         // 获取字符数
empty();                                 // 判断是否为空
capacity();                              // 获取分配空间
reserve(size_t);                         // 预留空间
shrink_to_fit();                         // 缩减空间
resize(size_t);                          // 调整大小

访问
operator[](size_t);                      // 下标访问
at(size_t);                              // 安全访问
front();                                 // 首字符
back();                                  // 末字符
data();                                  // 字符数组指针
c_str();                                 // C风格字符串

增加插入
operator+=(const string&);               // 追加字符串
append(const char*);                     // 追加内容
push_back(char);                         // 追加字符   以上方法均在最后拼接，可以使用str=''+str的方法或insert(0,str)方法
insert(size_t pos, const string&);       // 指定位置插入

删除替换
clear();                                 // 清空字符串
erase(size_t pos, size_t len);           // 删除部分
pop_back();                              // 删除末字符
replace(size_t pos, size_t len, const string&); // 替换内容

操作
substr(size_t pos, size_t len);          // 获取子串，包含开始字符
compare(const string&);                  // 比较字符串
find(const string&, size_t pos);         // 查找子串
rfind(const string&, size_t pos);        // 反向查找
find_first_of(const string&);            // 查找任意字符首次出现
find_last_of(const string&);             // 查找任意字符最后出现
直接对string取某个字符str[n]

转换
stoi(), stol(), stoll();                 // 转整型
stof(), stod(), stold();                 // 转浮点
to_string(val);                          // 数值转字符串

迭代器
begin()/end();                           // 正向迭代器
rbegin()/rend();                         // 反向迭代器
cbegin()/cend();                         // const正向迭代器
crbegin()/crend();                       // const反向迭代器

其他
swap(string&);                           // 交换内容
getline(istream&, string&);              // 读取一行
copy(char*, size_t, size_t);             // 复制到字符数组


if(str[0])检测是否为空，如果是空字符会和其他情况一样为true

单字符使用单引号

int num = std::stoi(str); iostream, string
s[i]是数字时可以，储存s[i]的ascll码减去0的ascll码int digit = s[i] - '0';

使用for遍历时for(char s:str)这里只能写char或auto


字符串string 和const char*的区别
    string 某种特殊的类模板 可修改内容 会自动记录长度（可有空格\0） 有边界检查 栈存储短字符串
    const char* 指针（数组） 不可修改内容 

声明动态分配内存的string
    string strs=new string[n];原因：new返回的是内存块的首地址，必须用指针来存储和操作。

std::to_string()方法，可以传入非char（会转为ascll码值），bool（会转为01值），指针，自定义类型（需要重载operator<<或直接写to_string()方法）转化为string

#include<cstring>
strcat(string a, string b); //把第二个字符串拼接到第一个后面（需要有位置，从\0开始）str1+=str2
strcmp(str1,str2); //比较
strcpy(str1,str2); //把str1中的前str2.size()个元素换为str2