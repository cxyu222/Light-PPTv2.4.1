# 轻PPT 2.4.1 · 轻量演示文稿编辑器

> 本文件是发布包内的说明；LightPPT.exe、LightPPT-Setup-2.4.1.exe、示例文件与截图都在本目录。源码、构建脚本和测试请使用项目源码仓库或源码压缩包；项目根目录 README.md 为源码仓库版。

![轻PPT 主界面](docs/screenshot-main.png)

作者：cxyu222 · 项目地址：<https://github.com/cxyu222/LIGHT-PPT.git>

**轻PPT** 是一个原生 Windows 桌面 PPT 编辑器：便携版是单文件 EXE，体积约 535 KB，支持打开和保存标准 `.pptx` 文件。2.0 版本加入了**进入 / 强调 / 退出动画、页面特效（满屏烟花、彩纸雨）、视频与音频、可编辑图表**；**2.1 版本把对象动画、页面特效和音视频写入 PowerPoint / WPS 原生可播放结构；2.2 版本加入 WPS / PowerPoint 原生动画、页面切换、动作路径和媒体的反向导入，并在 WPS 重新保存后恢复轻PPT自己的图表、页面特效与动画数据；2.3 版本加入模板中心；2.4 版本加入简体中文 / English 双语界面与 Windows 安装包；2.4.1 版本让安装程序自动检测并安装 .NET Framework 4.8**。本次 2.4.1 增强版加入 **Windows 7 / 8.1 兼容、39 种分类形状库、任意角度对象旋转、复杂动画与延迟 / 重复、文字效果与艺术字，以及公式 / OLE / 3D 兼容，并加入 DeepSeek API 驱动的 AI 帮我做 PPT（自带 API Key，无需服务器）**；同时保留 **关于 / 更新入口、带步数提示的撤销 / 重做、WPS 图片背景导入、旧版 `.ppt` 自动兼容转换、组合对象展开、SmartArt 还原和原生图表导入**。

## 下载与安装

- 安装包（推荐）：[`LightPPT-Setup-2.4.1.exe`](LightPPT-Setup-2.4.1.exe)
- 便携版：[`LightPPT.exe`](LightPPT.exe)
- 系统要求：Windows 7 SP1 / 8.1 / 10 / 11（x86 或 x64），.NET Framework 4.8。Windows 10 1903+ 和 Windows 11 通常已自带；Windows 7 SP1 / 8.1 需要安装 .NET 4.8，Windows 7 还需要 SP1 和 SHA-2 支持更新。安装包检测到缺失时会自动下载并安装；如自动安装失败，按提示从 Microsoft 手动安装。
- 安装版：双击安装包，安装到当前用户的 `%LOCALAPPDATA%\Programs\LightPPT`，不需要管理员权限；可以选择中文 / English、是否创建桌面 / 开始菜单快捷方式。若系统缺少 .NET Framework 4.8，安装器会自动联网下载并安装（可能需要管理员权限确认）。安装完成后可从 Windows“设置 → 应用”或开始菜单中的“卸载轻PPT / Uninstall LightPPT”卸载。安装目录只比便携版多一个用于卸载的 `Uninstall.exe`。
- 便携版：单文件运行，不需要安装，不附带 DLL，也不需要联网。
- 运行：双击 `LightPPT.exe`；也可以把 `.pptx`、图片、视频或音频拖进窗口；或在命令行执行 `LightPPT.exe "文件.pptx"`。
- 语言：安装时可以选中文 / English；便携版默认跟随 Windows 显示语言，运行后可在顶部工具栏的语言下拉框中切换。首次切换会保存当前文稿并自动重启轻PPT。

### 关于、更新与撤销

- 顶部工具栏右侧有“更新”和“关于”按钮。“更新”按钮会用默认浏览器打开 <https://github.com/cxyu222/LIGHT-PPT.git>；如果默认浏览器打开失败，会显示包含项目地址的提示。
- “关于”窗口显示当前版本、作者 **cxyu222**、项目地址，并提供同样的“更新”按钮。
- 顶部“撤销 / 重做”按钮，以及 `Ctrl+Z` / `Ctrl+Y` / `Ctrl+Shift+Z` 快捷键，最多保留 100 步历史；鼠标停留在按钮上会显示当前可撤销 / 重做的步数。文本、形状、属性、动画、页面和媒体等编辑都会进入撤销栈。
- “更新”按钮只打开项目页面，不会在后台自动下载或安装新版本。

![轻PPT 关于窗口](docs/screenshot-about.png)

### AI 帮我做 PPT（DeepSeek）

- 顶部工具栏“AI/对象”菜单 → “AI 帮我做 PPT（DeepSeek）”，打开独立的 AI 工作台。
- **自带 Key、无需服务器**：用户填写自己的 DeepSeek API Key；Key 用 Windows DPAPI 加密保存到本机，不写入 `.pptx`、不写入 `settings.ini`，也不会上传到 LightPPT 服务器（程序没有服务器）。
- 目前只接入 DeepSeek API，暂不提供其他模型厂商或自定义 Base URL 的设置；支持 DeepSeek Flash（推荐）和 DeepSeek V4 Pro，提供“深度思考”开关；默认关闭思考以缩短等待时间。
- 流程：填写需求 → 选择页数、视觉风格、是否允许图表 → 生成可编辑大纲 → 确认后生成正文 → 预览每一页 → 可单独重写某一页 → 应用到新文稿或插入当前文稿。
- 生成的页面由轻PPT原生文本、形状和图表构成，复用模板中心的 6 套视觉风格；保存后仍可在轻PPT / WPS / PowerPoint 编辑。单页图表使用现有原生柱形 / 条形 / 折线 / 饼图。
- AI 只生成文案和图表，不生成图片、表格、公式或 OLE；不会自动读取或上传当前文稿。
- 网络、Key 无效、余额不足、限流、超时、输出截断或 JSON 无效时会提示，当前文稿不受影响。
- 需要联网和有效的 DeepSeek 账户；可在 DeepSeek 平台创建 API Key。模型、接口和计费以 DeepSeek 当前提供的为准。
- 生成内容可能有误，请核对事实、数字和来源后再使用。
- 插入当前文稿支持撤销；应用为新文稿按新建文档处理，会先提示保存当前更改。

![AI 工作台](docs/screenshot-ai.png)

### WPS 与旧版 PowerPoint 兼容

- 打开对话框和拖放支持 `.pptx`、`.pptm`、`.ppsx`、`.ppsm`、`.pps`、`.potx`、`.potm`、`.ppt`、`.pot`、`.dps`、`.dpt`、`.wpp` 等演示文稿格式。
- `.pptm` / `.ppsx` / `.potx` 等 OOXML 文件直接读取；旧版 `.ppt` / `.pps` / `.pot` 以及 WPS 常见 `.dps` / `.dpt` / `.wpp` 自动调用本机 WPS Office（或 Microsoft PowerPoint）的 COM 接口转换为临时 `.pptx` 后打开，不修改原文件。
- 标准 `.pptx` 读取失败、幻灯片关系损坏或部分页面无法解析时，会再尝试用 WPS / PowerPoint 转换；WPS 可修复部分截断或损坏的文件。转换不成功时才显示包含直接读取和兼容转换原因的错误提示。
- 兼容转换得到的内容会作为**未保存的 `.pptx` 副本**打开：标题显示来源文件，保存/另存为时默认使用同名 `.pptx`，不会覆盖原来的 `.ppt`、`.pps`、`.dps` 或 `.dpt`。
- 支持 WPS / PowerPoint 的**幻灯片、版式和母版图片背景**：背景图会显示在编辑画布、缩略图和放映中，保存时写回标准 `p:bg/a:blipFill`；修改背景颜色或点击“移除背景图片”会替换 / 移除图片。
- 对大小写不一致的 ZIP 部件名、缺少 `p:sldIdLst` 的页面关系、单页 XML 异常做了容错：可读取的页面仍会打开，异常页跳过并在“部分内容已简化”中列出。
- 旧版 `.ppt` 和 WPS 私有格式需要本机安装 WPS 或 Microsoft PowerPoint；没有转换器时需要先用它们另存为 `.pptx`。加密或受 IRM 保护的文件需要先在 WPS / PowerPoint 中输入密码并另存为未加密的 `.pptx`。
- `.pptm` 中的宏不会执行，也不会在保存为 `.pptx` 时保留。

### 组合对象、SmartArt 与嵌入图表

