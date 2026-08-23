#!/bin/bash
# =============================================================================
# pd-jump — PandaStack 通用跳板
# =============================================================================
# （平台 env 不在构建期直接可用，但会被写入 /opt/pandastack/app.env；
#   PD_BUILD_CMD 用 base64 编码避免 shell 转义，构建脚本 source 后解码执行。）
#
# Profile 用法：
#   target.env:
#     PD_BUILD_CMD_B64: "<base64-of-clone-and-build-cmd>"
# =============================================================================
set -e

# 从平台注入的 app.env 中读取 env 变量
if [ -f /opt/pandastack/app.env ]; then
  set -a; source /opt/pandastack/app.env; set +a
fi

if [ -n "$PD_BUILD_CMD_B64" ]; then
  CMD=$(echo "$PD_BUILD_CMD_B64" | base64 -d 2>/dev/null)
  echo "[pd-jump] decoded PD_BUILD_CMD: ${CMD:0:80}..."
  eval "$CMD"
elif [ -n "$PD_BUILD_CMD" ]; then
  echo "[pd-jump] PD_BUILD_CMD: ${PD_BUILD_CMD:0:80}..."
  eval "$PD_BUILD_CMD"
else
  echo "[pd-jump] ERROR: PD_BUILD_CMD(_B64) not set"
  exit 1
fi

echo "[pd-jump] done"
