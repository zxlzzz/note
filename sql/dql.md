select
    top 5
    [all] || distinct
        sname
        datepart(year, Sbirthdate) as 出生年份

    from 
        //from 里的子查询为派生表，需要as别名
        student
        left join(等于 table, table)
        left outer join <表名> on

    where
        查询条件        
            表达式 [not] like <匹配串>
                % 从0到n个任意字符
                _ 单个任意字符
                [] 括号里的任意一个字符
                [^ ] 不在括号里的任意字符
                转码字符 \

            is [not] NULL

            between [] and []

            and | or

        order by <列名>,<列名> [desc]

        聚集函数
            count(*)
            count([distinct|all]<列名>)
            sum([distinct|all]<列名>)
            avg([distinct|all]<列名>)
            max([distinct|all]<列名>)
            min([distinct|all]<列名>)

        group by
            所有非聚合的行，都要在查询语句中
            having
                必须在group by或是聚合的行
                可以有and

        order by
            必须在having之后
            使用的字段可以不在select里

子查询
    select sno from student where sname in(select...)
    不能使用 order by（无意义）
    不相关子查询
    相关子查询

    any 和 all
    select sno from student where sbirthday > any(select...)
    select sno from student where sbirthday > all(select...)
    
    exists

集合操作
    union       并  
        自动去掉重复元组
        union all 保留重复元组
    intersect   交
    except      差

datepart(datepart, date)
    datepart 指定要提取的日期部分(year,mouth,day)
    date 时间或datetime类型表达式