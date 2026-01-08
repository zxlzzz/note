#include<unordered_map> <int,int>
    某种map，当只需要查询是否存在这个键，不需要有序储存，类型有hash值的计算时可以使用
    size()	返回元素数量
    empty()	检查是否为空
    count(key)	返回键出现的次数(0或1)
    find(key)	返回指向元素的迭代器
    begin()/end()	返回迭代器
    bucket_count()	返回桶的数量
    load_factor()	返回负载因子
    map[key]=value



#include<unordered_set> <char>
    某种set，当只需要查询是否存在这个键，不需要有序储存，类型有hash值的计算时可以使用
    empty()	检查是否为空	O(1)
    size()	返回元素数量	O(1)
    max_size()	返回可容纳的最大元素数	O(1)
    insert(value)	插入元素	pair<iterator, bool>     返回first，插入元素（无论是否插入）的迭代器，second，插入是否成功（bool）
    emplace(args)	原位构造元素	pair<iterator, bool>
    erase(key)	删除键为key的元素	平均O(1)
    erase(iterator)	删除指定位置的元素	平均O(1)
    erase(begin, end)	删除范围内的元素	O(n)
    clear()	清空所有元素	O(n)
    find(key)	查找元素，返回迭代器	平均O(1)
    count(key)	统计元素出现次数(0或1)	平均O(1)
    contains(key) (C++20)	检查是否包含元素	平均O(1)
    bucket_count()	返回桶(bucket)的数量
    max_bucket_count()	返回最大桶数
    bucket_size(n)	返回第n个桶中的元素数
    bucket(key)	返回键所在的桶编号
    load_factor()	返回负载因子(元素数/桶数)
    max_load_factor()	获取/设置最大负载因子
    rehash(n)	设置桶数为n
    reserve(n)	预留空间至少容纳n个元素