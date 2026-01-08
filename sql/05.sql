---1. 为学生表的总学分属性列增加约束为0-160之间
alter table student
add constraint cs_credit 
check (totcredit between 0 and 160)

---2. 为选课表增加标识列ID ，起始值为1001，每次增加1
alter table sc
add id int identity (1001, 1);

---3. 为学生表的性别增加约束取值为‘男’或者‘女’，并设置性别的默认值为‘男’
alter table student
add constraint cs_sex check (ssex in (N'男',N'女'))
alter table student
add constraint df_sex default N'男' for ssex

---4. 创建teacher(tno ,tname ,sd(专业),tbir(出生日期),tind(入职时间))
create table teacher(
    tno varchar(10),
    tname varchar(10),
    sd varchar(20),
    tbir datetime,
    tind datetime
)

---5. 为teacher表增加主码为tno的约束
alter table teacher
add constraint cs_tno primary key (tno)

---6. 为teacher表的tind(入职时间)设置默认值为getdate()
alter table teacher
add constraint df_tind default getdate() for tind

---7. 为选课表增加任课老师的tno属性列，并设定为外码
alter table sc
add tno varchar(20)
alter table sc
add constraint fk_tno foreign key (tno) references teacher(tno)

---8．设置断言：要求每个老师的授课门数不能超过四门
create assertion four_class
check(
    not exists(
        select tno from sc group by tno having count(cno)>4
    )
)
---9.设置断言：要求所有学生的选课门数都不能超过8门
create assertion eight_class
check(
    not exists(
        select sno from sc group by sno having count(cno)>8
    )
)
---10. 设置触发器实现：如果一个学生选修的课程及格了，则将该课程的学分添加到学生表的总学分里。
create trigger tg_stu_pass
on sc
after insert, update
as
begin
    update s
    set s.totcredit = s.totcredit+ccredit
    from student s 
    join inserted on s.sno=inserted.sno 
    join course c on inserted.cno=c.cno
    where inserted.grade>=60
end
---11. 设置触发器实现：如果有学生想转去信息管理专业，则需要平均分80分以上，否则不允许转专业，如果转专业成功，那么输出，学号，姓名，原专业，新专业
create trigger tg_to_switch_to_info_manage
on student
for update
as
begin
    if update(smajor)
        begin
            if exists(
                select 1 from inserted where smajor = N'信息管理'
            )
                begin
                    if exists(
                        select s.sno
                        from sc s= join inserted i on s.sno = i.sno 
                        group by s.sno
                        having avg(s.grade)<80
                    )
                        rollback
                    else
                        select i.sno, i.sname, d.smajor as 原专业, i.smajor as 新专业
                        from inserted i join deleted d on i.sno = d.sno;
                end
        end
end;

---12. 设置触发器实现：如果学生退选课程，则需要判断该门课程的选课总人数是否低于30人，如果低于30人则不允许退选；如果一个学生退选英语课程，也不允许退选。
create trigger tg_for_unchoose
on sc
for delete
as
begin
    if exists(
            select course.cno from course join deleted on course.cno=deleted.cno where course.cname=N'英语'
       )
        begin
            rollback
        end
    if exists(
        select sc.cno from sc left join deleted on sc.cno=deleted.cno group by sc.cno having count(sc.sno)<=30
    )
    begin
        rollback;
        return;
    end

end