局部变量
DECLARE @x INT;
SET @x = 10;
select @x;      //等价于select @x =10;

declare @myvar char(20)

set @rows=(select count(*)from sc)

go  //批处理结束符，不是sql关键字，由sqlcmd或ssms等工具识别执行，局部变量被清除，最后一个go可以不写

CREATE PROCEDURE
CREATE FUNCTION
CREATE TRIGGER
CREATE VIEW
这些语句的创建必须是批，前后不能紧贴其他语句，必须使用go分隔

go 5 //重复执行批，这里会执行这个批五次

流程控制语句
语句块
    begin
        语句序列
    end

分支语句
    if (条件表达式)
        语句块
    [else 语句块]

循环语句
    while (条件表达式) 
        语句块

条件表达式 直接@x=10    //单等号即可

多分支语句，只会结束于第一个满足的句子
    case （这里没内容）
    when 条件表达式1 then 1
    when 条件表达式2 then 2
    [else 结果表达式3]
    end

函数
![alt text](image-1.png)
创建函数

![alt text](image.png)

转换函数
convert和cast
CAST（expression AS data_type）
CONVERT（data_type[(length)],expression[,style]）
并且还在日期的不同显示格式之间进行转换

日期和时间函数
![alt text](image-2.png)
![alt text](image-3.png)

procedure
创建存储过程（类似函数）
create procedure 存储过程名
    @参数1 数据类型 [= 默认值]
    @参数2 数据类型 output 输出参数（类似返回值）
as
begin
    set @参数2 = @参数1;
    return 1;   //返回值是整数，用于成功失败标记
end

调用
declare @返回值 返回值类型
exec 存储过程名 @参数名 = 值 @返回值 output
exec 存储过程名 值      //简写

function
标量函数（有返回值）
create function 函数名(@参数名 数据类型,@参数名 数据类型)
returns 数据类型/table
as
begin
    return @参数名1+@参数名2
end

可以select,where,order by
select 函数名(参数)

内联表值函数iTVF（带参数的视图）
return后直接查询
不能写begin end 不能declare，只能有一条select，
可以在select join中像表一样使用
create function 函数名(@参数名 数据类型,@参数名 数据类型)
returns table
as
return(
    select()
)

必须在from句中

多语句表值函数mTVF
create function 函数名(@参数名 数据类型,@参数名 数据类型)
returns @表名 table(参数名 数据类型,@参数名 数据类型)
begin
    insert into @T values(值,值)
end
go

必须在from句中

函数中不能insert/update/delete，但允许插入到创建的@表中

游标
声明
declare 游标名[(参数1 数据类型,参数2 数据类型。。。)]
cursor for
select

打开 执行select语句，将结果取到缓存区，指针指向第一条记录
open 游标名[(参数1 数据类型,参数2 数据类型。。。)]

使用 变量须与select的目标列表达式一一对应，fetch会把语句向前推进一条记录
declare 变量1 数据类型
declare 变量2 数据类型
fetch 游标名 into 变量1[, 变量2,...]

关闭 可以用reopen打开同一个sql查询，但会重新查询，从头fetch
close 游标名
deallocate 游标名 删除

static
keyset
fast_forward
dynamic