- **组合对象**：递归展开嵌套组合，按每一级 `grpSpPr/a:xfrm` 的 `off` / `ext` / `chOff` / `chExt` 做缩放、偏移、翻转和旋转；组内文本、图片、线条、图表和 SmartArt 都继续作为独立对象导入。原生动画如果目标指向组合，会展开到组合内的每个子对象，而不是整组丢失。
- **SmartArt**：优先读取包内的 `diagramDrawing` 矢量绘图，把节点、文本、填充和位置还原为可编辑形状；如果 SmartArt 使用图片或当前形状库未覆盖的复杂几何图形，则通过 WPS / PowerPoint 导出为该 SmartArt 的静态图片，保留外观。没有绘图部件且没有 WPS / PowerPoint 时，会退化为可编辑文本。
- **嵌入图表**：直接读取 PowerPoint 图表的 `chartN.xml`，导入图表标题、分类、系列名称和数值；柱形图、条形图、折线图、饼图（以及对应的 3D 变体）会作为可编辑的原生图表元素打开。面积图、雷达图、散点图、气泡图等当前图表编辑器未覆盖的类型，在 WPS / PowerPoint 可用时作为静态图片导入；否则按最接近的原生图表类型近似显示并给出提示。
- **表格、OLE 和其他嵌入对象**：在 WPS / PowerPoint 可用时导出为静态图片，保留表格、OLE、WordArt、3D 或嵌入对象的显示内容；没有 Office 转换器时仍会跳过并提示。
- 静态图片回退需要本机安装 WPS 或 Microsoft PowerPoint；程序会以只读方式短暂启动自动化实例，只导出目标对象，不修改原演示文稿。转换失败不会导致整份文件打不开。
- 这些回退会让“组合对象 / SmartArt / 图表 / 表格 / OLE / 复杂 3D / 复杂文字效果”在文件打开时不再直接消失，并会在“部分内容已简化”中说明哪些对象变成了不可编辑的静态图片。

### SmartScreen 提示说明

如果出现：

> Windows 已保护你的电脑  
> Microsoft Defender SmartScreen 阻止了无法识别的应用启动。运行此应用可能会导致你的电脑存在风险。

这是**未签名程序**或文件带有“来自 Internet”标记时 Windows 给出的常规提示。本版本没有使用受信任的代码签名证书，所以无法从源头让所有电脑都不再显示该提示。

可以这样安全继续：

1. 先把压缩包完整解压到一个文件夹。
2. 右键 `LightPPT.exe` → **属性** → 勾选底部的**解除锁定** → 确定。
3. 双击运行。如果仍出现 SmartScreen，点击**更多信息 → 仍要运行**。

安装包 `LightPPT-Setup-2.4.1.exe` 同样未签名。如果是从浏览器直接下载的安装包，先右键安装包 → **属性** → 勾选**解除锁定** → 确定，再双击；如果安装包在发布压缩包内，先整体解压到普通文件夹再处理。

也可以直接双击随包的 `解除锁定并启动.cmd`，它会尝试移除本目录文件的 Internet 锁定标记后启动便携版 `LightPPT.exe`。**不要**为了运行本程序关闭 Windows 安全中心或整个 SmartScreen；不建议在无法确认文件来源的情况下继续。详细说明见 `dist/解除SmartScreen提示.txt`。

> 真正让所有用户都看不到提示需要购买并使用受信任的代码签名证书。当前发布包未签名，随包的 `SHA256.txt` 可用于核对文件内容。

若提示中没有“仍要运行”按钮，可能是系统启用了“智能应用控制（Smart App Control）”或受单位策略管理，需要到 Windows 安全中心或管理员处处理。

![轻PPT 全屏烟花特效](docs/screenshot-fireworks.png)

## 2.4 新功能：中英双语与安装包

### 双语界面

- 顶部工具栏新增语言下拉框，可在“简体中文”和“English”之间切换。安装包内也可以选择语言。
- 语言优先使用安装时或上一次在轻PPT中保存的选择；没有设置时跟随 Windows 显示语言：中文系统使用简体中文，其他系统使用 English。
- 设置保存在 `%LOCALAPPDATA%\LightPPT\settings.ini` 中，格式为 `language=zh-CN` 或 `language=en-US`。
- 切换语言前会提示需要重新启动轻PPT；当前文稿如果有未保存修改，会先保存（必要时弹出另存为），然后保存语言设置、自动重启并重新打开当前文件。
- 英文翻译覆盖主界面、属性 / 动画面板、模板中心、图表编辑器、媒体预览、放映提示、文件对话框标题 / 过滤器和错误提示。界面文案翻译表位于源码的 `assets/lang-en.tsv`，共 386 条中文源文案；Windows 文件对话框自身的按钮仍由系统语言决定。
- 中文是源语言；新增界面文案时只需在代码中用 `L.T("中文文案")` 包裹，并在英文表中补充对应翻译。已经确认要固定英文的地方可以使用 `L.T("中文", "English")`。

### Windows 安装包

- 新增 `LightPPT-Setup-2.4.1.exe`，采用自定义 WPF 安装程序（不依赖 Inno Setup、NSIS 或 WiX）。
- 安装到当前用户：默认 `%LOCALAPPDATA%\Programs\LightPPT`，不需要管理员权限；也可以修改安装位置。
- 安装器界面支持简体中文 / English，安装器会优先显示已保存的应用语言。
- 可选创建桌面快捷方式和开始菜单快捷方式；开始菜单中同时提供“卸载轻PPT / Uninstall LightPPT”。
- 写入当前用户的 Windows“应用和功能”卸载项，包含版本、安装位置、静默卸载命令和语言信息。
- 安装后只需 `LightPPT.exe` 和 `Uninstall.exe` 即可运行 / 卸载；`Uninstall.exe` 是安装器的副本，包含完整的卸载逻辑。
- 卸载会移除程序、桌面 / 开始菜单快捷方式和卸载注册表项；`%LOCALAPPDATA%\LightPPT` 下的用户语言设置会保留，方便下次安装继续使用。
- 安装包同样没有数字签名，首次运行可能需要按 SmartScreen 提示解除锁定或选择“更多信息 → 仍要运行”。

## 2.4.1 安装器更新：自动检测并安装 .NET Framework 4.8

- 安装程序启动时会检测 `.NET Framework 4.8`（同时识别 4.8.1 及更高版本），并在界面底部显示检测结果。
- 点击“安装”时，如果检测到缺少 .NET Framework 4.8，会自动从 Microsoft 官方下载 `.NET Framework 4.8 Web 安装程序`并静默运行，随后继续安装轻PPT；无需用户手动打开浏览器。
- 下载和安装 .NET 需要联网；安装 .NET 可能需要管理员权限，Windows 会弹出 UAC 确认。下载或安装失败时会显示错误和 Microsoft 官方手动下载地址，安装不会继续。
- 如果 .NET 安装完成但要求重启电脑，安装器仍会完成轻PPT文件复制，但会禁用“启动轻PPT”选项并提示重启电脑，避免在 .NET 4.8 生效前直接启动。
- 安装包会对检测结果、.NET 安装进度、启动状态和重启提示进行中英文显示。
- `--silent` 静默安装同样会自动检测并安装；如果缺少 .NET，建议用管理员身份运行静默安装。
- 安装器自身是 .NET Framework 4.x 程序，因此系统上完全没有 .NET Framework 4.x 时，安装器无法启动；Windows 10 / 11 通常自带 .NET Framework 4.x，Windows 7 SP1 / 8.1 需要先具备 .NET Framework 4.x（通常已随系统更新安装），或直接安装 .NET Framework 4.8。
- 手动下载地址：`https://dotnet.microsoft.com/download/dotnet-framework/net48`。

## 2.4.1 增强：老系统与 WPS 兼容、更多动画、分类形状库与菜单优化

### 老系统与低分辨率适配

- 应用清单加入 Windows 7 兼容声明；程序为 AnyCPU，可在 32 位和 64 位 Windows 上运行。
- 主窗口最小尺寸调整为 900 × 500，启动时根据工作区大小自动选择初始尺寸。窗口窄于 1200 px 时顶部栏自动隐藏品牌文字、缩短文件名，工具栏隐藏右侧提示，给画布留出空间；“更新”和“关于”固定在工具栏右侧，在最小窗口下仍然可用。
- 安装器窗口高度根据当前工作区自动缩小，内容区域可滚动，避免在 768/600 高度或 125% 缩放的屏幕上把“安装”按钮挤出屏幕。
- 在老显卡、远程桌面或 WPF 软件渲染环境（Render Tiers 0/1）中自动关闭投影阴影，减少界面卡顿；画布、形状、图表和放映不受影响。
- 安装目录无写入权限、安装文件被占用等情况会显示明确的路径和中文处理建议，并写入安装日志；访问被拒绝时不再只显示底层的“对路径……的访问被拒绝”。安装日志位于 `%TEMP%\LightPPT-Setup.log`。
- 支持的最低系统为 Windows 7 SP1；Windows XP / Vista 不支持。Windows 7 / 8.1 需要 .NET Framework 4.8，Windows 7 请先完成 SP1 与 SHA-2 支持更新；若安装器自动下载 .NET 失败，可按提示从 Microsoft 手动安装。

### 分类形状库

顶部工具栏原来并排的 5 个形状按钮整合为一个带下拉画廊的“形状”按钮。画廊按类别展示 **39 种形状**：

