#!/usr/bin/env bash
# 杀死之前的随机进程
if [[ -f /tmp/swww_random.pid ]]; then
  kill -9 "$(cat /tmp/swww_random.pid)" 2>/dev/null
  rm /tmp/swww_random.pid
fi
