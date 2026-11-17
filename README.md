# CJG LaTeX Template

一个按《地球物理学报》投稿须知编写的 LaTeX 投稿稿模板。  
A LaTeX manuscript template for submissions to *Chinese Journal of Geophysics* (地球物理学报).

> This repository is a **private pre-release**. It is not an official journal template.  
> The license is **not yet granted**; MIT is planned after the author's submission is accepted and the template is verified in practice.

## Why this template exists

《地球物理学报》公开的投稿要求主要是内容与版式规范，没有提供现成的 LaTeX 模板。本模板把这些要求整理为一个可直接编译的 `ctexart` 类文件，重点包括：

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

## Use as a manuscript template

1. 复制 `template.tex` 为你的论文主文件；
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

`\cjgfund` 和 `\cjgbio` 留空时不会生成首页脚注；正式投稿时应填写真实信息。

### Bilingual captions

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

- 这是**投稿稿**版式，不是期刊最终印刷版式；编辑部可能按自己的版式重新排版。
- 图中文字字号、国界底图、符号正斜体等要求无法由 LaTeX 类文件自动保证，需要作者逐图、逐式核查。
- 参考文献默认示例使用 `plainnat`；正式投稿时请按期刊要求替换为相应的 `gbt7714` 样式或其他指定样式。
- 模板中的示例文字、作者、单位、基金和邮箱均为占位符，不对应任何真实论文。

## License

目前**未授予开源许可证**。作者计划在论文完成投稿并确认模板可用后，以 MIT License 开源。  
在此之前，请勿复制、分发或用于商业用途。
