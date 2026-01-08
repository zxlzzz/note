--1.	查询有直接先行课的课程的课号，课名和先行课号。
select 课程号,课程名,先行课号  from dbo.kc where 先行课号 is not null

--2.	查询先行课号是“J001”号课程的课号和课名
select 课程号, 课程名 from dbo.kc where 先行课号='J001'

--3.	查询所有的网络工程系姓李，张，王的同学的学号和姓名
select 学号, 姓名 from dbo.xs where 专业='网络工程' and 姓名 like '张%' or 姓名 like  '李%' or 姓名 like '王%'

--4.	查询不在网络工程和信息管理专业学习的学生的学号和姓名，系别，并对查询结果按照专业的升序和学号的降序排序
select 学号, 姓名, 专业 from dbo.xs where 专业 != '网络工程'  and 专业 != '信息管理' order by 专业 ,学号 desc

--5.	查询每门课不及格的学生的人数，显示课号和人数
select 课程号,COUNT(学号) from dbo.cj where 成绩<60 group by 课程号

--6.	查询年龄不在30-35之间的网络工程系的学生的学号，姓名和年龄
select 学号, 姓名 ,datediff(YEAR, 出生时间, getdate()) from dbo.xs where datediff(YEAR, 出生时间,getdate())<30||datediff(YEAR, 出生时间, getdate())>35

--7.	查询选修J001课程成绩排名第一的同学的学号和成绩
select 学号, 成绩 from dbo.cj where 课程号 ='J001'

--8.	查询所有名字中含有’明’或者’丽’的同学的学号，姓名
select 学号, 姓名 from dbo.xs where 姓名 like'%丽%' or 姓名 like '%明%'

--9.	查询信息管理专业年龄超过20岁的学生的人数
select COUNT(学号) from dbo.xs where 专业='信息管理' and DATEDIFF(year, 出生时间,getdate())>20

--10.	查询平均成绩超过80分的课程的课程号和平均成绩
select 课程号,AVG(成绩) from dbo.cj group by 课程号 having avg(成绩) >80

--11.	查询每个专业所有姓张的人数
select 专业,COUNT(学号) from dbo.xs where 姓名 like '张%' group by 专业

--12.	查询选修课程超过5门的学生的学号和选课门数，以及平均成绩
select 学号, AVG(成绩),COUNT(课程号) from dbo.cj group by 学号 having COUNT(课程号)>5

--13.	查询选修‘J001’课程的成绩排名前五的学生的学号和成绩
select top 5 学号, 成绩 from dbo.cj where 课程号 ='J001' order by 成绩 desc

--14.	查询每个学生的最低分和选课门数
select 学号, Count(课程号),min(成绩) from dbo.cj group by 学号

--15.	查询各个专业各种性别的人数
select 专业, 性别,count(学号) as co from dbo.xs group by 专业, 性别

--16.	查询各个专业男生的人数
select 专业, count(性别)as 数量 from dbo.xs where  性别='男' group by 专业

--17.	查询没有选修‘J001’号课程的学生的学号（注意去掉重复的元组）
select distinct 学号 from dbo.cj where 学号 not in (select 学号 from dbo.cj where 课程号='J001')

--18.	查询每个学生的学号，姓名，出生年份，并给出生年份起别名为chusheng
select 学号, 姓名, DATEPART(yyyy,xs.出生时间) as chusheng from dbo.xs

--19.	查询每个学生的学号，姓名和出生日期（出生日期根据身份证号码查询）,
--由于xsgl中无身份证列且有出生时间列，给出两个答案，麻烦老师决定
select 学号, 姓名, substring(身份证号,7,8) from dbo.xs
select 学号, 姓名, day(出生时间) from dbo.xs

--20.	查询各种姓氏的人数（假设没有复姓）
select left(姓名, 1) from dbo.xs group by left(姓名, 1)