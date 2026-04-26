#!/bin/bash
set -e

# 变量定义
IQN=${IQN:-iqn.2025-07.com.example:win10target}
BACKING_FILE=${BACKING_FILE:-/data/disks/win10.qcow2}
LUN_NAME=${LUN_NAME:-win10luns}

# 检查文件是否存在
if [ ! -f "$BACKING_FILE" ]; then
  echo "错误: 找不到 $BACKING_FILE"
  exit 1
fi

# 挂载 qcow2 为块设备（使用 qemu-nbd）
modprobe nbd max_part=8
qemu-nbd --connect=/dev/nbd0 "$BACKING_FILE"

# 等待 nbd0 准备好
sleep 2

# 配置 LIO (targetcli)
targetcli /backstores/block create $LUN_NAME /dev/nbd0
targetcli /iscsi create $IQN
targetcli /iscsi/$IQN/tpg1/luns create /backstores/block/$LUN_NAME
targetcli /iscsi/$IQN/tpg1/portals/0 set attribute listen=0.0.0.0
targetcli saveconfig

echo "iSCSI target 配置完成，正在监听 3260 端口，Target IQN: $IQN"
tail -f /dev/null
