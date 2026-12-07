# CJG LaTeX 版式实现

> **非官方。** 本仓库与《地球物理学报》编辑部无关，未获其授权或背书。

## ⚠️ 先读这一条：它不能用来投稿

**《地球物理学报》目前只接受 Word 投稿，不接受 PDF 或 LaTeX 源文件。**
所以这个模板**无法直接用于投稿**。这一点必须先说清楚，免得你下载后发现用不上。

那它还有什么用？两个：

1. **写作期的排版预览。** 在用 Word 定稿之前，用 LaTeX 把公式、三线表、双语图题与表题、首页脚注排干净，看清版式是否符合投稿须知，再决定 Word 里怎么调。
2. **作为其他中文期刊模板的起点。** 《地球物理学报》投稿须知对首页脚注、中英双语标题、连续行号、1.5 倍行距这些细节规定得比较细，`cjg.cls` 把这些要求逐条实现了一遍。改造成别的刊的模板，比从零写快得多。

如果你要的是「能直接投稿的 LaTeX 模板」，**这个仓库不是你要的东西。**

## 它实现了什么

《地球物理学报》公开的投稿要求以内容与版式规范为主，没有现成的 LaTeX 模板。本仓库把这些要求整理为一个可编译的 `ctexart` 类文件，覆盖：

- A4 单栏投稿稿；
- 中文标题、作者、单位、摘要、关键词；
- 英文标题、作者、单位、Abstract、Keywords；
- 中文图题 + 英文图题；
- 中文表题 + 英文表题；
- 从 `0 引言` 开始的章节编号；
- 1、1.1、1.1.1 三级标题；
- 三线表；
- 著者—出版年制参考文献接口；
- 首页基金项目、作者简介脚注接口；
- 正文左侧连续行号；
- 1.5 倍行距，便于批注。

## Requirements

- TeX Live 2025 或兼容版本；
- XeLaTeX（模板使用 `ctexart`、`fontspec` 和 Times New Roman）；
- `ctex`、`caption`、`subcaption`、`booktabs`、`lineno`、`natbib`、`tikz` 等常规宏包。

## Files

```text
cjg.cls                 模板类文件
template.tex            最小可编译示例（不含任何作者论文内容）
refs-sample.bib         示例参考文献
compile.ps1             Windows 编译脚本
README.md               本文件
LICENSE                 MIT
.gitignore              忽略作者论文与编译产物
```

## Compile

```powershell
xelatex -interaction=nonstopmode template.tex
bibtex template
xelatex -interaction=nonstopmode template.tex
xelatex -interaction=nonstopmode template.tex
```

或直接运行：

```powershell
.\compile.ps1
```

## 用法

1. 复制 `template.tex` 为你的主文件；
2. 填写 `\cjgtitle`、`\cjgauthor`、`\cjgaffil` 等字段；
3. 在 `\makefrontmatter` 之前填写基金项目和作者简介；
4. 正文中用 `\section`、`\subsection`、`\subsubsection` 组织章节；
5. 图、表分别使用 `\bicaption`、`\bitabcaption`。

### Front matter

```tex
\cjgtitle{中文标题}
\cjgauthor{作者一$^{1}$，作者二$^{2}$，通信作者$^{1,*}$}
\cjgaffil{$^{1}$ 单位，城市 邮编\\$^{2}$ 单位，城市 邮编}

\cjgabstract{中文摘要}
\cjgkeywords{关键词一；关键词二；关键词三}

\cjgengtitle{English Title}
\cjgengauthor{AUTHOR One$^{1}$, AUTHOR Two$^{2}$}
\cjgengaffil{$^{1}$ Department, University, City Postcode, China}

\cjgengabstract{English abstract}
\cjgengkeywords{keyword one; keyword two}

\cjgfund{基金项目：……}
\cjgbio{作者简介：……}

\makefrontmatter
\linenumbers
\setcounter{section}{-1}
```

`\cjgfund` 和 `\cjgbio` 留空时不会生成首页脚注；正式提交时请填写真实信息。

### 双语图题 / 表题

```tex
\begin{figure}[htbp]
  \centering
  \includegraphics[width=0.8\linewidth]{figure.pdf}
  \bicaption{中文图题}{English figure caption.}
  \label{fig:example}
\end{figure}
```

```tex
\begin{table}[htbp]
  \centering
  \bitabcaption{中文表题}{English table caption.}
  \label{tab:example}
  \begin{tabular}{lcc}
    \toprule
    项目 & A & B \\
    \midrule
    示例 & 1 & 2 \\
    \bottomrule
  \end{tabular}
\end{table}
```

## Notes and limitations

- **不生成 Word。** 本模板产出 PDF；若最终需要提交 Word，需另行转换（如 pandoc），转换结果必须逐项人工核对，期刊版式要求不会自动满足。
- 这是投稿稿版式，不是期刊最终印刷版式；编辑部可能按自己的版式重新排版。
- 图中文字字号、国界底图、符号正斜体等要求无法由 LaTeX 类文件自动保证，需要逐图、逐式核查。
- 参考文献默认示例使用 `plainnat`；正式使用请按目标期刊要求替换为 `gbt7714` 或其他指定样式。
- 模板中的示例文字、作者、单位、基金和邮箱均为占位符，不对应任何真实论文。
- 本仓库只包含模板本身，**不含任何论文正文、图片或数据**（见 `.gitignore`）。

## License

MIT，见 [LICENSE](LICENSE)。
