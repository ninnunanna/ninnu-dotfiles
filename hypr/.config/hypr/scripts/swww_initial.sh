#!/usr/bin/bash
source $HOME/.config/hypr/configs/wallpaper.conf
swww-daemon &

# 生成格式匹配参数
find_args=()
for ext in "${EXTENSIONS[@]}"; do
    find_args+=(-iname "*.$ext" -o)
done
find_args=("${find_args[@]::${#find_args[@]}-1}")  # 移除最后一个 -o


while true; do
# 随机选择壁纸
  random_wallpaper=$(find "$WALLPAPER_DIR" -type f \( "${find_args[@]}" \) | shuf -n 1)

  if [[ -n $random_wallpaper ]]; then
      swww img "$random_wallpaper" --transition-type any
      sleep $INTERVAL
  else
      notify-send "壁纸错误" "未找到可用壁纸！"
      exit 1
    fi
done &

# 记录进程PID
echo $! > /tmp/swww_random.pid