- 基本形状：矩形、圆角矩形、椭圆、三角形、直线、菱形、平行四边形、梯形、五边形、六边形、八边形、加号。
- 箭头：右箭头、左箭头、上箭头、下箭头。
- 装饰：五角星、心形、云形、闪电、月牙。
- 更多预设：六角星、八角星、V 形、圆环、立方体、圆柱、框架、斜角、圆角标注、流程步骤、流程判断、流程终止、流程数据、流程连接点、流程准备、流程文档、预定义流程、离页连接。

新形状全部是可编辑的矢量对象，可以改填充、描边、文字、位置和大小，也可以添加动画、保存为原生 OOXML 预设形状并在 WPS / PowerPoint 中打开。工具栏按钮数量减少，菜单更整洁，新增形状不再挤占顶部空间。

![分类形状库](docs/screenshot-shapes.png)

### 更多对象动画

在原有动画基础上累计新增 **14 种对象动画**，对象动画列表现在共有 26 项：

- 进入：**擦除进入、劈裂进入、盒状进入、圆形进入、菱形进入、溶解进入、浮入**。
- 强调：**摇摆（强调）、放大缩小、闪烁、弹跳**。
- 退出：**擦除退出、溶解退出、浮出**。
- 原有动画继续保留：出现、淡入、四方向飞入、放大进入、脉冲、旋转、淡出、缩小退出、动作路径。

新动画会按对应的 PowerPoint / WPS 原生预设 ID 和滤镜导出，并可从原生文件反向导入。轻PPT本地放映时，擦除 / 劈裂 / 盒状 / 圆形 / 菱形使用裁剪揭示，摇摆使用旋转，溶解使用淡入 / 淡出近似，浮入 / 浮出 / 放大缩小 / 闪烁 / 弹跳使用对应的位移、缩放和透明度动画；PowerPoint / WPS 中使用原生滤镜或近似预设。所有动画都支持“单击时 / 与上一动画同时 / 上一动画之后”、100–60000 毫秒时长、0–60000 毫秒延迟和 1–10 次重复，新建、删除、移动动画都会进入撤销栈。

### 旋转、文字效果与公式 / OLE

- 所有对象支持任意角度旋转，可在属性面板输入角度；输入负值会自动换算到等价的正角度。对象旋转会随 `.pptx` 保存和读取，图片、图表、SmartArt 和组合对象同样支持。
- 组合对象仍会递归展开为独立对象；组合级旋转会拆解到子对象，组内的缩放、偏移、翻转和动画一起保留。
- 文本对象和形状文字支持无效果、描边、阴影、发光、渐变、倒影、3D 和艺术字预设，可在文字属性中切换；基础效果会写成原生文本描边 / 填充 / 效果。
- WPS / PowerPoint 的 WordArt 样式和基础文字效果会读取为原生文字效果；带场景 3D、形状扭曲或复杂 3D 的文本 / 形状会由 WPS / PowerPoint 导出为可移动、旋转的静态图片。
- 公式 / OLE：OLE 公式对象和带 `m:oMath` / `m:oMathPara` 的公式会由 WPS / PowerPoint 导出为静态图片；纯文本公式仍按文本读取。“公式/对象”菜单可以插入静态公式图片和 OLE 静态预览图片，它们可移动、旋转、缩放和添加动画，但内部结构不可编辑，OLE 原始数据不会写入 `.pptx`。

## 2.3 模板中心

- 顶部工具栏新增“模板”按钮，打开模板中心。
- 内置 6 套主题：商务蓝、深色科技、极简留白、教育课堂、学术答辩、创意橙。
- 每套主题生成 5 张可编辑幻灯片：封面、目录、章节页、内容页、结束页。
- 模板不是图片，而是由文本框、矩形、圆角矩形和椭圆等独立对象组成，应用后可在轻PPT中逐项修改。
- 选择模板时会先完成当前编辑并询问是否保存；应用后沿用“新建演示文稿”的流程替换当前内容。模板应用后会标记为未保存的新文稿，关闭或切换语言时会提示保存。
- 模板中心提供主题列表和 5 页缩略预览，便于选择版式风格。

## 2.1 / 2.2 兼容性进展

### 2.1 已实现：轻PPT → PowerPoint / WPS 原生播放

- **原生媒体**：音视频以标准媒体对象嵌入（`a:videoFile` / `a:audioFile`、`p14:media`、媒体关系），并写入 `p:timing` 媒体节点。PowerPoint / WPS 打开后可播放；自动播放、循环播放也写入原生计时。
- **原生对象动画**：出现、淡入、四方向飞入、放大进入、擦除 / 劈裂 / 盒状 / 圆形 / 菱形 / 溶解进入、脉冲、旋转、摇摆、淡出、缩小、擦除退出、溶解退出会导出为标准 `p:timing` 时间线；“单击时 / 与上一动画同时 / 上一动画之后”映射为原生触发分组，可在 PowerPoint / WPS 中播放。
- **原生页面特效**：PowerPoint / WPS 没有内置的“满屏烟花 / 彩纸雨”粒子预设，轻PPT 会生成 `LPPFX ...` 原生辅助形状和标准进入 / 退出时间线，用近似方式实现页面特效。辅助形状在 PowerPoint / WPS 编辑视图可见，在轻PPT中重新打开时会自动忽略。
- **仍然保留的数据**：轻PPT 的动画、图表和媒体编辑数据继续保存在自定义扩展区；用轻PPT再次打开可继续编辑，并重新生成原生节点。

### 2.2 新增：PowerPoint / WPS → 轻PPT 反向导入与往返恢复

- **原生对象动画导入**：打开 WPS / PowerPoint 保存的 `.pptx` 时，读取标准 `<p:timing>` 主序列，支持出现、淡入、四方向飞入、缩放 / 淡化式缩放、擦除 / 劈裂 / 盒状 / 圆形 / 菱形 / 溶解进入、脉冲、旋转、摇摆、淡出、缩小、擦除退出、溶解退出，以及原生动作路径；触发方式从 `clickEffect` / `withEffect` / `afterEffect` 读取。WPS 常生成的“整个对象 + 文本范围”重复动画会按同一目标与预设去重。
- **三种触发方式**：单击时、与上一动画同时、上一动画之后。放映调度按原生语义分组：与上一动画同时的动画并发播放，上一动画之后的动画在上一组结束后自动开始。
- **页面切换**：读取直接写在页面内、或包在 `mc:AlternateContent` 中的 `p:transition`；支持淡入、推入、擦除、覆盖、揭开、分割、缩放、溶解、切出等常见切换和方向 / 速度。轻PPT 中可设置并播放，保存时写回原生切换；未知切换保留原始 XML，播放时以淡入近似。
- **动作路径**：保留并播放原生 `<p:animMotion>` 路径数据（M / L / C / Z 命令，含相对坐标），保存时可原样写回。动画页签也提供“动作路径（向右）”作为快速插入。
- **原生媒体导入**：WPS / PowerPoint 保存后即使重新编号媒体关系，也能从媒体形状标记和 `p:timing` 恢复视频 / 音频、封面、自动播放与循环设置。
- **WPS 往返恢复**：轻PPT 的自定义编辑数据除了写入每页 `p:extLst`，还镜像写入包级 custom XML 部件。实测 WPS 12.1 重新保存会删除页内 `p:extLst`，但会保留 customXml（可能重命名文件），重新用轻PPT打开时仍能恢复图表数据、页面特效、媒体元数据和动画编辑数据。
- **边界**：组合动画会映射到组内子对象；延迟和重复已写入原生时间线。按指定对象触发、文本范围动画仍未完整还原；未识别的进入 / 退出 / 强调效果会按类别以淡入 / 淡出 / 脉冲或近似预设播放。图表在 PowerPoint / WPS 中仍是静态图片；原生媒体播放仍取决于目标机器的系统和解码器。

> 构建机没有安装 Microsoft PowerPoint；PowerPoint 侧按标准 OOXML 结构验证。WPS Office 12.1 已通过 COM 读取媒体形状、动画与切换，并完成“WPS 保存 → 轻PPT重新打开”的往返测试。

## 核心功能

### 动画

- 右侧**动画**页签，可给选中的对象插入进入、强调、退出动画。
- 支持 26 项对象动画：出现、淡入、飞入（从左 / 右 / 上 / 下）、放大进入、擦除 / 劈裂 / 盒状 / 圆形 / 菱形 / 溶解进入、浮入、脉冲、旋转、摇摆、放大缩小、闪烁、弹跳、淡出、缩小、擦除退出、溶解退出、浮出、动作路径（向右）。
- 每条动画可选择**单击时**、**与上一动画同时**或**上一动画之后**触发，并设置 100–60000 毫秒的时长、0–60000 毫秒的延迟和 1–10 次重复。
- 打开 WPS / PowerPoint 保存的文件时，会自动读取其中的原生对象动画、动作路径和触发方式；支持的常见效果会变成可播放的动画条目。
- 动画顺序列表支持上移、下移、删除；显示动画目标、效果、触发方式、延迟和重复次数。
- 点击“▶ 预览本页动画”可直接从当前页进入放映并检查动画效果。
- 放映时按触发方式播放；本页动画播完后再次单击翻到下一页。

