1.在 Student 表的 student_name 列上创建唯一索引，保证学生姓名不重复。
查询测试：尝试插入重复姓名，看是否报错。
create unique index student_name_idx on Student(student_name)
--验证
insert into Student(student_name) values('hsin')
insert into Student(student_name) values('hsin')

2.在 Course 表的 cname 列上创建非聚集索引。
查询测试：执行 SELECT * FROM Course WHERE cname = '数据结构' 并分析执行计划，观察索引是否被使用。
create [nonclustered] index course_cname_idx on Course(cname)
set showplan_text on
SELECT * FROM Course WHERE cname = '数据结构'  

1．用sql语句建立登录名sqluser,密码为1234
create login sqluser with password = '1234'

2．为student数据库新建用户u1，其登录名为sqluser。
use student
create user u1 for login sqluser

3．新建登录usersf，并将其加入到sysadmin固定服务器角色中。
create login usersf with password = '1234'
alter server role sysadmin add member usersf

4．将student用户usersf（登录名为usersf）加入到db_owner角色中，使其全权负责该数据库,并验证其权限。
use student
create user usersf for login usersf
alter role db_owner add member usersf
execute as user = 'usersf'
create table test{
    id int,
    val varchar(50)
}
drop table test;
revert

5．为student数据库新建用户u2，u3，其登录名分别为u2，u3。
（1）授予用户u2对student表有SELECT 权，对course表学分具有更新权限；
（2）u2将其拥有的权限授予u3；
（3）用sql语句逐一验证u2、u3所获得的权限。
（4）撤销用户u3所获得的权限，并验证。
create login u2 with password = '1234'
create login u3 with password = '1234'
use student
create user u2 for login u2
create user u3 for login u3
grant select on student to u2 with grant option
grant update(ccredit) on course to u2 with grant option

execute as user = 'u2'
grant select on student to u3
grant update(ccredit) on course to u3

execute as user = 'u2'
select * from student;
update course set ccredit = 1 where cname='数据结构'
revert

execute as user = 'u3'
select * from student;
update course set ccredit = 1 where cname='数据结构'
revert

revoke select on student from u3
revoke update on course from u3
execute as user = 'u3'
select * from student
update course set ccredit = 1 where cname='数据结构'

7.在student数据库中建立角色operate,该角色具有对student和course表的查询权限；具有对表sc的插入和修改权限。
create role operate

grant select on student to operate
grant select on course to operate
grant insert, update on sc to operate

8.拒绝用户u1对sc表的修改权限。
deny update on sc to u1;

9.将角色operate赋给用户u1,并用sql语句验证其权限。（特别验证u1对sc表的修改权限）
alter role operate add member u1

execute as user = 'u1'
select * from student
select * from course
insert into sc values('001','001',60)
update sc set grade = 90 where sno = '001'
revert

grant operate to u1

10.将对计算机系所有学生的 student表的所有操作权限授予给用户u1。
create view cs_student as select * from student where dept='计算机'
grant select, insert, update, delete on cs_student to u1