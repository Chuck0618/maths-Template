# Maths Template — 橙色幻灯片模板

[English](README.md) · 中文

一套独立、自包含的 16:9 Typst 幻灯片模板，面向数学讲课、研讨与技术报告。它提供自动封面与分节页、定理环境、标准 LaTeX 数学排版、内置字体，以及紧凑的高亮代码面板。

![Template preview](images/preview.png)

## 特性

- 16:9 页面，米色纸面、藏青色文字与橙色强调
- 自动生成封面、分节页、页眉、页脚与页码进度
- **标准 LaTeX 数学**：行内公式用 `$...$`，展示公式用 `\[...\]`
- 可选的手动 LaTeX 入口：`#mi` 行内、`#equ` 展示
- 编号环境：定义、定理、推论、命题、引理
- 非编号环境：注记、习题、记号、例、证明
- 行内代码与多行代码面板，支持语法高亮与行号
- 可选左右双栏：左栏讲解，右栏代码
- 整面板分页；超长清单可安全续接并保留行号
- **所需字体及其许可证均包含在 `fonts/` 目录中**

## 环境要求

- Python 3.9 或更高版本
- Typst 0.15.x CLI，或 Python 包 `typst==0.15.2`
- 首次构建需要联网，以便 Typst 下载 `ctheorems` 1.1.3 与 `mitex` 0.2.7

无需安装系统字体。构建时使用 `fonts/` 并关闭系统字体查找，避免本地机器上缺字被隐藏。

## 快速开始

```bash
git clone https://github.com/Chuck0618/maths-Template.git
cd maths-Template

# 仅在未安装 Typst CLI 时需要：
python3 -m pip install typst==0.15.2

python3 build.py example.typ        # 英文示例
python3 build.py example-zh.typ     # 中文示例
```

命令会生成 `example.pdf`（以及 `example-zh.pdf`）。要制作新课件，复制一份示例文件，替换其中内容，再用同一个构建脚本编译即可。

```bash
python3 build.py talk.typ
python3 build.py talk.typ -o build/talk.pdf
```

**书写 LaTeX 分隔符时请使用 `build.py`，不要直接调用 `typst compile`。** Typst 原生的 `$...$` 解析器不接受 `\frac{a}{b}` 这类命令；构建脚本会先通过 MiTeX 转换这些分隔符再编译，且不会修改你的源文件。

## 基本用法

一份最简课件只需要导入模板并挂上 `slides` 显示规则：

```typst
#import "template.typ": *
#show: slides

=== 引言

#slide(title: "我的第一页")[
  - 普通 Typst 列表与标记均可直接使用
  - 用 #emph[强调]标出重要概念
  - 用 #code[`f(x)`]标记行内标识符
]
```

封面自动生成。每个 `=== 分节标题` 会生成一个带编号的分节页。

## 元数据与品牌

编译前可在 `metadata.typ` 中修改：

```typst
#let presentation_title = "我的讲义"
#let presentation_subtitle = "一句简短的副标题"
#let author = "你的姓名"
#let institution = "你的单位"
#let date = "2026-12-02"
#let logo_path = "images/logo.svg"
```

同一文件还包含配色方案与字体栈。可将 `images/logo.svg` 替换为自己的 SVG，或把 `logo_path` 指向另一个本地图片。线条花括号装饰位于 `images/braces.svg`。

如需在源文件中覆盖封面文案（例如分别做英文与中文两套课件），向 `slides` 显示规则传入 `meta` 记录：

```typst
#import "template.typ": *
#show: slides.with(meta: (
  title: "数学课件模板（中文）",
  subtitle: "基于 Typst 的讲义与报告幻灯片",
  author: "你的姓名",
  institution: "你的单位 · 课程讲义",
))
```

## LaTeX 数学

### 行内公式

用单美元符号配合标准 LaTeX 命令：

```typst
欧拉恒等式为 $e^{i\pi}+1=0$，另有 $\sin x + \frac{a}{b}$。
```

构建脚本会把每个行内公式转换为 `#mi(...)`，也接受 `\(...\)` 写法。

### 展示公式

用 `\[` 与 `\]` 书写展示公式：

```typst
\[
  \int_a^b f(x)\,dx = F(b)-F(a)
\]
```

构建脚本会将其转换为 `#equ(...)`；另外也支持 `$$...$$` 作为展示公式分隔符。

### 手动入口

直接编译源文件，或需要更显式控制时，可使用：

```typst
行内：#mi(`\sin x + \frac{a}{b}`)

#equ(`\int_a^b f(x)\,dx = F(b)-F(a)`)
```

字面美元符号需转义为 `\$`。原始代码、字符串以及行/块注释不会被转换。未闭合的数学分隔符会给出源码行号与列号错误。

### 定理环境

