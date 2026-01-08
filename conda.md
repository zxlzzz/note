```bash
查看conda版本
conda --version
查看所有环境
conda env list
查看当前激活的环境
conda info

创建新环境
conda create -n 环境名 python=3.10
创建环境并安装包
conda create -n 环境名 python=3.10 numpy pandas 

激活环境
conda activate 环境名

退出环境
conda deactivate

删除环境
conda remove -n 环境名 --all

克隆环境
conda create -n 新环境名 --clone 旧环境名

查看已安装的包
conda list

conda install 包名

pip安装（conda没有的包）
pip install

conda remove 包名

conda search 报名

# 导出当前环境到yaml文件
conda env export > environment.yml

# 从yaml文件创建环境
conda env create -f environment.yml

# 导出依赖列表（简化版）
pip freeze > requirements.txt

# 从requirements.txt安装
pip install -r requirements.txt
```