### 页面切换

- 不选中对象时，在右侧页面设置中可设置“页面切换”和速度（快 / 中 / 慢）。
- 支持：淡入、淡出（黑场）、推入（四方向）、擦除（四方向）、覆盖（四方向）、揭开（四方向）、分割（横向 / 纵向）、缩放、溶解、切出等常见效果。
- 切换期间点击不会提前触发动画；切换完成后才开始本页自动动画和媒体。
- WPS / PowerPoint 原生切换会被读取并显示；保存时写回原生切换。无法识别的效果会保留其原始 XML，播放时以淡入近似。

### 全屏特效

- 页面特效：**满屏烟花**、**彩纸雨**。
- 可与对象动画混合排序，选择单击触发或自动触发，设置持续时间。
- 轻PPT内使用实时粒子层覆盖整屏，不会修改原幻灯片内容；保存时还会生成 PowerPoint / WPS 原生近似动画。
- 页面特效可在轻PPT内播放，也会导出为 PowerPoint / WPS 原生辅助形状动画。辅助形状在编辑视图中可见，轻PPT再次打开时会自动忽略。

### 视频与音频

- 顶部工具栏“视频”“音频”按钮，或直接把媒体文件拖进窗口。
- 视频：MP4 / WMV / AVI / MOV / M4V；音频：MP3 / WAV / WMA / M4A / AAC。
- 媒体文件会嵌入 `.pptx`，并自动生成一张封面图。选中对象后可在属性面板中“预览播放”“更换媒体”。
- 可设置**自动播放**和**循环播放**。双击媒体对象可打开预览播放器。
- 放映时点击媒体区域可播放 / 暂停，点击其他区域继续推进动画。媒体文件会按需写入当前用户的临时缓存目录供 WPF 播放。
- 播放依赖 Windows 的 Media Foundation / 已安装解码器与音频设备；缺少解码器或音频设备时会在界面中给出“无法播放”提示，不会导致程序崩溃。

> 兼容性：轻PPT 会把媒体字节和播放元数据写入自定义扩展区，并同时写出标准媒体对象、媒体关系和封面图片。PowerPoint / WPS 打开后可播放嵌入媒体，自动播放 / 循环设置也会写入原生计时。实际能否解码取决于目标机器的系统和已安装解码器。

### 图表

- 顶部工具栏“图表”按钮，支持**柱状图、条形图、折线图、饼图**。
- 图表编辑器使用类似 CSV 的数据表：第一行是系列名称，第一列是类别名称，数值列可用 Tab 或逗号分隔。
- 图表可设置标题、类型和数据；双击图表或点击属性面板中的“编辑图表数据…”可再次编辑。
- 饼图只使用第一个系列的数据，其余系列会被忽略。
- 图表由程序直接绘制，编辑、缩略图、放映和导出预览使用同一套渲染逻辑。
- 保存到 `.pptx` 时会额外生成一张静态图表图片；PowerPoint / WPS 看到的是图片，轻PPT再次打开时恢复为可编辑图表。

![轻PPT 图表编辑器](docs/screenshot-chart-editor.png)

### 原有编辑能力

- 添加文本、矩形、圆角矩形、椭圆、三角形、直线和图片。
- 单击画布快速插入，或按住拖拽绘制任意大小；直线可以任意方向绘制。
- 选择、移动、拖动 8 个控制点缩放；可用属性面板输入精确的 X / Y / W / H 和旋转角度。对象支持任意角度旋转，选框和控制点会随对象旋转，拖动缩放时保持当前旋转方向。
- 双击文本或形状进入文字编辑；文本框和形状标签均可直接修改。
- 文字格式：字体、字号、加粗、斜体、下划线、文字颜色、水平对齐、垂直对齐；支持无效果、描边、阴影、发光、渐变、倒影、3D 和艺术字预设。
- 外观格式：填充色（支持无填充）、边框颜色和粗细。
- 对象层级：上移一层、下移一层、置顶、置底。
- 图片支持 PNG / JPG / GIF / BMP / TIFF；可在原对象上“更换图片”。
- 复制对象、删除对象、方向键微调。
- 100 步撤销 / 重做；新建、打开、关闭时提示保存未保存的更改。
- 左侧缩略图面板；新建、复制、删除、上移、下移幻灯片。
- 幻灯片纯色背景和图片背景；16:9 宽屏 / 4:3 标准版式一键切换；内容等比缩放并居中。
- 全屏放映，支持鼠标、方向键、空格、PageUp / PageDown、Home / End，Esc 退出。
- 保存 / 另存为 `.pptx`，支持拖放打开 `.pptx` 和 WPS / 旧版 PowerPoint 文件、拖放插入图片和媒体，以及命令行直接打开文件。
- 顶部“公式/对象”菜单可插入静态公式图片和 OLE 静态预览图片；纯文本公式也可直接用文本对象制作，并添加文字效果。

## 快速上手

需要快速开始时，点击顶部工具栏“模板”，在模板中心选择一套主题，再逐页修改文字即可。

1. 点击顶部工具栏的“文本”或形状工具，然后在画布上单击或拖拽。
2. 双击画布上的对象修改文字，`Esc` 取消，`Ctrl + Enter` 完成（点击空白处也会完成）。
3. 选中对象后拖动移动，拖动控制点缩放；右侧“属性”面板修改字体、颜色、边框、文字效果、位置、大小和旋转角度。
4. 用左侧“＋ 新建”添加页面，用左下角“上移 / 下移 / 复制 / 删除”管理页面。
5. 选中对象后切到右侧“动画”页签，选择效果、触发方式、延迟、重复次数和时长，点击“＋ 插入动画”。
6. 不选中任何对象也可以插入“页面特效”；“满屏烟花”适合作为结尾的庆祝效果。
7. 不选中对象时，右侧页面设置可安排页面切换；来自 WPS / PowerPoint 的切换也会显示在这里。
8. 点击媒体对象（或直接在工具栏插视频 / 音频）后，可在“属性”页签设置自动播放、循环播放，或点击“预览播放”。
9. 点击“保存”或“另存为”生成 `.pptx`；点击右上角“▶ 放映”从当前页开始预览。
10. 顶部语言下拉框可以切换“简体中文 / English”；切换前会保存当前文稿并重启轻PPT。
11. 点击“AI/对象” → “AI 帮我做 PPT（DeepSeek）”，填写自己的 DeepSeek API Key 后，可按“需求 → 大纲 → 正文 → 预览 → 应用”的流程生成可编辑演示文稿。

## 快捷键

以下快捷键在画布 / 主窗口有焦点且不在输入框、组合框中输入时生效：

| 快捷键 | 作用 |
| --- | --- |
| `Ctrl + N` | 新建演示文稿 |
| `Ctrl + O` | 打开 `.pptx` |
| `Ctrl + S` | 保存 |
| `Ctrl + Shift + S` | 另存为 |
| `Ctrl + Z` | 撤销 |
| `Ctrl + Y` / `Ctrl + Shift + Z` | 重做 |
| `Ctrl + D` | 复制选中的对象 |
| `Delete` / `Backspace` | 删除选中的对象 |
| `F2` | 编辑选中对象的文字 |
| 方向键 | 选中的对象移动 1 pt |
| `Shift + 方向键` | 选中的对象移动 10 pt |
| `PageUp` / `PageDown` | 上一张 / 下一张幻灯片 |
| `F5` | 从第一张开始放映 |
| `Shift + F5` | 从当前张开始放映 |
| `Esc` | 取消文字编辑 / 退出放映 / 取消选择 / 回到选择工具 |
| 文本编辑时 `Ctrl + Enter` | 完成文字编辑 |

放映时：鼠标左键 / `→` / `↓` / 空格 / `Enter` / `PageDown` 触发下一条动画，动画播完后翻到下一页；鼠标右键 / `←` / `↑` / `PageUp` / `Backspace` 上一页；`Home` / `End` 首尾页；`Esc` 退出。点击视频 / 音频区域会播放或暂停媒体，而不会翻页。

## `.pptx` 兼容性说明

### 轻PPT 自己的文件

轻PPT 在标准 OOXML 包的基础上，写入三层数据。

标准 PowerPoint 节点：

- 每页的 `<p:timing>`：原生对象动画时间线和媒体起始 / 循环计时；
- 页面特效的 `LPPFX ...` 辅助形状及其进入 / 退出动画；
- 音视频的 `a:videoFile` / `a:audioFile`、`p14:media`、封面图片和媒体关系；
- 图表和媒体封面作为图片对象。

轻PPT 自定义扩展数据（每页 `<p:extLst>`，命名空间 `urn:lightppt:ext:1`）：

