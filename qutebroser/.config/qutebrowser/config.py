# ~/.config/qutebrowser/config.py

# 自动加载配置（建议保持 False，手动管理）
config.load_autoconfig(False)

# Enable dark mode for all websites
config.set('colors.webpage.preferred_color_scheme', 'dark')
# 2. 针对 bilibili 及其所有子域名，强制禁用暗色模式
config.set('colors.webpage.darkmode.enabled', False, '*://*.bilibili.com/*')
# 1. 全局启用内置暗色模式（默认）
config.set('colors.webpage.darkmode.enabled', True)

c.url.searchengines = {
        "DEFAULT": "https://bing.com/?q={}"
        }

# 默认首页 / 启动页面
c.url.default_page = 'https://archlinux.org/'
c.url.start_pages = ['https://archlinux.org/']

c.editor.command = ["foot", "nivm", "{file}", "-c", "normal {line}G{column0}l"]

# 将 j 键绑定为向下滚动 200 像素
config.bind("j", "scroll-px 0 200")
# 将 k 键绑定为向上滚动 200 像素
config.bind("k", "scroll-px 0 -200")

# c.content.javascript.enabled = False

# 网站用 JS 读写剪贴板时不再弹「Allow xxx to read and write your clipboard?」
# access = 允许读写剪贴板（不允许 JS 自行粘贴，要更宽松用 'access-paste'）
# 若只想对个别站点放行，删掉这行并改为按域名设置，例如：
#   config.set('content.javascript.clipboard', 'access', '*://chat.deepseek.com/*')
c.content.javascript.clipboard = 'access'

# 1. 标签页位置：靠左
c.tabs.position = 'left'

# 2. 标签页宽度（可根据喜好调整，例如 200px）
c.tabs.width = 150

# 3. 始终显示标签栏
c.tabs.show = 'always'

c.zoom.default = 133
c.fonts.default_size = '16pt'

# c.blocking.enable = True

config.set('tabs.padding', {'top': 2, 'bottom': 2, 'left': 0, 'right': 0})
# 普通标签页的标题格式
config.set('tabs.title.format', '{current_title}')
# 固定标签页的标题格式
config.set('tabs.title.format_pinned', '{index}')


# 4. 颜色配置：全部设为黑色，选中标签反色高亮（白底黑字）

# 标签栏背景
c.colors.tabs.bar.bg = 'black'

# 未选中标签（奇数/偶数）：黑底白字（文字与背景同色，视觉上隐藏）
c.colors.tabs.odd.bg = 'black'
c.colors.tabs.odd.fg = 'white'
c.colors.tabs.even.bg = 'black'
c.colors.tabs.even.fg = 'white'

# 选中标签（奇数/偶数）：白底黑字（反色高亮）
c.colors.tabs.selected.odd.bg = 'white'
c.colors.tabs.selected.odd.fg = 'black'
c.colors.tabs.selected.even.bg = 'white'
c.colors.tabs.selected.even.fg = 'black'

# 固定标签颜色保持一致
c.colors.tabs.pinned.odd.bg = 'black'
c.colors.tabs.pinned.odd.fg = 'white'
c.colors.tabs.pinned.even.bg = 'black'
c.colors.tabs.pinned.even.fg = 'white'
c.colors.tabs.pinned.selected.odd.bg = 'white'
c.colors.tabs.pinned.selected.odd.fg = 'black'
c.colors.tabs.pinned.selected.even.bg = 'white'
c.colors.tabs.pinned.selected.even.fg = 'black'

# 标签指示器颜色（加载进度条等）设为黑色，与背景融合
c.colors.tabs.indicator.start = 'black'
c.colors.tabs.indicator.stop = 'black'
c.colors.tabs.indicator.error = 'red'

# 设置用户样式表，将其指向你的 style.css 文件
config.set('content.user_stylesheets', '~/.config/qutebrowser/style.css')
