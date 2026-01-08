/* 1.	用函数实现：求某个专业选修了某门课程的学生人数，并调用函数求出计算机系“数据结构”课程的选课人数 */
create function find_ma(@major varchar(16))
returns int
as
begin
    declare @count int
    select @count = count(*)
    from sc
    join dbo.course c on c.cno = sc.cno
    where c.cname=@major
    return @count
end
go
select  find_ma(N'数据结构');
go

/*2.	用内嵌表值函数实现：查询某个专业所有学生所选的每门课的平均成绩；调用该函数求出计算机系的所有课程的平均成绩。*/
create function in_avg(@dept varchar(20))
returns table
as return(
    select cname,avg(grade)
    from sc
    join dbo.student s on sc.sno = s.sno join dbo.course c on c.cno = sc.cno
    where smajor=@dept
    group by cname
)
go
select * from in_avg(N'计算机')

/*3.	创建多语句表值函数，通过学号作为实参调用该函数，可显示该学生的姓名以及各门课的成绩和学分，调用该函数求出“2006030102”的各门课成绩和学分。*/
create function search(@sno char(10))
returns @T table(sname nchar(10),grade numeric,ccredit smallint)
begin
    insert into @T
        select sname, grade, ccredit
        from student join dbo.sc s on student.sno = s.sno join dbo.course c on c.cno = s.cno
        where s.sno=@sno
    return;
end
go
select * from search('2006030102')

/*4.	编写一个存储过程，统计某门课程的优秀（90-100）人数、良好（80-89）人数、中等（70-79）人数、及格（60-69）人数和及格率，其输入参数是课程号，输出的是各级别人数及及格率，及格率的形式是90.25%，执行存储过程，在消息区显示1号课程的统计信息。*/
create procedure countt
    @cno char(10)
as
    select
        sum(case when grade between 90 and 100 then 1 else 0 end) as great,
        sum(case when grade between 80 and 89 then 1 else 0 end) as good,
        sum(case when grade between 70 and 79 then 1 else 0 end) as medium,
        sum(case when grade between 60 and 69 then 1 else 0 end) as passed,
        convert(varchar(20),sum(case when grade >=60 then 1 else 0 end) *100.0 /count(*))+'%'as pass_rate
        from sc where cno=@cno
go
exec countt @cno = '1'

/*5.	创建一个带有输入参数的存储过程，该存储过程根据传入的学生名字，查询其选修的课程名和成绩，执行存储过程，在消息区显示王林同学的相关信息。*/
create procedure search_c
    @sname nchar(10)
as
    select
        cname, grade
    from sc join course on sc.cno = course.cno join dbo.student s on sc.sno = s.sno
    where sname = @sname

go
search_c @sname = N'王林'
/*6.设计存储过程实现如果某个学生某门课程的成绩>=60，那么就把这门课程的学分加到该学生的总学分上。*/
create procedure add
    @sno varchar(10)
as
begin
    declare @credit smallint
    select grade, @credit=ccredit from sc join dbo.course c2 on c2.cno = sc.cno where sno=@sno >=60
    if @credit is not null
        update student set totcredit =totcredit+ @credit where sno = @sno
end