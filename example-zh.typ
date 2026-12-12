#import "template.typ": *
#show: slides.with(meta: (
  title: "数学课件模板（中文）",
  subtitle: "基于 Typst 的讲义、报告与研讨课幻灯片",
  author: "你的姓名",
  institution: "你的单位 · 课程讲义",
))

=== 入门指南

#slide(title: "页面概览")[
  - 16:9 宽幅画布，适合讲课、研讨与简短报告
  - 自动生成封面、分节页、页眉页脚与页码进度
  - 原生支持 LaTeX 行内与展示公式，定理环境可自动分页
  - 带行号的高亮代码面板，以及可选的左右双栏布局
]

#slide(title: "列表与表格")[
  - 直接使用 Typst 原生标记，无需额外列表语法
  - 用 #emph[强调]标出关键概念，用 #code[`expr`]标记标识符
  - 代码面板能放下时整体保持，放不下时安全续接并保留行号

  #table(
    columns: (auto, 1fr, 1fr),
    [环境], [用途], [示例],
    [#emph[定理]], [编号陈述], [定理],
    [#emph[定义]], [编号解释], [定义],
    [#emph[代码]], [高亮清单], [#code[`f(x)`]],
  )
]

=== 数学公式

#slide(title: "行内公式与展示公式")[
  行内公式直接书写：$e^{i\pi}+1=0$，正弦比值为 $\sin x + \frac{a}{b}$。

  展示公式放在 #code[`\[`] 与 #code[`\]`] 之间：

  \[
    \int_a^b f(x)\,dx = F(b)-F(a)
  \]

  注记与记号不参与编号。
  #remark-zh[数通常在所在环的整数模意义下进行计数。]
]

#slide(title: "定理与证明")[
  #theorem-zh[若 $f$ 在闭区间 $[a,b]$ 上连续，则 $f$ 在 $[a,b]$ 上有界。]

  #proof-zh[将区间划分为足够细的子区间；由连续性，每个子区间上函数有界，有限个界即给出整体上界。]

  推论陈述定理成立后直接得到的结论。
  #corollary-zh[紧集上的连续函数必能取得最大值与最小值。]
]

#slide(title: "定义、命题、引理")[
  #definition-zh[群是一个集合，其上有满足结合律的二元运算、单位元，且每个元素都有逆元。]

  #proposition-zh[在群中，单位元是唯一的。]

  #lemma-zh[若 $a\cdot b = a\cdot c$，则由左消去律得 $b = c$。]

  #notation-zh[记 $G$ 为群，$e$ 为其单位元。]
]

=== 代码示例

#slide(title: "C++ 代码面板")[
  #code[`#include <iostream>

int main() {
    std::cout << "你好，Typst！" << std::endl;
    return 0;
}`]
  - 多行代码自动带行号，并配有浅色强调条
  - 依据常见关键字自动识别 C++ 语法
]

#slide(title: "指定编程语言")[
  #code(lang: "python")[`def squares(n):
    return [x * x for x in range(n)]

print(squares(5))`]
  - 当自动识别与源码不符时，可显式指定语言
]

#slide(title: "左右双栏：讲解与代码", code: [
  #code(lang: "cpp")[`double square(double x) {
    return x * x;
}`]
])[
  - 左栏放置文字讲解
  - 右栏放置完整代码面板
  - 通过 #code[`slide`] 的可选 #code[`code`]参数实现
]

=== 人物介绍

#slide(title: "人物小传卡片")[
  介绍数学家时可使用头像；没有照片时显示姓名首字母圆圈。

  #biography(initial: "G", name: "卡尔·弗里德里希·高斯",
    latin: "Carolus Fridericus Gauss", life: "1777 – 1855，不伦瑞克",
    body: [
      - 被誉为“数学王子”
      - 研究领域涵盖数论、分析、天文学与测地学
    ])
]

=== 收尾

#slide(title: "准备编写你的内容")[
  - 在 #code[`metadata.typ`]中设置标题、作者、单位与日期
  - 替换 #code[`images/logo.svg`]为自己的标识，并调整配色
  - 定理标签默认为中英双语；需要纯中文时使用 #code[`-zh`]环境，纯英文使用 #code[`-en`]环境
  - 重新编译 #code[`example-zh.typ`]即可看到修改效果
]
