#!/bin/bash
# 输出 Zero Ship 仓库的真实路径（本脚本位于 <仓库>/.agents/skills/zero-ship/scripts/，Skill 目录可能是符号链接）
cd -P "$(dirname "$0")" && cd ../../../.. && pwd -P
