#!/bin/sh
# 让以 root 运行的 GTK 程序（例如通过 pkexec 启动的 GParted）也使用 Breeze-Dark。
#
# 原因：GParted 用 pkexec 以 root 身份启动，GTK 只会读取 root 自己的
# gsettings/dconf 和 /root/.config/gtk-3.0/settings.ini，而它们默认都是
# Adwaita（浅色）。
#
# 用法：
#   sudo ./scripts/root-gtk-theme.sh
#   sudo THEME=Breeze-Dark ICONS=breeze-dark FONT="Adwaita Sans 13" ./scripts/root-gtk-theme.sh
set -eu

target_home=${TARGET_HOME:-/root}
theme=${THEME:-Breeze-Dark}
icons=${ICONS:-breeze-dark}
font=${FONT:-Adwaita Sans 13}

if [ "$(id -u)" -ne 0 ]; then
	printf '需要 root 权限：sudo %s\n' "$0" >&2
	exit 1
fi
[ -d "$target_home" ] || { printf '目录不存在：%s\n' "$target_home" >&2; exit 1; }

export HOME="$target_home"
export XDG_CONFIG_HOME="$target_home/.config"

# dconf 写入需要 session bus；sudo 下一般没有，而且在用户 bus 上写会写到
# 用户的 dconf 里。所以总是在一个私有 bus 里执行（dconf-service 会读取
# 上面导出的 HOME，从而写进目标用户自己的 dconf）。
if [ -z "${_ROOT_GTK_INSIDE_BUS:-}" ]; then
	if command -v dbus-run-session >/dev/null 2>&1; then
		export _ROOT_GTK_INSIDE_BUS=1
		exec dbus-run-session -- "$0" "$@"
	fi
	printf '警告：没有 dbus-run-session，gsettings 可能写不进 %s\n' "$target_home" >&2
fi

# settings.ini：gtk-application-prefer-dark-theme 不会被 gsettings 覆盖，
# 需要在文件里显式打开。
for v in 3.0 4.0; do
	dir="$XDG_CONFIG_HOME/gtk-$v"
	install -d -m 700 "$dir"
	cat >"$dir/settings.ini" <<EOF
[Settings]
gtk-theme-name=$theme
gtk-icon-theme-name=$icons
gtk-font-name=$font
gtk-application-prefer-dark-theme=1
EOF
done

# gsettings/dconf：GTK3 的主题、图标、字体实际来自这里，它会覆盖
# settings.ini 中的同名项。
gsettings set org.gnome.desktop.interface gtk-theme "$theme"
gsettings set org.gnome.desktop.interface icon-theme "$icons"
gsettings set org.gnome.desktop.interface font-name "$font"
gsettings set org.gnome.desktop.interface color-scheme prefer-dark

got=$(gsettings get org.gnome.desktop.interface gtk-theme)
printf '完成：%s 的 GTK 主题 = %s（%s）\n' "$target_home" "$theme" "$got"
