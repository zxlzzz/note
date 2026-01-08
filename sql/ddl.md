create
drop
alter

数据定义
    数据库模式
        create schema
            create schema <模式名> authorization <用户名>
        drop schema
            cascade(级联删除)
            restrict(限制)

    表
        create table
            create table student{
                sno char(8) primary key,     //主键

                sname varchar(20) unique,    //唯一约束
                
                sbirthday date [constraint c1] not null,
                
                sno char(6) references stu_info(sno)
                
                ssex char(6) [constraint c1] check(ssex in ('男','女')) //check约束
                或是 ssex genderDomain

                
                foreign key(sna) reference student_info(s_name)     //sna是外码，被参照表是student_info，被参照列是(s_name)
                [on delete cascade]
                [on update cascade] //当更新，删除student_info里的信息时会级联删除
                
                
                primary key(sname, birthday)    //两个元素构成主键
            
                [constraint c1]check(sbitrhdat<=getdate())  //给约束起名可以看是哪里的错误
            
            }
        drop table
            restrict cascade
        alter table
            
            add<新列名><数据类型>[完整性约束]

            add<表级完整性约束>
            add constraint f1 foreign key(sno) references student(sno)
            add constraint c1 check (Ssex in('男','女'))

            drop[column]<列名>[cascade|restrict]
            
            drop constraint <完整性约束名>[restrict|cascade]
            
            rename column<列名>to<新列名>
            
            alter column<列名>type<数据类型>

            add constarint dsex default '男' for ssex
            drop constarint dsex

            add id int identity(1001,1) 标识列id，起始值1001，步长1
            
    视图
        create view <视图名> [<列名>,<>]
            as<子查询>
            [with check option]     对该视图增删改的时候会保证前面的条件成立

        drop view <视图名>
            [cascade]        会删除此视图创建的视图
    索引
        create 
            clustered index     聚集索引，主键默认是聚集索引，唯一，表的数据会按聚集索引排序
            [nonclustered] index  非聚集索引，不影响物理顺序，索引页单独存储索引键和值的行指针
                <索引名>on<表名>(<列名>)
        drop index <索引名>
        alter index <索引名> rename to<新索引名>


    域
        create
            domain 
                genderDomain char(6) check (value in('男','女'))

        create
            domain
                genderDomain char(6)
                constraint GD check(value in('男','女'))
        alter
            domain 
                genderDomain
                    drop constraint GD

                    add constraint [约束名] check(value in ('1','0'))

    断言
        create
            assertion <断言名>
                check(

                )


数据类型
char(n)             //定长字符串
varchar(n)          //变长字符串
clob                //字符串大对象
blob                //2进制大对象
int
smallint            //2字节
bigint              //8字节
numeric(p,d)        //存储精确数值，p位数字，小数点后d位（包括在p）
decimal(p,d)        //同上
real                //单精度浮点数
double precision    //双精度浮点数
float(n)            //精度至少为n位数字（二进制）
boolean
date                //YYYY-MM-DD
time                //HH-MM-SS
timestamp
interval