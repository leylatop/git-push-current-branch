#!/bin/bash

set -e # 出现错误时退出脚本

# 获取当前分支名称
BRANCH_NAME=$(git symbolic-ref --short HEAD)

# 若当前分支为master，则不允许提交
if [[ $BRANCH_NAME = "master" ]]; then
    echo "当前分支为master，不允许提交"
    exit 1
fi

# 处理命令行参数
case $1 in
  -f|--force)
    echo "强制提交"
    git push --set-upstream origin "$BRANCH_NAME" --force
    ;;
  *)
    # 推送分支并设置为默认
    git push --set-upstream origin "$BRANCH_NAME"
    ;;
esac