- 动画顺序、对象动画、触发方式、时长、动作路径和页面特效；
- 图表类型、标题、类别和系列数据；
- 媒体类型、关系 ID、自动播放 / 循环等元数据；媒体原始字节存放在 `ppt/media/`。

包级 custom XML 备份（命名空间 `urn:lightppt:ext:1`）：

- 同一份轻PPT自定义数据按幻灯片 ID 镜像写入 `customXml` 部件；
- 实测 WPS Office 12.1 保存时会删除页内 `p:extLst`，但会保留 customXml（可能重命名部件），因此轻PPT可以按幻灯片 ID 和关系找回编辑数据；
- 如果打开的是旧版轻PPT文件，页内扩展区没有 customXml 时仍按原有方式读取。

因此：

- 用轻PPT保存后再打开，可以继续编辑动画、图表和媒体；原生节点由当前模型重新生成。
- 用 PowerPoint / WPS 打开时，图表仍显示为静态图片；对象动画、嵌入媒体会播放，页面特效由原生辅助形状近似播放。
- 页面特效的辅助形状名为 `LPPFX ...`，在 PowerPoint / WPS 编辑视图可见；轻PPT重新打开时会自动过滤，不会重复显示。
- 用 WPS 重新保存并添加动画后，轻PPT仍能从原生 `p:timing` 读到新增动画，并从 customXml 恢复图表和页面特效。
- 如果其他编辑器同时丢弃页内扩展区和 customXml，再轻PPT打开时只能依靠原生节点恢复对象动画 / 媒体，图表和页面特效的编辑数据可能缺失。

### 支持导入

- 文本框、矩形、圆角矩形、椭圆、三角形、直线的文字、位置、大小、填充、边框、字体、字号、粗体、斜体、下划线、文字颜色、水平和垂直对齐。
- 图片（PNG / JPG / GIF / BMP，其他 Windows 可解码的位图会转换为 PNG）。
- 幻灯片尺寸、纯色 / 图片背景、页面顺序；图片背景可从幻灯片、版式或母版继承。
- 多数标题 / 正文占位符的位置和大小会从版式或母版中继承。
- PowerPoint / WPS 原生对象动画：常见进入、强调、退出效果，动作路径，以及单击时 / 与上一动画同时 / 上一动画之后触发方式；还读取动画延迟、重复和轻PPT写入的兼容效果标记。
- PowerPoint / WPS 原生页面切换。
- PowerPoint / WPS 原生音视频媒体：媒体字节、海报、自动播放与循环设置。
- 组合对象（递归展开、缩放、偏移、翻转、旋转和嵌套；组合动画映射到子对象）。
- SmartArt：优先还原包内 `diagramDrawing` 的节点、文本和填充；复杂 / 图片 SmartArt 可用 WPS / PowerPoint 转为静态图片，没有转换器时提取为文本。
- PowerPoint 原生图表：柱形 / 条形 / 折线 / 饼图及其 3D 变体的标题、分类、系列名称和数值。
- 表格、OLE 对象及其他嵌入对象：有 WPS / PowerPoint 时作为静态图片导入。
- OLE 公式对象和带 `m:oMath` / `m:oMathPara` 的公式：有 WPS / PowerPoint 时作为静态图片导入；纯文本公式按文本读取。
- 对象旋转（形状、图片、组合、图表和 SmartArt）和基础文字效果（描边、阴影、发光、渐变、倒影）。WordArt 样式按基础文字效果读取；复杂 3D / 扭曲文本回退为静态图片。
- 轻PPT自己写入的动画、图表和媒体扩展数据。
- WPS 重新保存后遗留的包级 customXml 备份数据。

### 导入时的简化

- 文本对象会合并为一种统一格式；多段落 / 多 run 的混合格式会简化（以第一个非空 run 的样式为主）。
- 占位符字号、行距、段落间距可能与 PowerPoint 有细微差异。
- 项目符号与编号、缩进、字符间距、渐变填充等格式仍会简化或丢失；任意角度对象旋转、基础文字效果和艺术字样式已支持。
- 母版 / 版式中的装饰性图形不导入；可解析的纯色、渐变近似色和图片背景会继承。背景图片按整页拉伸显示，暂不还原平铺、裁剪和透明度等高级填充参数。
- 组合对象会展开为独立对象，应用内不支持重新组合；组合级旋转会拆解到子对象，三维旋转 / 复杂 3D 回退为静态图片，组级效果会随子对象保留或近似。
- SmartArt 的简单矢量绘图会还原为独立形状；图片型 SmartArt 或当前形状库未覆盖的复杂几何图形会作为静态图片导入，内部结构不可编辑。没有 WPS / PowerPoint 时，缺少绘图部件的 SmartArt 会退化为可编辑文本。
- 原生图表只有柱形 / 条形 / 折线 / 饼图（含 3D 变体）可编辑；面积、雷达、散点、气泡等类型在 WPS / PowerPoint 可用时以静态图片导入，否则按最接近的原生图表类型近似显示。图表嵌入工作簿不导入，数据来自图表 XML 缓存。
- 没有安装 WPS / PowerPoint 时，表格、复杂 SmartArt、OLE 对象和其他无法直接解析的嵌入对象仍会被跳过并提示；安装后这些对象会尽量以静态图片导入。笑脸、太阳、剪影、弧线等仍不在内置形状库中的预设形状，在有 WPS / PowerPoint 时同样转为静态图片。
- 原生动画只解析常见效果和主循环；组合动画会展开到子对象，延迟 / 重复可往返；按指定对象触发尚未支持；未识别的进入 / 退出 / 强调效果会按类别近似为淡入 / 淡出 / 脉冲。
- 文本范围动画会合并到整个对象；WPS 为同一动画生成的“整对象 + 文本范围”重复行会去重。
- 原生页面切换支持常见效果；未知切换会保留原始 XML，但在轻PPT中播放时以淡入近似。
- 轻PPT导出的 `LPPFX ...` 页面特效辅助形状在导入时会被自动忽略；如果 customXml 数据仍在，页面特效会恢复为轻PPT原生特效。

### 不支持或需要预处理的文件

- 加密或受 IRM 保护的 PowerPoint 演示文稿：无法作为普通压缩包读取；需要先在 WPS / PowerPoint 中输入密码并另存为未加密的 `.pptx`。当前不提供应用内解密密码输入。
- 旧版 `.ppt`、`.pps`、`.pot` 以及 WPS 私有 `.dps` / `.dpt` / `.wpp`：需要本机安装 WPS 或 Microsoft PowerPoint 才能自动转换；没有转换器时请先另存为 `.pptx`。
- 宏不会执行；`.pptm` 打开后会作为未保存的 `.pptx` 副本处理，保存时不会保留宏。
- 未安装 WPS 或 Microsoft PowerPoint 时，表格、图片型 / 复杂 SmartArt、非柱形 / 条形 / 折线 / 饼图的原生图表无法进行静态图片回退，只能近似或跳过。
- 应用内不支持重新组合对象，也不支持编辑静态图片回退的 SmartArt / 表格内部结构。
- SVG、EMF、WMF 等矢量图片。

### 验证记录

