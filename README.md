# QuickMD 简体中文版

一款面向中文阅读的原生 macOS 文档阅读器。用它浏览带有表格和公式的 Markdown，也可以直接打开 TXT，按原样阅读笔记、访谈记录和书稿。

**[下载 Apple Silicon 版 DMG](https://github.com/truelinzifeng/QuickMD/releases/download/v1.17.0-zh.1/QuickMD-1.17.0-zh.1-arm64.dmg)**　·　[版本说明与校验值](https://github.com/truelinzifeng/QuickMD/releases/tag/v1.17.0-zh.1)　·　macOS 13 或更高版本

![QuickMD 实机截图，左侧为章节目录，右侧为包含表格的中文 Markdown 笔记](docs/screenshots/markdown.png)

## 把空间留给正文

本项目基于 Bartosz Sroczyński（Falami.Studio）的 [QuickMD v1.17.0](https://github.com/b451c/quickmd/tree/v1.17.0) 独立维护。中文分支保留了原版的 Markdown 排版与快捷键，将菜单、设置、工具提示和导出对话框译为简体中文。

文稿和目录开关放在窗口左上角，刷新、编辑和复制集中在右上角。深灰文稿栏、浅灰目录和暖白纸面区分了文件、章节与正文。两栏都可按需收起，移除底部推广横幅后，正文可以一直延伸到窗口底部。

## 两种阅读方式

**Markdown** 按标题生成目录，单击章节即可跳转。表格、代码块与数学公式沿用原版渲染方式，适合阅读技术文档和课程笔记。

**TXT** 按原文显示空格、缩进和换行。行首的 `#`、成对的星号和方括号都会保留，长行随窗口宽度自动折行，目录自动隐藏。支持 UTF-8、带字节序标记的 UTF-16，以及 GB18030 和常见 GBK 中文文本。

![QuickMD 实机截图，TXT 随记保留了段首缩进、时间记录和原始标记](docs/screenshots/text.png)

两种格式都可以通过 Finder 的“打开方式”、文件菜单、拖放或文件夹侧栏打开。阅读时可以调整字体、字号和行距，缩放页面、搜索文字、复制、刷新或编辑文稿。需要分享或归档时，可直接打印或导出为可选择文字的 PDF。

## 安装

1. 下载并打开 DMG，将 QuickMD 拖入“应用程序”文件夹。本发行包适用于搭载 Apple 芯片的 Mac。
2. 如果已经安装官方版，请先退出并备份。两个版本使用相同的应用名称和标识符，替换后会沿用原有设置。
3. 本包采用本地临时签名，未经 Apple 公证。如果 macOS 阻止首次打开，请先核对发布页的 SHA-256，确认信任来源后，再到“系统设置 → 隐私与安全性”选择“仍要打开”。

如需双击打开文稿，在 Finder 中选中一个文件，按 ⌘I，在“打开方式”中选择 QuickMD，再点“全部更改”。Markdown 和 TXT 可分别设置。

## 来源与许可

中文发行版 **1.17.0-zh.1** 由 [truelinzifeng](https://github.com/truelinzifeng/QuickMD) 维护，应用内沿用上游版本号 1.17.0。官方版本请访问 [b451c/quickmd](https://github.com/b451c/quickmd)。

原作 © 2026 Bartosz Sroczyński (Falami.Studio)。本项目沿用 [MIT 许可证](LICENSE)，再分发时请保留版权声明及许可全文。第三方组件及字体遵循各自许可，详见[致谢与许可说明](QuickMD/QuickMD/Resources/Acknowledgements.md)。
