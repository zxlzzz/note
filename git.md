__git github 项目上传指北__
 - 使用windows（Git Bash）
 - 上传已有项目

git配置
```bash
git config --global user.name"zxlzzz"
git config --global user.email"1959925904@qq.com"https://github.com/zxlzzz/a-piece-of-shit-based-on-Claude-4.5-from-a-fucking-Chinese-sophomore-loser
git config --list #查看
git config --global --add safe.directory D:/program/PROGRAM/test #权限问题
```


#项目目录（如果有中文加引号）
```bash
cd /d/program/test 

```bash
#新建隐藏文件夹.git用于存储版本信息
git init

```bash
#添加文件到本地仓库
git add . #.
git commit -m "Initial commit" #注释
    git commit --amend #修改注释，或重新add后覆盖先前的内容

仓库的url https://github.com/zxlzzz/a-piece-of-shit-based-on-Claude-4.5-from-a-fucking-Chinese-sophomore-loser

```bash
#连接仓库
git remote add origin https://github.com/zxlzzz/a-piece-of-shit-based-on-Claude-4.5-from-a-fucking-Chinese-sophomore-loser

#验证
git remote -v

#重命名（git统一用main）
git branch -M main
#查看所有分支
git branch -a

#切换分支
git checkout main
git switch main
#创建并切换到新分支
git checkout -b feature/login
git switch -c new-branch
#切换到远程分支
git checkout -b develop origin/develop
# 切换回上一个分支
git checkout -
git switch -

#在不同分支下，比如将dev的内容合并为main的内容，需要merge
##当前在main下
git merge dev

#合并
git pull origin main --allow-unrelated-histories

#如有修改文件后继续git add .

#推送
git push -u origin main
git push -u origin main --force

#ssh相关
git remote -v
HTTPS：https://github.com/xxx/xxx.git
SSH：git@github.com:xxx/xxx.git
#https换ssh
git remote set-url origin git@github.com:用户名/仓库名.git
#ssh换https
git remote set-url origin https://github.com/zxlzzz/a-piece-of-shit-based-on-Claude-4.5-from-a-fucking-Chinese-sophomore-loser.git

git clone git@github.com:用户名/仓库名.git

git clone https://github.com/用户名/仓库名.git


git配置
git config --global http.proxy socks5://127.0.0.2:7897
git config --global --unset http.proxy
git config --global --unset https.proxy
git config --global https.proxy socks5://127.0.0.2:7897
测试
git ls-remote https://github.com