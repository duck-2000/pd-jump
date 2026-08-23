#!/bin/bash
# =============================================================================
# pd-jump — PandaStack 通用跳板
# =============================================================================
# 使用方式：
#   在 profile 的 target.env 设置：
#     PD_BUILD_CMD: "git clone https://<token>@github.com/you/private-repo.git /tmp/app && bash /tmp/app/build.sh"
#
# 跳板本身是 public，PandaStack GitHub App 可直接 clone；
# 真正的私有仓库通过 PD_BUILD_CMD（env secret）clone，不在 repo 暴露凭据。
# =============================================================================
set -e

echo "[pd-jump] executing PD_BUILD_CMD..."
echo "[pd-jump] cmd: ${PD_BUILD_CMD:0:80}..."

if [ -z "$PD_BUILD_CMD" ]; then
  echo "[pd-jump] ERROR: PD_BUILD_CMD not set"
  exit 1
fi

eval "$PD_BUILD_CMD"

echo "[pd-jump] done"
