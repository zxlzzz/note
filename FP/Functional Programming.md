# 函数式编程先导知识
匿名内部类
有
```java
interface Animal{
    void makeSound();
}
```
匿名内部类
```java
Animal animal = new Animal(){
    @Override
    public void makeSound(){
        System.out.println("bark bark");
    }
}
someAnimal.makeSound();
```
思想是临时使用的类，不想创建专门的类文件
```java
class Person {
    String name;
    Person(String name) {
        this.name = name;
    }
    void introduce() {
        System.out.println("我是" + name);
    }
}

// 匿名继承并调用父类构造方法
Person p = new Person("张三") {
    @Override
    void introduce() {
        System.out.println("大家好，我是" + name);
    }
};
```
# 知识其二 多线程的匿名内部类
匿名内部类写法
```java
public class ThreadExample2 {
    public static void main(String[] args) {
        // 最常见的写法：直接把匿名内部类作为参数
        Thread thread = new Thread(new Runnable() {
            @Override
            public void run() {
                for (int i = 0; i < 3; i++) {
                    System.out.println("子线程: " + i);
                }
            }
        });
        
        thread.start(); // 启动线程
        
        System.out.println("主线程结束");
    }
}
```
为了省去匿名内部类的创建引入了lambda表达式
        
        Thread thread = new Thread(()-> System.out.println("子线程"))
或是直接 new Thread(()-> System.out.println("子线程")).start()

# Stream流
```java
List<Author> authors = getAuthors();
authors
        .stream()                               //创建流
        .distinct()                             //去重，中间操作
        .filter(author->author.getAge()<18)     //过滤
        .foreach(author->
        System.out.println(author.getName()));  //终结操作

```
## 创建流的方法
单列集合（set, list, queue）
    set.stream()

        stream() - 顺序流
        parallelStream() - 并行流

数组
    Integer[] arr ={1,2,3,4,5};
    Stream<Integer> stream=Arrays.stream(arr);
    Stream<Integer> stream=Stream.of(arr)

双列集合（Map）
    Set<Map.Entry<String, Integer>> entrySet=map.entrySet()

IO/文件相关
    File.lines(Path.of("路径"))

    BufferedReader br = new BufferedReader(new FileReader("路径"))
    Stream<String>lines=br.lines();

    Files.walk(Path.of("目录路径"))
    Files.find()

## 中间操作
    list.stream()
### 过滤操作
        .filter(s->s.length()>2)
        
        //去重
        .distinct()
        
        //取前5个
        .limit(5)
        
        //跳过前5个元素
        .skip(5)

        //条件截取，从头开始截取直到第一个不满足的
        takeWhile(p->p.age<4)

        //条件跳过，跳过直到遇到第一个不满足的
        dropWhile(n->n.age>20)

### 映射操作
        //元素转换
        .map()

        //扁平化映射 
        //把每个元素转化为一个流，然后把所有流合并成一个流
        .flatMap()
            List<String> sentences = Arrays.asList(
                "Hello world",
                "Java stream API",
                "Functional programming"
            )
            List<String> words = sentences.stream()
                .flatMap(sentence -> Arrays.stream(sentence.split("")))
                .collect(Collectors.toList());
            //["Hello", "world", "Java", "stream", "API", "Functional", "programming"]

        //一对多映射 加强版flatMap，对于每个map可以多次使用
        .mapMulti()
            List<String> products = Arrays.asList("手机"， "电脑");
            List<String> result = products.stream()
                .mapMulti((product, consumer)->{
                    consumer.accept(product);
                    consumer.accept(product+"配件")
                    consumer.accept(product+"保修卡")
                })
            //[手机, 手机配件, 手机保修卡, 电脑, 电脑配件, 电脑保修卡]

### 排序
        //自然排序，元素实现comparable接口
        //升序
        .sorted();
        .sorted(Comparator.reverseOrder());
        
        .sorted(Comparator.comparingInt(String::length));
        //等价写法
        .sorted(Comparator.comparingInt(s->s.length()));

        .sorted(Comparator.comparingInt(People::age));
        //等价
        .sorted(Comparator.comparingInt(p->p.getAge()));
        .sorted(Comparator.comparingInt(Perple::age).reversed());

        //Map.Entry
        .sorted(Comparator.comparingInt(Map.Entry::getValue))
        .sorted(Comparator.comparingInt(entry->entry.getValue()))
        .sorted(Comparator
            .comparingInt(Map.Entry<String, Integer>::getValue)
            .thenComparing(Map.Entry::getKey))
        .sorted(Comparator.comparingInt(Map.Entry<String, Integer>::getValue).reversed())
