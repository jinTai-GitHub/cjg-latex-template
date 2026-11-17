% ============================================================
% cjg.cls — 《地球物理学报》投稿用 LaTeX 模板
% 依据期刊“投稿须知”中的基础排版要求编写，不模仿印刷版式。
% 编译：xelatex -> bibtex -> xelatex -> xelatex
% ============================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{cjg}[2026/11/17 v1.0 CJG submission template]

\LoadClass[UTF8,a4paper,12pt]{ctexart}

\RequirePackage{geometry}
\geometry{left=2.4cm,right=2.4cm,top=2.4cm,bottom=2.3cm}

\RequirePackage{fontspec}
\setmainfont{Times New Roman}
\setCJKmainfont{SimSun}

\RequirePackage{amsmath,amssymb,amsthm,bm}
\RequirePackage{graphicx}
\RequirePackage{booktabs}
\RequirePackage{multirow}
\RequirePackage{array}
\RequirePackage{caption}
\RequirePackage{subcaption}
\RequirePackage{float}
\RequirePackage{tikz}
\usetikzlibrary{positioning,calc}
\RequirePackage[left]{lineno}
\RequirePackage[round,authoryear,sort&compress]{natbib}
\RequirePackage[hidelinks]{hyperref}

\setlength{\parindent}{2em}
\setlength{\parskip}{0.1em}
\setlength{\emergencystretch}{2em}
\linespread{1.5}
\setlength{\linenumbersep}{6pt}
\renewcommand{\linenumberfont}{\rmfamily\footnotesize}
\setlength{\abovedisplayskip}{6pt plus 2pt minus 2pt}
\setlength{\belowdisplayskip}{6pt plus 2pt minus 2pt}
\renewcommand{\arraystretch}{1.08}

% 常用数学记号（与正文源文件一致）
\newcommand{\dd}{\mathrm{d}}
\newcommand{\ii}{\mathrm{i}}
\newcommand{\jj}{\mathrm{j}}
\newcommand{\Real}{\operatorname{Re}}
\newcommand{\Imag}{\operatorname{Im}}
\newcommand{\trans}{^{\mathrm{T}}}
\newcommand{\herm}{^{\mathrm{H}}}

\captionsetup{font=small,labelsep=quad,justification=centering}
\captionsetup[subfigure]{font=small,labelsep=quad,justification=centering}
\renewcommand{\figurename}{图}
\renewcommand{\tablename}{表}

\ctexset{
  section/name={},
  section/number=\arabic{section},
  section/format=\large\songti,
  section/aftername=\quad,
  section/beforeskip=1.0ex plus 0.2ex,
  section/afterskip=0.7ex plus 0.2ex,
  subsection/name={},
  subsection/number=\arabic{section}.\arabic{subsection},
  subsection/format=\normalsize\songti,
  subsection/aftername=\quad,
  subsection/beforeskip=0.8ex plus 0.2ex,
  subsection/afterskip=0.5ex plus 0.1ex,
  subsubsection/name={},
  subsubsection/number=\arabic{section}.\arabic{subsection}.\arabic{subsubsection},
  subsubsection/format=\normalsize\songti,
  subsubsection/aftername=\quad
}

\makeatletter
\newcommand{\cjgtitle}[1]{\gdef\@cjgtitle{#1}}
\newcommand{\cjgauthor}[1]{\gdef\@cjgauthor{#1}}
\newcommand{\cjgaffil}[1]{\gdef\@cjgaffil{#1}}
\newcommand{\cjgabstract}[1]{\gdef\@cjgabstract{#1}}
\newcommand{\cjgkeywords}[1]{\gdef\@cjgkeywords{#1}}
\newcommand{\cjgengtitle}[1]{\gdef\@cjgengtitle{#1}}
\newcommand{\cjgengauthor}[1]{\gdef\@cjgengauthor{#1}}
\newcommand{\cjgengaffil}[1]{\gdef\@cjgengaffil{#1}}
\newcommand{\cjgengabstract}[1]{\gdef\@cjgengabstract{#1}}
\newcommand{\cjgengkeywords}[1]{\gdef\@cjgengkeywords{#1}}
\newcommand{\cjgfund}[1]{\gdef\@cjgfund{#1}}
\newcommand{\cjgbio}[1]{\gdef\@cjgbio{#1}}

\newcommand{\@cjgempty}{}
\gdef\@cjgtitle{}
\gdef\@cjgauthor{}
\gdef\@cjgaffil{}
\gdef\@cjgabstract{}
\gdef\@cjgkeywords{}
\gdef\@cjgengtitle{}
\gdef\@cjgengauthor{}
\gdef\@cjgengaffil{}
\gdef\@cjgengabstract{}
\gdef\@cjgengkeywords{}
\gdef\@cjgfund{}
\gdef\@cjgbio{}

\newcommand{\makefrontmatter}{%
  \thispagestyle{plain}%
  \begin{center}
    {\LARGE \@cjgtitle\par}
    \vspace{0.9em}
    {\large \@cjgauthor\par}
    \vspace{0.4em}
    {\small \@cjgaffil\par}
  \end{center}
  \vspace{0.6em}

  \noindent 摘要\quad{\small \@cjgabstract\par}
  \vspace{0.35em}
  \noindent 关键词\quad{\small \@cjgkeywords\par}
  \vspace{1.1em}

  \begin{center}
    {\large \@cjgengtitle\par}
    \vspace{0.6em}
    {\normalsize \@cjgengauthor\par}
    \vspace{0.35em}
    {\small \@cjgengaffil\par}
  \end{center}
  \vspace{0.4em}

  \noindent Abstract\quad{\small \@cjgengabstract\par}
  \vspace{0.35em}
  \noindent Keywords\quad{\small \@cjgengkeywords\par}
  \vspace{1.0em}

  \ifx\@cjgfund\@cjgempty\else
    \begingroup\renewcommand\thefootnote{}\footnotetext{基金项目：\@cjgfund}\endgroup
  \fi
  \ifx\@cjgbio\@cjgempty\else
    \begingroup\renewcommand\thefootnote{}\footnotetext{\@cjgbio}\endgroup
  \fi
}

% 中英文图题：中文题在上，英文题在下
\newcommand{\bicaption}[2]{%
  \caption{#1\\[2pt]\normalfont\small Fig.~\thefigure\quad #2}%
}
% 中英文表题：中文题在上，英文题在下
\newcommand{\bitabcaption}[2]{%
  \caption{#1\\[2pt]\normalfont\small Table~\thetable\quad #2}%
}
\makeatother

\pagestyle{plain}

% 首页基金/作者简介脚注不缩进
\makeatletter
\renewcommand{\@makefntext}[1]{\noindent #1}
\makeatother

\endinput