- 使用本机 **WPS Office 12.1** 做一个完整往返：用 2.2 导出的文件打开、在第 2 页添加一个点击淡入动画后保存，再由轻PPT重新打开。结果为第 2 页 1 条动画、第 3 页 3 条动画（图表淡入、音频淡入和从 customXml 恢复的 `Fireworks`），并恢复图表 4 个类别 / 2 个系列和音频元数据；WPS 将 `customXml/lightppt1.xml` 重命名为 `item1.xml` 后数据仍能按关系读取。
- WPS 兼容探针通过：WPS 生成的 `.pptm` / `.ppsx` / `.ppsm` / `.potx` 直接读取，旧版 `.ppt` 和 WPS `.dps` / `.dpt` 自动调用 WPS 转换后读取；WPS 可正常打开轻PPT导出的文件，包含新版动画、图片背景和媒体。
- 无窗口 UI 检查：带 WPS 图片背景的演示文稿在编辑画布、缩略图和放映中显示背景；移除背景后撤销可以恢复；移除背景、修改颜色后保存仍写出标准背景节点。
- 容错读取测试：把 ZIP 部件名改为大写并移除 `p:sldIdLst` 后，仍能从发现到的页面关系读取全部幻灯片；损坏 / 截断的 `.pptx` 可通过 WPS 转换恢复后打开。
- 原生对象探针通过：4 页柱形 / 条形 / 折线 / 饼图导入为可编辑图表，标题、分类、系列名和数值与源文件一致；两组组合对象和 5 个 SmartArt 节点还原为独立可编辑对象；组合动画从 2 个扩展为 SmartArt 5 个、组合 2 个目标；形状 31.5°、组合 22°、图片 47° 的旋转与保存往返通过。
- SmartArt 回退测试：删除 `diagramDrawing` 部件后通过 WPS 导出为静态图片；复杂 V 形流程 SmartArt 通过 WPS 导出为静态图片；没有 WPS / PowerPoint 时文本回退路径仍保留。
- 表格回退测试：示例表格通过 WPS 导出为静态图片，嵌入的原生图表继续作为可编辑图表打开，并给出静态图片提示；图表保存后再次打开数据仍可恢复。
- 同一流程对视频文件往返后，视频字节、`AutoPlay` / `Loop` 和封面仍然保留。
- 使用 WPS COM 打开 2.2 导出的高级探针：能读取页面切换（`EntryEffect`）和 3 条主动画，其中包括动作路径效果。
- 使用程序内置自测（`--selftest`）验证“保存 → 打开 → 再保存 → 再打开”，并额外生成删除页内 `p:extLst` 的副本，验证原生时间线与 customXml 回退；同时覆盖自动 / 与上一动画同时触发、动作路径和页面切换；AI 大纲 / 正文解析、版式生成、图表和 `.pptx` 往返也纳入自测。
- 使用无窗口 PowerShell 探针验证：页面切换完成前不启动动画、与上一动画同时的动画并发执行、动作路径播放结束后对象位置为路径终点。
- AI 探针使用本地 mock DeepSeek 服务验证：`/models` 连接测试、`/chat/completions` 请求、大纲解析、正文解析、单页重写解析、AI 版式生成、原生图表生成、DPAPI Key 存取 / 清除；AI UI 探针验证大纲 → 正文 → 预览 → 应用按钮的完整流程。真实 DeepSeek Key 未随源码包提供，正式使用需要用户自己的 Key。
- 使用无窗口检查确认主窗口工具栏已出现“模板”按钮；模板中心可以构造，生成 6 个主题列表项、6 个预览子项；内置自测进一步验证 6 套主题 × 5 页模板的生成、对象数量和克隆。
- 使用 `tests/validate_l10n.py` 检查英文文案表：386 / 386 条完整、键顺序一致、无空白值、无残留中文，`{0}` / `{1}` / `{2}` 占位符数量一致。
- 使用无窗口 WPF 检查验证中英文主窗口、模板中心和安装器界面的标题、按钮、主题列表项和语言下拉切换；英文界面中对象动画显示 `Fade Out`、页面切换显示 `Fade`。
- 形状库测试：39 种形状在自测中全部按各自的 OOXML 预设名称往返成功；无窗口 UI 检查确认“形状”画廊包含 39 个形状项、选择/文本两个顶层工具按钮、四个分类标题，以及选中六边形后的工具状态和按钮高亮。
- 布局检查：主窗口在 900×500、976×672、1200×700 和 1380×816 窗口尺寸下均可布局；窗口宽度低于 1200 时隐藏品牌文字并缩短标题，“更新”和“关于”在 900×500 下仍位于窗口内；安装器在 450 px 高度下主体滚动条生效。
- 新增动画的无窗口放映探针验证：擦除 / 劈裂 / 盒状 / 圆形 / 菱形入口使用裁剪揭示并在结束后清理裁剪，摇摆使用旋转，擦除和溶解退出结束后隐藏对象。
- 撤销 / 重做无窗口检查验证：插入形状、插入 `Wipe In` 动画后均可用 `Undo` 撤销，再用 `Redo` 恢复；按钮提示显示可操作步数。中文和 English 界面在 900×500 下都已检查。
- “关于”窗口检查验证版本、作者 `cxyu222`、项目地址和“更新/关闭”按钮存在；`AppInfo` 中更新地址与工具栏按钮一致。更新按钮调用系统默认浏览器打开 GitHub 页面。
- Windows 7 兼容模式（`__COMPAT_LAYER=WIN7RTM`）下主程序 `--selftest` 通过；主程序另以 `/platform:x86` 编译并自测通过；实际 Windows 7 SP1 机器和 32 位 Windows 操作系统未在本机构建环境中实机验证。
- 安装器完成静默安装 / 卸载集成测试：桌面与开始菜单快捷方式、HKCU 卸载项、`language=en-US` 设置、安装器中英文界面、卸载清理和安装目录自删除均通过。
- 本机 .NET Framework 检测：当前系统 Release 533320（4.8.1）被判定为已安装；阈值检查确认 528039 为未安装、528040 / 533320 为已安装；32 位进程中的检测也为已安装。
- 使用模拟 .NET 安装程序验证退出码 0 / 3010 / 1602 / 1603 的处理，使用本地文件 URI 验证下载复制、最小大小和 MZ 头校验；使用无窗口界面检查验证了“已安装 / 未检测到 / 安装中 / 安装失败”状态以及缺失提示、管理员权限提示的中英文切换。
- 当前自动化构建环境无法连接 Microsoft 下载地址，实际联网下载并由 Windows UAC 提升安装 .NET Framework 4.8 的路径未在本机完整跑通；该路径使用 Microsoft 官方 Web 安装程序 URL 和 `/quiet /norestart` 参数，下载或安装失败时会提示手动下载地址。
- 使用 **python-pptx 1.0.2** 打开导出文件，读取到 3 页、媒体关系、`ppt/media/media1.wav` 和页面中的媒体形状；轻PPT重新打开时仍恢复为 6 / 2 / 3 个用户对象。
- 使用 [`tests/validate_native_pptx.py`](tests/validate_native_pptx.py) 做结构校验：时间节点 ID 唯一、动画目标存在、媒体关系类型正确、`p:timing` 位于 `p:extLst` 之前。
- 构建机器上没有安装 Microsoft PowerPoint，因此未在 PowerPoint 中实际点击验证；PowerPoint 侧只按标准 OOXML 结构验证。

导出的 `.pptx` 在 WPS 中的静态渲染效果（不播放动画；第 3 页可见原生页面特效的 `LPPFX` 辅助星形）：

![WPS 渲染的导出文件](docs/preview-export.png)

## 从源码构建

需要 .NET Framework 4.8 自带的 C# 编译器 `csc.exe`（无需 Visual Studio、Node.js、FFmpeg 或额外 SDK）：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\build.ps1
```

构建结果输出到 `dist\LightPPT.exe`。源码全部在 `src` 下，主题资源在 `assets\theme1.xml`，英文界面表在 `assets\lang-en.tsv`，通过编译资源嵌入 EXE。

构建安装包（会先自动重新构建应用，再把 `dist\LightPPT.exe` 作为资源嵌入安装器）：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\build-installer.ps1
```

构建结果输出到 `dist\LightPPT-Setup-2.4.1.exe`。安装器源码在 `installer` 下，使用同一个 .NET Framework C# 编译器和 WPF，不依赖额外的安装制作工具。`installer\DotNetPrerequisite.cs` 负责 .NET Framework 4.8 检测、官方 Web 安装程序下载和安装返回码处理。

如果 `dist\LightPPT.exe` 正在运行、暂时无法覆盖，可以只重建安装器并沿用当前应用文件：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\build-installer.ps1 -SkipAppBuild
```

界面本地化的工作方式：

- 中文文案是源代码里的源字符串，用 `L.T("中文")` 包裹；英文翻译从嵌入的 `assets/lang-en.tsv` 读取。
- 少数需要固定双语的地方使用 `L.T("中文", "English")`。
- 修改文案后，可用 Python 3 运行 `tests\extract_l10n_calls.py` 重新提取中文键，再用 `tests\validate_l10n.py` 检查英文表是否完整、占位符是否一致。

## 程序自测

```powershell
.\dist\LightPPT.exe --selftest .\tests\out
```

自测会生成 `selftest.pptx`、`selftest-roundtrip.pptx`、`selftest-video.pptx`、`selftest-advanced.pptx`、`selftest-noext.pptx`、`selftest-shapes.pptx`、`selftest-animations.pptx`、`selftest-ai.pptx` 和 `selftest-report.txt`；退出码为 0 表示通过。除扩展区往返外，自测还会检查标准 `p:timing`、媒体标记 / 关系、时间节点 ID 唯一性、页面特效辅助形状、视频的自动播放 / 循环计时，以及：

- 删除页内 `p:extLst`（模拟 WPS 保存行为）后动画、页面特效和图表数据是否从原生节点与 customXml 回退恢复；
- “与上一动画同时”触发、动作路径和页面切换的导出 / 导入；
- 形状目录中全部 39 种形状的 OOXML 预设名称往返；
- 14 种新增对象动画的原生预设 ID / 滤镜导出和原样反向导入，以及延迟 / 重复参数往返；
- 形状、组合和图片的任意角度旋转，以及描边 / 阴影 / 3D 文字效果的保存 / 重新打开；
- 图片背景的保存 / 重新打开，以及标准 `p:bg/a:blipFill` 的写出；
- 模板中心 6 套主题、每套 5 张页面的生成与可编辑对象克隆；
- 英文界面翻译表是否成功嵌入并可加载（386 条），以及语言枚举和查询是否正常；
- AI 大纲 / 正文解析、版式生成、原生图表和 `.pptx` 往返。

界面翻译完整性可以另外用 Python 3 检查：

```powershell
python .\tests\extract_l10n_calls.py
python .\tests\validate_l10n.py
```

`validate_l10n.py` 会检查键是否一一对应且顺序一致、翻译是否为空、是否残留中文、`{0}` / `{1}` / `{2}` 占位符数量是否一致。

需要检查组合对象、SmartArt、原生图表和组合动画展开时，可运行 `tests\native_object_probe.ps1`；需要检查 WordArt、3D、OLE 和未知预设形状回退以及公式 / OLE 静态创建时，可运行 `tests\object_fallback_probe.ps1`；需要检查 AI 解析、版式和 Key 存储时，可运行 `tests\ai_probe.ps1`（不传 `-MockPort` 时只做离线检查）；需要检查 AI 工作台交互时，可运行 `tests\ai_ui_probe.ps1`，并先为它启动 `tests\ai_mock_server.py`。以上脚本需要先构建 `dist\LightPPT.exe`，元素回退脚本还需要本机 WPS 或 PowerPoint。正常使用无需运行：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -STA -File .\tests\native_object_probe.ps1
```

