FROM ubuntu:24.04

# 安装必要组件
RUN apt-get update && \
    apt-get install -y targetcli-fb qemu-utils mount kmod && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# 复制并授权入口脚本
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

VOLUME ["/data/disks"]
EXPOSE 3260

ENTRYPOINT ["/entrypoint.sh"]
