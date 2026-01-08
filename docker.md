sqss还原数据库
docker exec sql_server_restore /opt/mssql-tools18/bin/sqlcmd -S localhost -U SA -P 'MyStr0ng@Pass123' -C -Q "RESTORE DATABASE xsgleng FROM DISK='/var/opt/mssql/backup/xsgleng.bak' WITH MOVE 'xsgl' TO '/var/opt/mssql/data/xsgleng.mdf', MOVE 'xsgl_log' TO '/var/opt/mssql/data/xsgleng_log.ldf', REPLACE, RECOVERY;"


sqss默认端口 1433， 用户名sa