需要做无窗口的放映调度检查时，可运行 `tests\show_window_probe.ps1`（验证页面切换等待、并发和时间线推进）和 `tests\motion_path_probe.ps1`（验证动作路径终点）。正常使用无需运行。

需要检查本机 WPS / 旧版 PowerPoint 格式兼容时，可在安装 WPS Office 的环境运行：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -STA -File .\tests\wps_compat_probe.ps1
```

该探针会用 WPS COM 生成 `.ppt`、`.pptm`、`.ppsx`、`.ppsm`、`.potx`、`.dps`、`.dpt` 测试文件，再用 `PresentationLoader` 验证直接打开或自动转换；没有 WPS 的环境不应运行该探针。

如需用命令行打开文件：

```powershell
.\dist\LightPPT.exe "D:\path\to\demo.pptx"
```

## 项目结构

```text
LightPPT/
├─ dist/
│  ├─ LightPPT.exe              单文件便携版
│  ├─ LightPPT-Setup-2.4.1.exe  当前用户安装包
│  ├─ README.md                 本说明的发布副本
│  ├─ 使用说明.txt
│  ├─ 解除SmartScreen提示.txt
│  ├─ 解除锁定并启动.cmd
│  ├─ SHA256.txt
│  └─ docs/
│     ├─ screenshot-main.png
│     ├─ screenshot-about.png
│     ├─ screenshot-shapes.png
│     ├─ screenshot-ai.png
│     ├─ screenshot-fireworks.png
│     ├─ screenshot-chart-editor.png
│     ├─ preview-export.png
│     └─ 示例演示.pptx
├─ src/
│  ├─ Program.cs                入口、异常处理、命令行
│  ├─ Models.cs                 演示文稿 / 幻灯片 / 元素 / 动画 / 图表 / 媒体数据模型
│  ├─ PptxIO.cs                  .pptx 读取、写入及轻PPT扩展区
│  ├─ PptxIO.Import.cs           WPS / PowerPoint 原生动画、切换、媒体反向导入
│  ├─ PptxIO.Compat.cs           组合对象、SmartArt、原生图表、文字效果和 OLE / 图形框架兼容导入
│  ├─ PresentationLoader.cs      格式识别、宽松读取与 WPS / PowerPoint 转换回退
│  ├─ OfficeShapeRenderer.cs     WPS / PowerPoint 形状导出、静态图片回退与 OLE 预览
│  ├─ PptxIO.CustomStore.cs      包级 custom XML 数据备份与回退
│  ├─ PptxIO.Timing.cs           原生动画时间线、媒体标记与媒体计时
│  ├─ PptxIO.NativeEffects.cs    页面特效的原生辅助形状与时间线
│  ├─ ImageUtil.cs              图片校验、解码与格式归一化
│  ├─ Rendering.cs              元素与幻灯片绘制
│  ├─ Shapes.cs                 39 种形状目录、OOXML 预设映射与矢量几何
│  ├─ Charting.cs               柱状 / 条形 / 折线 / 饼图原生绘制
│  ├─ Media.cs                  媒体封面、临时文件、扩展名与内容类型
│  ├─ EditorCanvas.cs           画布选择、缩放、插入、行内文字编辑
│  ├─ AppInfo.cs                作者、项目地址、版本和更新链接
│  ├─ AboutWindow.cs            关于窗口（版本 / 作者 / 更新）
│  ├─ MainWindow.cs             主窗口、文件操作、撤销重做、快捷键、媒体 / 图表 / 模板 / 形状库 / 公式与对象入口
│  ├─ MainWindow.Ai.cs          AI 工作台入口、应用 / 插入结果
│  ├─ AiModels.cs               AI 大纲 / 正文 / 图表 DTO
│  ├─ AiJson.cs                 受约束 JSON 解析与校验辅助
│  ├─ AiCredentialStore.cs      DeepSeek API Key 的 DPAPI 加密存储
│  ├─ DeepSeekClient.cs         DeepSeek API 请求、错误处理和连接测试
│  ├─ AiPromptBuilder.cs        大纲 / 正文 / 单页提示词
│  ├─ AiDeckParser.cs           大纲、正文和单页 JSON 解析
│  ├─ AiDeckService.cs          两阶段 AI 生成流程
│  ├─ AiDeckBuilder.cs          AI 内容到可编辑幻灯片的版式生成
│  ├─ AiWorkspaceWindow.cs      AI 工作台、预览和单页重写
│  ├─ MainWindow.Slides.cs      幻灯片列表与页面管理
│  ├─ MainWindow.Inspector.cs   属性 / 动画面板与格式设置
│  ├─ MainWindow.TemplateCenter.cs 模板中心打开与新建流程
│  ├─ TemplateCenterWindow.cs   模板目录、6 套主题与 5 页缩略预览
│  ├─ ChartEditorWindow.cs      图表数据编辑器
│  ├─ FormulaRenderer.cs        线性公式转透明 PNG
│  ├─ FormulaDialog.cs          静态公式输入窗口
│  ├─ MediaPreviewWindow.cs     视频 / 音频预览播放器
│  ├─ ShowSlideCanvas.cs        放映画面、媒体占位与点击播放
│  ├─ FireworksLayer.cs         满屏烟花 / 彩纸雨粒子特效
│  ├─ SlideshowWindow.cs        全屏放映、页面切换、动画时间线、翻页
│  ├─ Localization.cs           双语查询、语言检测与设置存储
│  ├─ Ui.cs                     样式、矢量图标、形状图标、颜色选择器
│  ├─ SelfTest.cs               内置往返自测（含 39 种形状、新增对象动画、文字效果、图片背景和 AI 版式）
│  └─ AssemblyInfo.cs
├─ installer/
│  ├─ SetupProgram.cs           参数解析与安装 / 卸载入口
│  ├─ SetupWindow.cs            双语 WPF 安装界面
│  ├─ SetupCore.cs              文件、快捷方式、注册表、卸载核心
│  ├─ DotNetPrerequisite.cs     .NET 4.8 检测与自动下载安装
│  ├─ SetupLanguage.cs          安装器语言
│  ├─ SetupLog.cs               安装日志
│  └─ AssemblyInfo.cs
├─ assets/
│  ├─ app.ico                   应用图标
│  ├─ app.manifest              高 DPI、Windows 7-11 兼容性清单
│  ├─ theme1.xml                OOXML 主题部件
│  ├─ lang-en.tsv               英文界面文案表（嵌入 EXE）
│  └─ app-preview.png           图标预览 / 测试图片
├─ docs/
│  ├─ screenshot-main.png       程序界面截图
│  ├─ screenshot-about.png      关于窗口截图
│  ├─ screenshot-shapes.png     分类形状库截图
│  ├─ screenshot-ai.png         AI 工作台截图
│  ├─ screenshot-fireworks.png  全屏烟花放映截图
│  ├─ screenshot-chart-editor.png 图表编辑器截图
│  ├─ preview-export.png        WPS 渲染的导出预览
│  └─ 示例演示.pptx             可打开的示例演示文稿
├─ tests/
│  ├─ rich-input.pptx           复杂 python-pptx 导入测试文件（表格 / 图表 / 动画）
│  ├─ rotation-input.pptx       对象 / 组合 / 图片旋转测试文件
│  ├─ wps-wordart-3d-input.pptx WordArt 与复杂 3D 回退测试文件
│  ├─ wps-ole-equation-input.pptx OLE 公式对象回退测试文件
│  ├─ wps-unsupported-shapes-input.pptx 未知预设形状回退测试文件
│  ├─ charts-input.pptx         原生柱形 / 条形 / 折线 / 饼图导入测试文件
│  ├─ wps-group-smartart-input.pptx WPS 生成的组合对象 / SmartArt 测试文件
│  ├─ wps-group-smartart-animated-input.pptx 组合对象 / SmartArt 动画测试文件
│  ├─ create_chart_fixture.py   重新生成 charts-input.pptx
│  ├─ extract_l10n_calls.py     提取界面中文键
│  ├─ validate_l10n.py          校验英文文案表
│  ├─ l10n-keys-all.tsv         当前界面中文键清单
│  ├─ validate_sample_deck.py   python-pptx 读取校验脚本
│  ├─ validate_native_pptx.py   原生时间线 / 媒体结构校验脚本
│  ├─ ai_mock_server.py         本地 DeepSeek 兼容 mock 服务（仅开发测试）
│  ├─ ai_probe.ps1              AI 解析 / 版式 / Key 存储 / mock 网络探针
│  ├─ ai_ui_probe.ps1           AI 工作台大纲 / 正文 / 预览流程探针
│  ├─ show_window_probe.ps1     无窗口放映调度探针
│  ├─ animation_probe.ps1       新增对象动画的本地放映探针
│  ├─ ui_probe.ps1              关于窗口、工具栏、AI 窗口和撤销 / 重做检查
│  ├─ docs_screenshot_probe.ps1 文档截图生成探针
│  ├─ docs_shape_gallery_probe.ps1 分类形状画廊截图生成探针
│  ├─ wps_compat_probe.ps1      WPS 格式生成、转换与兼容打开探针
│  ├─ native_object_probe.ps1   组合对象、SmartArt、图表、动画与旋转探针
│  ├─ object_fallback_probe.ps1 WordArt / 3D / OLE / 未知形状回退与静态创建探针
│  └─ motion_path_probe.ps1     无窗口动作路径探针
├─ .gitignore
├─ build.ps1
├─ build-installer.ps1
└─ README.md
```

## 已知限制

- 页面特效在 PowerPoint / WPS 中是原生近似：通过 `LPPFX ...` 辅助形状动画实现，形状数量、轨迹和粒子密度与轻PPT内粒子特效不同；这些辅助形状在 PowerPoint / WPS 编辑视图可见。
- PowerPoint / WPS 的动画窗格中可能显示与轻PPT不同的原生效果名称或细分类型（例如 Faded Zoom、Grow/Shrink）。
- 图表在轻PPT内可编辑，在 PowerPoint / WPS 中是静态图片，不是原生图表对象，也没有可编辑工作簿。
- WPS / PowerPoint 原生对象动画、常见页面切换和音视频媒体可以导入；组合动画会展开到子对象，延迟 / 重复已支持；按指定对象触发、演讲者备注等仍不支持。未识别的动画效果会按类别近似。
- 轻PPT本地放映时，劈裂 / 盒状 / 圆形 / 菱形 / 擦除使用裁剪揭示，溶解使用淡入 / 淡出近似；导出到 PowerPoint / WPS 时使用对应的原生滤镜。
- 旧版 `.ppt` / `.pps` / `.pot` 和 WPS 私有 `.dps` / `.dpt` / `.wpp` 依赖本机安装 WPS Office 或 Microsoft PowerPoint 进行兼容转换；应用内不包含这些 Office 组件。加密 / IRM 文件需要先在 Office 中解密。
- 图片背景按整页拉伸显示；背景平铺、裁剪区域、透明度、阴影等高级填充参数未完整还原。WPS / PowerPoint 模板中的组合对象、SmartArt、图表和表格已经可以导入，但复杂 SmartArt、非四类原生图表和表格会转为静态图片，并会在打开时列出提示。
- 页面切换在轻PPT中是视觉近似：覆盖 / 揭开按滑入实现，分割按淡入近似；不支持自动换片时间和切换音效。
- 轻PPT的图表和页面特效编辑数据依赖页内扩展区或 customXml 备份；WPS 12.1 实测会保留 customXml，但如果其他工具同时清理两者，相关编辑数据可能丢失。
- 原生媒体播放依赖目标机器安装的 PowerPoint / WPS 与系统解码器；轻PPT内播放依赖 WPF / Media Foundation 与音频设备。
- 每个页面特效会生成数量不等的 `LPPFX` 辅助形状，`.pptx` 体积会随特效数量和时长增加。
- 本机没有安装 Microsoft PowerPoint，PowerPoint 侧尚未进行实际点击验收；WPS Office 12.1 已完成 COM 读取、旧版放映状态探测和 WPS 保存 → 轻PPT重新打开往返验证。
- 只支持单对象选择和编辑，不支持框选、多选、复制 / 粘贴对象或幻灯片拖拽排序。
- AI 功能需要联网和用户自己的 DeepSeek API Key；程序不内置官方 Key，也不需要 LightPPT 服务器。AI 生成内容可能有误，需人工核对；不会生成图片、表格、公式或 OLE，也不能自动读取当前文稿。应用为新文稿按新建文档处理，插入当前文稿可撤销。
- 应用内不支持重新组合、动作按钮和演讲者备注；组合、表格和 SmartArt 可从 PowerPoint / WPS 文件导入，但组合会展开、复杂 SmartArt / 表格会转为静态图片。页面切换支持常见效果，但不支持自动换片时间和切换音效。静态图片回退会以只读方式短暂启动本机 WPS / PowerPoint。对象旋转、基础文字效果、公式和 OLE 的创建 / 打开范围为原生值与静态回退，见上。
- 文本对象只支持一种统一文本样式。
- 不把 PowerPoint 模板（`.potx` / `.thmx`）作为模板来新建，也不支持主题字体或主题色编辑；`.potx` 可通过打开对话框读取为普通演示文稿副本，模板中心只提供内置的可编辑版式，不会修改母版或主题。
- 图片不进行裁剪、透明度或滤镜处理。
- 每个媒体文件上限约 350 MB；大文件会使 `.pptx` 很大。
- Windows 字体列表取自系统；如果打开文件的机器没有原字体，会用系统替代字体显示。
- 安装器只支持当前用户安装，不提供 MSI、所有用户安装或自动更新；工具栏和“关于”窗口中的“更新”按钮只是打开 GitHub 项目页面，不会自动下载或安装新版本。卸载不会删除 `%LOCALAPPDATA%\LightPPT` 下的用户设置文件。
- 自动安装 .NET Framework 4.8 需要联网，并且可能请求管理员权限；当前使用的是 Microsoft 官方 Web 安装程序而不是离线安装包。缺少 .NET 的静默安装也可能弹出 UAC 确认。若环境无法联网、无法提升权限或下载被阻止，需要按提示手动安装。
- 支持范围目标为 Windows 7 SP1 / 8.1 / 10 / 11；Windows XP、Vista 和 Windows 8.0 不在支持范围。Windows 7 SP1 需要 SHA-2 支持更新和 .NET 4.8，自动安装可能受系统更新状态影响；当前构建环境没有 Windows 7 实机，兼容性通过清单、API 审查、Windows 7 兼容模式自测和低分辨率布局检查验证。
- 主窗口最小 900 × 500；在 800 × 600 或更高缩放比例下仍可能较拥挤，建议至少 1024 × 768 或等效逻辑分辨率。
- 新形状沿用 OOXML 预设的默认调整值；从 PowerPoint / WPS 导入带有非默认 adjustment handle 的同类形状时，轻PPT按默认比例显示并在保存时使用默认值。
- 目前只有简体中文和 English 两种界面语言；系统语言检测只区分中文系统和其他系统。切换语言需要保存当前文稿并重启轻PPT，不支持无重启切换；用户文稿内容不会被翻译。Windows 标准对话框的按钮、系统错误文本等仍可能显示为操作系统语言。
- 主程序和安装包均未数字签名；SmartScreen 可能提示未知发布者。
- 运行轻PPT需要 .NET Framework 4.8；安装包会在缺失时自动安装，但安装器自身需要系统至少具备 .NET Framework 4.x 才能启动。Windows 7 SP1 / 8.1 需要预装或手动安装 .NET Framework 4.8；完全没有 .NET Framework 4.x 的精简系统需要预先安装 .NET Framework 4.8 或先安装 4.x。

## 验证与许可备注

- 本程序为独立实现的 WPF 桌面应用，不包含 Microsoft Office、WPS Office 或 python-pptx 的代码。
- `assets/theme1.xml` 是通用的默认 Office 主题部件，用于让生成的 `.pptx` 具有完整的主题定义。
- 兼容性验证使用本机已安装的 WPS Office 12.1、随环境提供的 python-pptx 1.0.2，以及仓库内的 `tests/validate_native_pptx.py` 和内置自测。
- 媒体播放依赖系统的 Media Foundation、解码器和音频输出设备。当前自动化验证环境没有可用的音频输出设备，`MediaElement` 返回媒体设备错误；因此媒体嵌入、原生媒体标记、WPS 媒体形状识别、点击交互和失败提示已验证，实际声音输出未做听感验收。Microsoft PowerPoint 未安装，PowerPoint 侧只按标准 OOXML 结构验证。
