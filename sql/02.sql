-- 1. 查询没有选修某门课程的学生信息
select xs.学号, 姓名, cj.课程号, 课程名, 成绩 
from dbo.xs 
join dbo.cj on xs.学号 = cj.学号 
join dbo.kc on cj.课程号 = kc.课程号 
where xs.学号 not in(
    select distinct cj.学号 
    from dbo.cj 
    join dbo.kc on cj.课程号 = kc.课程号 
    where kc.课程名 = '数学'
)

-- 2. 查询选修某课程且成绩高于平均分的学生
select dbo.xs.学号, 姓名, 成绩 
FROM dbo.xs 
JOIN dbo.cj ON xs.学号 = cj.学号
JOIN dbo.kc ON cj.课程号 = kc.课程号 
where kc.课程名='数学'
and cj.成绩>(
    select avg(成绩)
    from dbo.cj, dbo.kc 
    where 课程名='数学'
)

-- 3. 查询选修了某两门课程的学生信息
select dbo.xs.学号, dbo.xs.姓名 
from dbo.cj, dbo.xs 
where 课程号 in(
    select 课程号 
    from dbo.kc 
    where 课程名 = '数学' or 课程名='英语'
)

select xs1.学号, xs2.学号
from xs xs1, xs xs2, cj cj1, cj cj2, kc kc1, kc kc2
where xs1 

//寻找所有的，不在没选英语或没选数学的范围的人
select xs.学号, xs.姓名
from xs
where not exists(
    select * from kc where kc.课程名 in ('数学','英语')
    and not exists(
        select * from cj where cj.学号=xs.学号 and cj.课程号=kc.课程号
    ))

-- 4. 查询选修了某个学生所有课程的学生
select distinct s1.姓名 
from dbo.xs s1 
where not exists (
    select *
    from dbo.cj chen 
    WHERE chen.学号 = (
        SELECT 学号 
        FROM dbo.xs 
        WHERE 姓名 = '小陈'
    )
    AND NOT EXISTS (
        SELECT * 
        FROM dbo.cj cj2 
        WHERE cj2.学号 = s1.学号 
        AND cj2.课程号 = chen.课程号
    )
)

-- 5. 查询年龄大于本专业平均年龄的学生信息
select 姓名, xs.专业 
from dbo.xs xs 
join (
    select 专业, avg(DATEDIFF(year, 出生日期, getdate())) as avg_age 
    from dbo.xs 
    group by 专业
) t ON xs.专业 = t.专业 
where datediff(year, xs.出生日期, getdate()) > t.avg_age

-- 6. 按专业统计各课程的学生数、平均分、最高分
select xs.专业, cj.课程号, kc.课程名, count(xs.学号), avg(成绩), max(成绩) 
from dbo.xs 
join cj on xs.学号 = cj.学号 
join kc on cj.课程号 = kc.课程号 
group by xs.专业, cj.课程号, kc.课程名

-- 7. 查询每门课程成绩最高的学生信息
select xs.学号, 姓名, cj.课程号, 课程名, 成绩 
from dbo.cj 
join kc on cj.课程号 = kc.课程号 
join xs on cj.学号 = xs.学号 
where cj.成绩 = (
    select max(cj2.成绩)
    from dbo.cj cj2 
    where cj2.课程号 = cj.课程号
)

-- 8. 查询年龄最大的学生信息
select xs.学号, xs.姓名, xs.专业, datediff(year, xs.出生日期, GETDATE()) as 年龄 
from dbo.xs 
where datediff(year, xs.出生日期, getdate()) = (
    select max(datediff(year, xs2.出生日期, GETDATE())) 
    from dbo.xs xs2 
    where xs2.专业 = xs.专业
)

-- 9. 查询没有选修某些课程的学生
select xs.学号, xs.姓名 
from dbo.xs 
where 学号 not in (
    select 学号 
    from dbo.cj 
    join kc on cj.课程号 = kc.课程号 
    where kc.课程名 in ('数据库原理','数据结构')
)

