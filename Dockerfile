FROM docker.m.daocloud.io/library/node:22-slim

# 安装必要工具
RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    gcc \
    binutils \
    procps \
    patch \
    curl \
    wget \
    ca-certificates \
    openssh-server \
    && rm -rf /var/lib/apt/lists/*

# SSH 插件
COPY ssh_plugin/ /opt/ssh_plugin/
RUN sed -i 's/\r$//' /opt/ssh_plugin/*.sh \
    && chmod +x /opt/ssh_plugin/*.sh \
    && SSH_PASSWORD=password SSH_PORT=22 /opt/ssh_plugin/install_ssh.sh

# 设置工作目录
WORKDIR /app

# 复制项目代码
COPY repo/ /app/

# 安装 Node 依赖，只安装 package.json 中的依赖
RUN if [ -f package.json ]; then npm install --silent; fi

# 创建持久目录
RUN mkdir -p /installed-agent

# 暴露 SSH 端口
EXPOSE 22

# 入口脚本
ENTRYPOINT ["/opt/ssh_plugin/entrypoint.sh"]

# 默认命令
CMD ["npm", "test"]