```typst
#definition[群是一个配备了结合二元运算、单位元和逆元的集合。]

#theorem[每个有限群 $G$ 都存在有限生成集。]
#proof[取 $G$ 的全部元素作为生成集即可。]
```

可用的编号环境：`definition`（定义）、`theorem`（定理）、`corollary`（推论）、`proposition`（命题）、`lemma`（引理）。可用的非编号环境：`remark`（注记）、`exercise`（习题）、`notation`（记号）、`example`（例）。证明使用 `proof`。

### 定理标签双语

默认环境使用**中英双语**标签，例如 `Theorem · 定理`、`Proof · 证明`、`Corollary · 推论`。需要纯英文标签时，在环境名后加 `-en`（`theorem-en`、`proof-en`……）；需要纯中文标签时，加 `-zh`（`theorem-zh`、`proof-zh`……）。每个环境都提供这三种形式。

```typst
#theorem[默认双语标签：Theorem · 定理。]
#theorem-en[English-only label: Theorem.]
#theorem-zh[纯中文标签：定理。]
```

### 人物小传卡片

用卡片介绍数学家：左侧为可选头像，右侧为姓名、拉丁名/历史名、生卒地与简短事迹：

```typst
#biography(initial: "G", name: "Carl Friedrich Gauss",
  latin: "Carolus Fridericus Gauss", life: "1777 – 1855",
  body: [
    - 被誉为“数学王子”
    - 研究领域涵盖数论、分析与天文学
  ])
```

传入 `portrait: "images/portrait.jpg"` 即可使用照片，替代首字母圆圈。

### 分节页装饰

分节页装饰由 `#section-ornament(title)` 根据分节标题选取。缺省回退到内置流程图。可在 `template.typ` 中追加关键词分支以匹配某门课程的专属图示；辅助函数 `#plain-text`、`#dot`、`#seg` 可用来绘制自定义线条图形。

## 代码

用 `#code` 书写源码，用 `#emph` 做语义强调。多行代码自动成为面板；C++ 可由常见关键字识别。原始代码中的美元符号保持不变。

```typst
#slide(title: "完整示例")[
  #code[`#include <iostream>

int main() {
    std::cout << "Hello" << std::endl;
    return 0;
}`]
]
```

其他语言可显式指定：

```typst
#code(lang: "python")[`def square(x):
    return x * x`]
```

双栏幻灯片使用可选的 `code` 参数：

```typst
#slide(title: "讲解与实现", code: [
  #code(lang: "cpp")[`double square(double x) {
    return x * x;
  }`]
])[
  - 左栏放置讲解
  - 右栏放置完整代码面板
]
```

编辑器配色定义在 `code-theme-orange.tmTheme`。代码使用常规字重与一条浅色强调条，而非高大的文字标题栏。

## 内置字体

`fonts/` 目录包含：

- Open Sans 常规、粗体、斜体
- Marcellus 常规
- Noto Sans CJK 常规、粗体，含 Noto Sans Mono CJK
- Noto Serif CJK 常规、粗体
- Noto Sans Mono 常规、粗体
- New Computer Modern Math Book（数学符号）
- DejaVu Sans Mono 常规、粗体、斜体、粗斜体，作为 Typst 原始文本兜底字体

字体许可证随字体文件一并提供。构建脚本传入 `--font-path fonts`（或等价的 Python API 选项）并设置 `ignore_system_fonts=True`，因此干净的构建可验证字体包是否完备。模板只引用具体的内置字体族；刻意不使用 `monospace`、`serif`、`Consolas`、`Georgia` 等通用别名，以避免未知字体警告。

## 分页行为

幻灯片采用原生可断内容流，而非几何缩放。续接页面上页眉、页脚保持不变。代码面板高度按实际栏宽测量。能在整页正文高度内容下放下的面板整体保持；放不下的面板安全续接并按顺序编号。

## 测试

```bash
make test
```

该命令先运行分隔符与源码保留的单元测试，再仅使用内置字体编译 `example.typ`。只想构建示例、不跑测试时使用 `make example`。

## 目录结构

```text
template.typ              幻灯片系统与公开 API
metadata.typ              元数据、配色、字体与资源路径
mathenv.typ               定理、证明与 MiTeX 环境
build.py                  感知 LaTeX 的构建驱动，隔离系统字体
code-theme-orange.tmTheme 语法高亮配色
example.typ               可编译的英文示例
example.pdf               预编译的英文示例产物
example-zh.typ            可编译的中文示例
example-zh.pdf            预编译的中文示例产物
images/                   标志、线条图形与仓库预览
fonts/                    所需字体及其许可证
tests/test_latex.py       数学分隔符与源码保留测试
Makefile                  构建与测试命令
```

## 许可证

项目代码以 MIT 许可证发布，见 `LICENSE`。内置字体保留其原有许可证，包括 SIL OFL、DejaVu 与 NewCM 条款；详见 `fonts/` 中的许可证文件。