### 类型操作
        .mapToInt(Integer::parseInt)    //转化为IntStream
        List<String> scores = Arrays.asList("80", "81", "82");
        IntStream intStream = numbers.stream()
                                    .mapToInt(Integer::parseInt)
                                    //等价写法
                                    .mapToInt(s->Integer.parseInt(s));

        .mapToLong
        .mapToDouble
        
        //将基本类型流装箱为对象流
        .boxed()
           IntStream.range(1, 4)
                    .boxed()        //将IntStream转换为Stream<Integer>

### 并行流
        //转换为并行流
        .parallel()
        List<Integer> numbers =Arrays.asList(1,2,3,4,5);
        numbers.stream()
                .parallel()     //转换为并行流
                .map(n->n*n)

        //转换为顺序流
        .sequential()
        numbers.parallelStream()
                .sequential()    //转化回顺序流

        //标记为无需
        .unordered()
        numbers.stream()
                .unordered()
                .parallel()
                .forEach(System.out::parintln);

### 特殊操作
        //添加关闭处理程序
        onClose()
        Stream<String> stream = Stream.of("a","b","c")
            .onClose(()->System.out.println("closed"));
        stream.close();


## 终结操作
### 1.遍历与匹配
        //遍历所有元素
        .forEach()

        //按顺序遍历流中的每个元素（用于并行流保证顺序）
        .forEachOrdered()
        
        //检查是否所有元素都匹配给定条件
        .allMatch()
        
        //检查是否有任意元素匹配给定条件
        .anyMatch()
        
        //检查是否没又元素匹配给定条件
        .noneMatch()

### 2.查找与获取
        //返回流中的第一个元素
        .findFirst()
        
        //返回流中的任意元素
        .findAny()
        
        //返回流中元素的总数
        .count()
        
        //根据比较器返回最小元素
        .min()

        //根据比较器返回最大元素
        .max()

### 3.规约与收集
        //将流元素组合起来，产生单个值
        .reduce()
            //求和
            Integer sum1 = numbers.stream()
                                .reduce(0,(a, b) -> a + b);
            //简化
            Integer sum2 = numbers.stream()
                                .reduce(0, Integer::sum)

            //

            //求最大值
            Optional<Integer> max = numbers.stream()
                                        .reduce(Integer::max)

            //求最小值
            Optional<Integer> min = numbers.stream()
                                        .reduce(Integer::min)

            //字符串连接
            List<String> words = Arrays.asList("Hello", "World", "Java");
            String combined = words.stream()
                                .reduce("",(a, b) -> a + " "+ b);
            //Hello World Java

            

        //将流元素转换为其他形式
        .collect()
        
        .toList() //收集到list
        .toSet()
        .toMap()
        .toCollection()
        
        .joining() //连接字符串
        
        .summerizingInt/Double/Long() //统计汇总
        .averagingInt/Double/Long() //计算平均值
        .summingInt/Double/Long()   //计算总和
        
        .counting()                 //计数

        .maxBy()/minBy()            //根据比较器找最大最小值
    
        .groupingBy()               //分组
    
        .partitioningBy()           //分区
    
        .mapping()                  //映射后收集
    
        .reducing()                 //归约收集
    
        .collectingAndThen()        //收集后执行额外操作

        //数组转换
        .toArray() //返回Object[]
        .toArray() //返回指定类型数组

        //迭代器
        .iterator()
        .spliterator()

### 4.特殊操作
        //关闭流
        .close()

# IntStream流
和stream基本类似
## 特有功能
### 数学统计操作
    IntStream numbers = IntStream.of(1,2,3,4,5);
    int sum = number.sum();
    double average = numbers.average().orElse(0);
    int min = number.min().orElse(0);
    int max = number.max().orElse(0);
### 范围生成
    IntStream range1 = IntStream.range(1, 5);
    IntStream range2 = IntStream.rangeClosed(1, 5);