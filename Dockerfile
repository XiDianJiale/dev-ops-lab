# 1. 选择一个基础镜像 (选择一个预装了Python的迷你Linux系统)
FROM python:3.11-slim

# 2. 在容器内创建一个工作目录
WORKDIR /app

# 3. 复制依赖文件到容器中
#    我们先只复制这个文件，是为了利用Docker的缓存机制。
#    如果requirements.txt没变，下面这步就不会重新执行，构建速度会快很多。
COPY requirements.txt .

# 4. 在容器内安装所有依赖
RUN pip install --no-cache-dir -r requirements.txt

# 5. 复制你项目中的所有其他文件到容器中
COPY . .


# 6. 容器启动时要执行的命令
#    使用 "0.0.0.0" 来让容器的端口可以从外部访问
CMD ["/usr/local/bin/uvicorn", "main:app", "--host", "0.0.0.0", "--port", "80"]