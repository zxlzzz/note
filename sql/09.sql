/*1. 利用游标遍历 SC 表，将每门课程的平均分存入表CourseAvg(Cno, AvgGrade)。*/
create table CourseAvg(
    cno char(10),
    AvgGrade numeric
)

declare sc
cursor for
select cno,avg(grade)from sc
group by cno

declare @cno char(10)
declare @avg_grade numeric(5,2)

open sc

fetch next from sc into @cno, @avg_grade

while @@fetch_status=0
begin
    insert into CourseAvg(cno, AvgGrade) values (@cno,@avg_grade)
    fetch next from sc into @cno, @avg_grade
end

close sc

/*2.
（1）遍历 SC表， 若 Grade < 50，加 10 分；若 50 ≤ Grade < 60，加 5 分；其他不变。调整的结果输出。
（2）最终统计各分段人数，写入表Stat(Section, Cnt)*/
create table Stat(
    Section varchar(10),
    Cnt smallint
)
declare sc
cursor for
select grade from sc

declare @grade numeric
declare @g_90m int = 0,
    @g_80m int =0,
    @g_70m int =0,
    @g_60m int =0,
    @g_50m int =0,
    @g_50l int =0

open sc

fetch next from sc into @grade

while @@fetch_status=0
begin
    if @grade <50
    begin
        set @grade = @grade+10
        select @grade as NewGrade;
    end
    else if @grade <60
    begin
        set @grade = @grade+5;
    end
    if @grade >= 90
        set @g_90m += 1;
    else if @grade >= 80
        set @g_80m += 1;
    else if @grade >= 70
        set @g_70m += 1;
    else if @grade >= 60
        set @g_60m += 1;
    else if @grade >= 50
        set @g_50m += 1;
    else
        set @g_50l += 1;
    fetch next from sc into @grade
end

insert into Stat values ('>=90',@g_90m)
insert into Stat values ('>=80',@g_80m)
insert into Stat values ('>=70',@g_70m)
insert into Stat values ('>=60',@g_60m)
insert into Stat values ('>=50',@g_50m)
insert into Stat values ('<50',@g_50l)

close sc

/*3. 编写触发器，若插入或更新的成绩 Grade < 0，则回滚并提示错误信息。*/
create trigger grade_update
    on sc
    for update, insert
    as
    begin
        if exists(select 1 from inserted where grade <0)
        rollback transaction
    end


/*4.给Course增加一列SelectedCount，存入每门课程的选课人数。*/
alter table course add SelectedCount int
update course set SelectedCount = (
    select count(*)
    from sc
    where sc.cno=course.cno
)

/*利用触发器完成要求：
学生退选课程（deleTe SC）时：（1）若某课程被选人数退选后 < 30，则拒绝退选。（2）退选成功后 Course.SelectedCount 自动减 1。*/
create trigger sc_delete
on sc
for delete
as
begin
    if exists(select 1 from deleted join course on deleted.cno=course.cno where course.SelectedCount<=30)
    begin
        print(n'课程被选人数退选后 < 30，拒绝退选')
        rollback transaction
    end
    else update course set SelectedCount =SelectedCount-1 from course join deleted on course.cno=deleted.cno
end

/*5. 给sc表增加字段level，表示成绩等级*/
alter table sc add level varchar(5)
update sc set level =
    case when grade >= 90 then 'A'
         when grade >=80 then'B'
         when grade >=70 then'C'
         when grade >=60 then'D'
         else 'E'
end
    
create trigger level_update
on sc
for update, insert
as
begin
    update sc
    set level = case
                    when i.grade >= 90 then 'A'
                    when i.grade >= 80 then 'B'
                    when i.grade >= 70 then 'C'
                    when i.grade >= 60 then 'd'
                    elSe 'e'
        end
    from sc
             join inserted i on sc.sno = i.sno and sc.cno = i.cno
    where i.grade is not null
end