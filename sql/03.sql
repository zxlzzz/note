--1.	将被全部学生都选修了的课程的总学分改为4学分
update course  
set ccredit = 4 
where not exists(
     select 1 from student 
     where not exists(
        select 1 from sc 
        where sc.cno = course.cno and sc.sno=student.sno))

--2.	从学生表删除没有选课的学生。
delete from student 
where not exists(
    select distinct * from sc where sc.sno=student.sno)

--3.	将每个学生的平均分，总分和选课门数插入到数据库中（一个新的表）（学号，姓名，平均分，总分，选课门数）
create table stat(
    sno varchar(50),
    sname varchar(50),
    avg_score decimal(6,2),
    total_score decimal(10,2),
    course_count int
)
insert into stat 
select st.sno,st.sname,avg(stc.grade),sum(stc.grade),count(stc.cno) 
from student st left join sc stc on st.sno = stc.sno 
group by st.sno, st.sname

--4.	创建每门课程的平均分和选课人数的视图（课程号，课程名，平均分，人数）
create view cdetail 
as select sc.cno, course.cname, avg(grade) as ag,count(sno) as peo 
from sc left join course on sc.cno=course.cno 
group by sc.cno, course.cname

--5.	将李强同学从学生表删除（提示应该先删除李强同学的选课记录）
delete from sc where sno in (select sno from student where sname= N'李强')
delete from student where sname = N'李强'

--6.	插入一条选课记录（具体内容自己选）
insert into sc values (20240037,20423700,60)

--7.	创建网络工程专业的学生的选课信息的视图，要求视图包含，学号，姓名，专业，课程号，课程名，成绩
create view inter_eng as 
select student.sno,student.sname,student.smajor,sc.cno,course.cname,sc.grade 
from student left join sc on student.sno = sc.sno left join course on sc.cno = course.cno 
where smajor=N'网络工程'

--8.	查询网络工程专业的各科的平均成绩，要求使用第7题创建的视图进行查询
select avg(grade) from inter_eng group by cno

--9.	查询被信息管理专业的学生都选修了的课程的课程号，课程名
select c.cname,c.cno from course c 
where not exists(
    select * from student t 
        where t.smajor=N'信息管理' and not exists (
            select * from sc where sc.sno=t.sno and sc.cno=c.cno))

--10.	显示选修课程数最多的学号及选修课程数最少的学号，姓名（使用派生表实现）
select sno, sname, cocot from (
    select sno,sname,count(cno) as cocot 
    from student left join sc on student.sno = sc.sno left join course on sc.cno = course.cno) as t
                         where cocot =(select min(co) from (select count(cno) as co from sc group by sno)as m) or
                               cocot =(select max(co) from (select count(cno) as co from sc group by sno) as n)

--11.	查询每个学生成绩高于自己的平均成绩的学号，姓名，课程号和成绩（使用派生表实现）
select student.sno,sname,sc.cno,sc.grade 
    from student left join sc on student.sno = sc.sno 
        join(select avg(grade) as avg,sno from sc group by sno ) as t on t.sno=sc.sno where sc.grade>t.avg

--12.	自己验证with check option的作用。
create view v as select sno, sname, ssex, smajor from student where smajor = N'信息工程' with check option
insert into v values('0037','zhangsan','1', 'cs')

--13.	创建一个网络工程系的学生基本信息的视图MA_STUDENT，在此视图的基础上，再定义一个该专业女生信息的视图，然后再删除MA_STUDENT，观察执行情况。
create view MA_STUDENT as 
select sno, sname, ssex ,smajor from student where smajor=N'网络工程' 
with check option
create view MA_GIRLSTUDENT as 
select sno, sname, ssex, smajor from MA_STUDENT where ssex=N'女'

drop view MA_STUDENT

--14.	查询和程明同龄的学生的学号和姓名以及年龄
select sno, sname, datediff(year ,sbirthdate,getdate()) from student 
where DATEDIFF(YEAR, sbirthdate, GETDATE())=(select datediff(year,sbirthdate,getdate()) from student where sname=N'程明')

--15.	查询没有被全部的学生都选修的课程的课程号和课程名
select cno, cname from course c where exists( 
    select * from student s where not exists(select * from sc where sc.cno = c.cno and s.sno=sc.sno))

--16.	将没有选课的学生的总学分设置为0
update student 
set totcredit =0 
where not exist(select * from sc where sc.sno = student.sno)