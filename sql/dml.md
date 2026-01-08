insert
    into <表名>[<属性列>,<属性列>,<属性列>] 若无指明则values需写null
        values(<常量>,<常量>,<常量>)
        子查询
        select <><><>
            from<>

update
    <表名>
        set <列名>=<表达式>, <列名>=<表达式>
            where
            where sno in(select sno from )


delete
    from <表名>
        where


触发器
dml
create
    trigger <name>
        on{tablename|viewname}
            [with enctyption]
            {for|after|instead of}
            {insert, delete, update}
            as
            {
                print ''

                inserted表//存放新的记录（update，insert）
                deleted表//存放要删除的记录（update，delete）

                begin   //一条语句可不写
                    sql语句
                end
            }

ddl
create
    trigger <name>
        on database
            for drop_table
                create_table
                drop_procedure
                alter_database
                as
                    begin

                    end


logon 服务器级
create
    trigger <name>
        on all server
            for logon
                as
                    begin

                    end