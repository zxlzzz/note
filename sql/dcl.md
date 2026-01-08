# 数据库系统中的访问控制对象

## 访问控制对象与操作类型

对象 | 操作类型
--- | ---
数据库和模式 | create
基本表 | create table, alter table
视图 | create view
索引 | create index
基本表和视图（数据） | select, insert, update, delete, references, all privileges
属性列 | select, insert, update, references, all privileges

---

# 涉及的概念体系

## 1. 登录名（Login）

作用范围：整个 SQL Server 实例

- **Windows 登录**：使用系统账号登录  
- **SQL Server 登录**：数据库专用账号（用户名 + 密码）

```sql
CREATE LOGIN <登录名> 
WITH PASSWORD = '<密码>', DEFAULT_DATABASE = <数据库名>;
```


2. 用户（User）
作用范围：某一个具体数据库
每个数据库需要不同的身份进行不同的操作

```sql
create user <用户名> for login <登录名>
```

3. 角色（Role）
作用范围：服务器或数据库
服务器角色
```sql
create server role <RoleName>

alter server role <RoleName>
add member <loginName>
```
数据库角色
```sql
create role <RoleName>
grant select on <databasename> to <RoleName>
```
## 4. 权限（Permission）

### 服务器级权限  
（必须在 **master** 数据库中授予）

权限 | 说明
--- | ---
ALTER ANY LOGIN | 创建、修改、删除登录账号
CREATE ANY DATABASE | 创建数据库
ALTER ANY LINKED SERVER | 管理链接服务器
SHUTDOWN | 关闭 SQL Server 实例
VIEW SERVER STATE | 查看服务器运行状态（活动会话、锁等）
CONTROL SERVER | 最高服务器控制权限（类似 sysadmin）

---

### 数据库级权限  
（在具体数据库中授予）

权限 | 说明
--- | ---
CREATE TABLE | 创建表
CREATE VIEW | 创建视图
CREATE PROCEDURE | 创建存储过程
ALTER ANY SCHEMA | 修改架构
BACKUP DATABASE | 允许备份数据库
CONNECT | 允许连接数据库
CONTROL DATABASE | 对整个数据库拥有控制权

---

### 对象级权限  

对象类型 | 权限
--- | ---
表 / 视图 | SELECT, INSERT, UPDATE, DELETE, REFERENCES
存储过程 / 函数 | EXECUTE
架构（schema） | ALTER, CONTROL, TAKE OWNERSHIP
类型（type） | REFERENCES, EXECUTE

---

## 权限操作语句

### GRANT（授予权限）

```sql
grant
    grant create table to userA
    grant alter on schema::dbo to userA
    grant delete, references on student to userA
revoke
    revoke create table to userA
deny
    deny insert on student to userA
```


exec
    exec sp_helprolemember 'db_datareader'        //查看db_datareader用户属于哪些角色
    exec sp_helprole 'db_datareader'              //查看db_datareader角色权限
    EXEC sp_addsrvrolemember 'loginB', 'sysadmin' //把login提升为sysadmin最高管理权限
    exec sp_adduser 'loginA', 'UserA'             //建立用户 create user
    exec sp_addlogin test1                        //建立登录名