-- 10. 查询某专业年龄最小的学生
select xs.学号, xs.姓名 
from dbo.xs 
where xs.专业 = '计算机科学' 
and datediff(year, xs.出生日期, GETDATE()) = (
    select min(datediff(year, xs2.出生日期, GETDATE())) 
    from dbo.xs xs2 
    where 专业 = '计算机科学'
)

-- 11. 查询选修人数超过5人的课程信息
select kc.课程号, kc.课程名, cj.成绩 
from dbo.cj 
join kc on cj.课程号 = kc.课程号 
where kc.课程号 in (
    select cj2.课程号 
    from dbo.cj cj2 
    group by cj2.课程号 
    having COUNT(distinct 学号) > 5
)

-- 12. 查询选修了所有课程的学生
select xs.学号, xs.姓名 
from dbo.xs 
join cj on xs.学号 = cj.学号 
group by xs.学号, xs.姓名 
having count(distinct cj.课程号) = (
    select count(*) 
    from dbo.kc
)

-- 13. 查询有两门以上课程不及格的学生平均分
select xs.学号, avg(cj.成绩) as 平均分 
from dbo.xs 
join cj on xs.学号 = cj.学号 
group by xs.学号 
having sum(case when cj.成绩 < 60 then 1 else 0 end) >= 2

-- 14. 查询学号中特定位数为1,2,3,4,9的学生
select xs.学号, xs.姓名, xs.专业, datediff(year, xs.出生日期, getdate()) 
from dbo.xs 
where 学号 like '____[1,2,3,4,9]%'

-- 15. 查询选修课程最多和最少的学号
SELECT 学号 FROM (
    SELECT 学号, COUNT(DISTINCT 课程号) AS 课程数 
    FROM dbo.cj 
    GROUP BY 学号
) t
WHERE 课程数 = (
    SELECT MAX(课程数)
    FROM (
        SELECT 学号, COUNT(DISTINCT 课程号) AS 课程数 
        FROM dbo.cj 
        GROUP BY 学号
    ) t2
)
UNION
SELECT 学号 FROM (
    SELECT 学号, COUNT(DISTINCT 课程号) AS 课程数 
    FROM dbo.cj 
    GROUP BY 学号
) t 
WHERE 课程数 = (
    SELECT MIN(课程数)
    FROM (
        SELECT 学号, COUNT(DISTINCT 课程号) AS 课程数 
        FROM dbo.cj 
        GROUP BY 学号
    ) t2
)

-- 16. 查询选修了指定课程的学生和课程
select distinct cj.学号, cj.课程号 
from dbo.cj 
where cj.课程号 in ('A001','A002','J001','J002')

-- 17. 统计姓氏分布（假设姓名为2个字）
select left(姓名, 1), count(*) 
from dbo.xs 
where len(姓名) = 2 
group by left(姓名, 1) 
order by count(*)

create table S(
    SNO VARCHAR(10),
    SNAME VARCHAR(10),
    STATUS int,
    CITY VARCHAR(10)
);
create table SPJ(
    SNO VARCHAR(10),
    PNO VARCHAR(10),
    JNO VARCHAR(10),
    QTY INT
);
create table P(
    PNO VARCHAR(10),
    PNAME VARCHAR(10),
    COLOR VARCHAR(10),
    WEIGHT INT
);
create table J(
    JNO VARCHAR(10),
    JNAME VARCHAR(10),
    CITY VARCHAR(10)
);

-- 1. 查询供应工程J1零件的供应商编号
select SNO from dbo.SPJ where JNO = 'J1'

-- 2. 统计各工程使用的不同供应商数量
select JNO, COUNT(DISTINCT SNO) from dbo.SPJ group by JNO

-- 3. 查询使用零件P3且数量超过200的工程
select JNO from dbo.SPJ where PNO = 'P3' and QTY > 200 group by JNO

-- 4. 查询红色或蓝色的零件
select PNO, PNAME from dbo.P where COLOR = '红' or COLOR = '蓝'

-- 5. 查询使用零件总量在200-400之间的工程
select JNO from dbo.SPJ group by JNO having SUM(QTY) >= 200 and SUM(QTY) <= 400

-- 6. 统计各零件被不同工程使用的数量
select PNO, COUNT(distinct JNO) from dbo.SPJ group by PNO