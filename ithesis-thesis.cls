\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ithesis-thesis}[2026/10/05 v2.0 iThesis thesis class TH/EN]

\RequirePackage{kvoptions}
\SetupKeyvalOptions{family=itcls, prefix=itcls@}
\DeclareStringOption[th]{locale}
\DeclareStringOption[default]{profile}
\DeclareStringOption[static]{bib}
\DeclareStringOption[12pt]{basesize}
\ProcessKeyvalOptions*

\LoadClass[a4paper,12pt,oneside]{report}

\RequirePackage{ithesis-base}
\ithesislocale{\itcls@locale}

\RequirePackage{keyval}
\RequirePackage{geometry}
\RequirePackage{pdflscape}
\RequirePackage{titlesec}
\RequirePackage{tocloft}
\RequirePackage{caption}

\newcounter{algorithm}
\renewcommand{\thealgorithm}{\arabic{algorithm}}
\newcounter{ithesisalgline}
\newenvironment{algorithm}[1][H]{%
  \par\addvspace{0.8\baselineskip}%
  \noindent\begin{minipage}{\linewidth}%
  \hrule height 0.4pt\relax
  \vspace{3pt}%
  \renewcommand{\caption}[1]{%
    \refstepcounter{algorithm}%
    \noindent\textbf{Algorithm \thealgorithm: ##1}\par
    \vspace{3pt}\hrule height 0.4pt\relax\vspace{2pt}}%
}{%
  \par\vspace{2pt}\hrule height 0.4pt\relax
  \end{minipage}\par\addvspace{0.8\baselineskip}%
}
\newcommand{\ithesis@algline}{%
  \stepcounter{ithesisalgline}%
  \item[{\makebox[\labelwidth]{\hfill\arabic{ithesisalgline}:}}]}
\newenvironment{ithesis@algblock}{%
  \begin{list}{}{%
    \setlength{\leftmargin}{1.5em}%
    \setlength{\labelwidth}{2.5em}%
    \setlength{\labelsep}{0.4em}%
    \setlength{\itemsep}{0pt}%
    \setlength{\parsep}{0pt}%
    \setlength{\topsep}{0pt}%
    \setlength{\partopsep}{0pt}%
  }%
}{\end{list}}
\newenvironment{algorithmic}[1][1]{%
  \setcounter{ithesisalgline}{0}%
  \begin{list}{}{%
    \setlength{\leftmargin}{3.2em}%
    \setlength{\labelwidth}{2.5em}%
    \setlength{\labelsep}{0.4em}%
    \setlength{\itemsep}{0pt}%
    \setlength{\parsep}{0pt}%
    \setlength{\topsep}{0pt}%
    \setlength{\partopsep}{0pt}%
  }%
  \def\STATE{\ithesis@algline}%
  \def\FOR##1{\ithesis@algline\textbf{for} ##1 \textbf{do}\par
    \begin{ithesis@algblock}}%
  \def\ENDFOR{\end{ithesis@algblock}\ithesis@algline\textbf{end for}}%
  \def\IF##1{\ithesis@algline\textbf{if} ##1 \textbf{then}\par
    \begin{ithesis@algblock}}%
  \def\ENDIF{\end{ithesis@algblock}\ithesis@algline\textbf{end if}}%
}{\end{list}}

\def\ithesis@p@top{3.81cm}
\def\ithesis@p@bottom{2.54cm}
\def\ithesis@p@left{3.81cm}
\def\ithesis@p@right{2.54cm}
\def\ithesis@p@chaptertop{2.0cm}
\def\ithesis@p@frontnumbering{thai}     %
\def\ithesis@p@pagenumberpos{topright}  %
\def\ithesis@p@linespacing{onehalf}     %
\def\ithesis@p@captionfigure{below}     %
\def\ithesis@p@captiontable{above}
\def\ithesis@p@numberwithinchapter{true}
\def\ithesis@p@bibstyle{apa}
\def\ithesis@p@tocdepth{2}
\def\ithesis@p@chapterfirstpagenumber{show}  %
\def\ithesis@p@frontlistpagenumber{show}
\def\ithesis@p@frontpagenumber{show}
\def\ithesis@p@referencespagenumber{show}
\def\ithesis@p@dividerpagenumber{show}
\def\ithesis@p@appendixfirstpagenumber{show}
\def\ithesis@p@mainnumbering{restart}       %
\def\ithesis@p@abstractcount{2}

\define@key{itprofile}{top}{\def\ithesis@p@top{#1}}
\define@key{itprofile}{bottom}{\def\ithesis@p@bottom{#1}}
\define@key{itprofile}{left}{\def\ithesis@p@left{#1}}
\define@key{itprofile}{right}{\def\ithesis@p@right{#1}}
\define@key{itprofile}{chaptertop}{\def\ithesis@p@chaptertop{#1}}
\define@key{itprofile}{frontnumbering}{\def\ithesis@p@frontnumbering{#1}}
\define@key{itprofile}{pagenumberpos}{\def\ithesis@p@pagenumberpos{#1}}
\define@key{itprofile}{linespacing}{\def\ithesis@p@linespacing{#1}}
\define@key{itprofile}{captionfigure}{\def\ithesis@p@captionfigure{#1}}
\define@key{itprofile}{captiontable}{\def\ithesis@p@captiontable{#1}}
\define@key{itprofile}{numberwithinchapter}{\def\ithesis@p@numberwithinchapter{#1}}
\define@key{itprofile}{bibstyle}{\def\ithesis@p@bibstyle{#1}}
\define@key{itprofile}{tocdepth}{\def\ithesis@p@tocdepth{#1}}
\define@key{itprofile}{chapterfirstpagenumber}{\def\ithesis@p@chapterfirstpagenumber{#1}}
\define@key{itprofile}{mainnumbering}{\def\ithesis@p@mainnumbering{#1}}
\define@key{itprofile}{frontlistpagenumber}{\def\ithesis@p@frontlistpagenumber{#1}}
\define@key{itprofile}{frontpagenumber}{\def\ithesis@p@frontpagenumber{#1}}
\define@key{itprofile}{referencespagenumber}{\def\ithesis@p@referencespagenumber{#1}}
\define@key{itprofile}{dividerpagenumber}{\def\ithesis@p@dividerpagenumber{#1}}
\define@key{itprofile}{appendixfirstpagenumber}{\def\ithesis@p@appendixfirstpagenumber{#1}}
\define@key{itprofile}{abstractcount}{\def\ithesis@p@abstractcount{#1}}

\newcommand{\ithesisprofile}[1]{\setkeys{itprofile}{#1}}

\newcommand{\ithesis@setuppage}{%
  \geometry{a4paper,
    top=\ithesis@p@top, bottom=\ithesis@p@bottom,
    left=\ithesis@p@left, right=\ithesis@p@right}%
  \setcounter{tocdepth}{\ithesis@p@tocdepth}%
  \setcounter{secnumdepth}{3}%
  \def\ithesis@ls@onehalf{onehalf}\def\ithesis@ls@double{double}%
  \edef\ithesis@ls{\ithesis@p@linespacing}%
  \ifx\ithesis@ls\ithesis@ls@onehalf \onehalfspacing
  \else\ifx\ithesis@ls\ithesis@ls@double \doublespacing
  \else \singlespacing \fi\fi}

\newenvironment{ithesislandscape}{\begin{landscape}}{\end{landscape}}

\def\ithesis@pnp@bottom{bottomcenter}
\newcommand{\ithesis@setupheaders}{%
  \pagestyle{fancy}\fancyhf{}\renewcommand{\headrulewidth}{0pt}%
  \edef\ithesis@pnp{\ithesis@p@pagenumberpos}%
  \ifx\ithesis@pnp\ithesis@pnp@bottom
    \fancyfoot[C]{\thepage}%
  \else
    \fancyhead[R]{\thepage}%
  \fi}
\AtBeginDocument{\ithesis@setupheaders}

\def\ithesis@pn@hide{hide}
\newcommand{\ithesis@pnshown}[1]{%
  \edef\ithesis@tmp{\csname ithesis@p@#1pagenumber\endcsname}%
  \ifx\ithesis@tmp\ithesis@pn@hide \expandafter\@secondoftwo\else\expandafter\@firstoftwo\fi}
\newcommand{\ithesis@firstpagestyle}[1]{%
  \ithesis@pnshown{#1}{\thispagestyle{fancy}}{\thispagestyle{empty}}}
\def\ithesis@plainkind{chapterfirst}
\AtBeginDocument{%
  \fancypagestyle{plain}{%
    \fancyhf{}\renewcommand{\headrulewidth}{0pt}%
    \ithesis@pnshown{\ithesis@plainkind}{%
      \ifx\ithesis@pnp\ithesis@pnp@bottom
        \fancyfoot[C]{\thepage}\else\fancyhead[R]{\thepage}\fi}{}}}

\newskip\ithesis@chaptop
\AtBeginDocument{%
  \ithesis@chaptop=\dimexpr\ithesis@p@chaptertop-\baselineskip\relax}

\titlespacing*{\chapter}{0pt}{\ithesis@chaptop}{1.5em}

\titleformat{\section}{\bfseries\fontsize{16pt}{22pt}\selectfont}{\thesection}{0.6em}{}
\titleformat{\subsection}{\bfseries\fontsize{16pt}{22pt}\selectfont}{\thesubsection}{0.6em}{}
\titleformat{\subsubsection}{\fontsize{16pt}{22pt}\selectfont}{\thesubsubsection}{0.6em}{}

\def\ithesis@true{true}
\AtBeginDocument{%
  \renewcommand{\tablename}{\itlabel{table}}%
  \renewcommand{\figurename}{\itlabel{figure}}%
  \edef\ithesis@nwc{\ithesis@p@numberwithinchapter}%
  \ifx\ithesis@nwc\ithesis@true
    \counterwithin{table}{chapter}%
    \counterwithin{figure}{chapter}%
    \counterwithin{equation}{chapter}%
  \else
    \counterwithout{table}{chapter}%
    \counterwithout{figure}{chapter}%
    \counterwithout{equation}{chapter}%
  \fi}
\captionsetup{labelsep=space, justification=centering, font=normalsize}
\captionsetup[table]{position=\ithesis@p@captiontable}
\captionsetup[figure]{position=\ithesis@p@captionfigure}

\def\itm@titleth{}    \def\itm@titleen{}
\def\itm@author{}     \def\itm@authoren{}   \def\itm@authorth{}
\def\itm@keywordsth{} \def\itm@keywordsen{}

\newcommand{\itfallback}[2]{\ifdefempty{#1}{#2}{#1}}

\define@key{itmeta}{titleth}{\def\itm@titleth{#1}}
\define@key{itmeta}{titleen}{\def\itm@titleen{#1}}
\define@key{itmeta}{author}{\def\itm@author{#1}}
\define@key{itmeta}{authoren}{\def\itm@authoren{#1}}
\define@key{itmeta}{authorth}{\def\itm@authorth{#1}}
\define@key{itmeta}{keywordsth}{\def\itm@keywordsth{#1}}
\define@key{itmeta}{keywordsen}{\def\itm@keywordsen{#1}}
\newcommand{\ithesissetmeta}[1]{\setkeys{itmeta}{#1}}

\newcounter{ithesis@abscount}
\newcounter{ithesis@ackcount}
\newcommand{\ithesis@seen}[1]{\csgdef{ithesis@seen@#1}{1}}
\newcommand{\ithesis@seenval}[1]{\ifcsdef{ithesis@seen@#1}{1}{0}}

\newif\ifithesis@coverseen
\newenvironment{ithesiscover}{%
  \ifithesis@coverseen\else
    \global\ithesis@coverseentrue
    \pdfbookmark[0]{\itlabel{bmcover}}{ithesis-cover}%
    \ithesis@setpdfmeta
  \fi
  \ithesis@seen{cover}%
  \begin{titlepage}\centering}{\end{titlepage}}

\newlength{\ithesisapvheight}
\setlength{\ithesisapvheight}{0pt}
\newcommand{\ithesisapprovalblock}[1]{%
  \setbox\@tempboxa\vbox{\hsize\textwidth #1}%
  \global\ithesisapvheight\dimexpr\ht\@tempboxa+\dp\@tempboxa\relax
  \unvbox\@tempboxa}
\newenvironment{ithesisapproval}[1][fancy]{%
  \clearpage\thispagestyle{#1}%
  \ithesis@seen{approval}%
  \pdfbookmark[0]{\itlabel{bmapproval}}{ithesis-approval}%
  \setbox\@tempboxa\vbox\bgroup\hsize\textwidth\singlespacing
}{%
  \par\egroup
  \global\ithesisapvheight\dimexpr\ht\@tempboxa+\dp\@tempboxa\relax
  \unvbox\@tempboxa}

\newenvironment{ithesisabstract}[1]{\clearpage\stepcounter{ithesis@abscount}}{\par}
\newenvironment{ithesisacknowledgements}[1][]{\clearpage\stepcounter{ithesis@ackcount}}{\par}
\newenvironment{ithesisbiography}{%
  \clearpage\ithesis@seen{vita}\addtocontents{toc}{\protect\itsettocmain}}{\par}

\newcommand{\itfrontchapter}[1]{%
  \chapter*{#1}%
  \ithesis@firstpagestyle{front}%
  \phantomsection
  \addcontentsline{toc}{chapter}{#1}}

\newcommand{\itlistsetup}{}
\newcommand{\itsettocappendix}{}
\newcommand{\itsettocmain}{}
\newcommand{\ithesis@liststyle}{%
  \ithesis@pnshown{frontlist}{\tocloftpagestyle{fancy}}{\tocloftpagestyle{empty}}}
\newcommand{\ittableofcontents}{%
  \clearpage
  \ithesis@seen{frontlists}%
  \pdfbookmark[0]{\contentsname}{ithesis-toc}%
  \phantomsection
  \addcontentsline{toc}{chapter}{\contentsname}%
  \ithesis@liststyle
  \begingroup\itlistsetup\tableofcontents\endgroup}
\newcommand{\itlistoftables}{%
  \clearpage
  \phantomsection
  \addcontentsline{toc}{chapter}{\listtablename}%
  \ithesis@liststyle
  \begingroup\itlistsetup\listoftables\endgroup}
\newcommand{\itlistoffigures}{%
  \clearpage
  \phantomsection
  \addcontentsline{toc}{chapter}{\listfigurename}%
  \ithesis@liststyle
  \begingroup\itlistsetup\listoffigures\endgroup}

\newcommand{\itdividerfont}{\bfseries\fontsize{18pt}{24pt}\selectfont}
\newcommand{\itdividerabove}{\vspace*{\fill}}
\newcommand{\itdivider}[1]{%
  \clearpage
  \ithesis@firstpagestyle{divider}%
  \phantomsection
  \addcontentsline{toc}{chapter}{#1}%
  \itdividerabove
  {\centering\itdividerfont #1\par}
  \vspace*{\fill}
  \clearpage}

\newcommand{\itsigraise}{-1.5pt}
\newcommand{\itsigfill}[1][\itsigraise]{%
  \leavevmode\cleaders\hbox to 2.88pt{\hss\raisebox{#1}{\rule{1.44pt}{0.42pt}}\hss}\hfill\kern0pt}

\newlength{\itsiggap}
\setlength{\itsiggap}{0pt}
\newcommand{\itsigline}[2]{%
  \par\nopagebreak[4]\vspace{\itsiggap}\nopagebreak[4]%
  \noindent\hspace*{0.18\textwidth}%
  \begin{tabular}[t]{@{}p{0.40\textwidth}@{}p{0.42\textwidth}@{}}
    \itsigfill\hspace*{4pt} & \raggedright #1\tabularnewline
    \multicolumn{2}{@{\hspace*{-4.3pt}}l@{}}{(#2)}\tabularnewline
  \end{tabular}\par}

\newlength{\itapvlabel}
\newcommand{\itapvlabelwidth}[1]{%
  \settowidth{\itapvlabel}{#1}%
  \ifdim\itapvlabel<\dimexpr 5cm-0.6em\relax
    \setlength{\itapvlabel}{\dimexpr 5cm-0.6em\relax}%
  \fi}
\newcommand{\itapvlab}[1]{\makebox[\itapvlabel][l]{#1}}

\def\ithesis@fn@roman{roman}
\def\ithesis@fn@Roman{Roman}
\newcommand{\frontmatterstart}{%
  \edef\ithesis@fn{\ithesis@p@frontnumbering}%
  \ifx\ithesis@fn\ithesis@fn@roman
    \pagenumbering{roman}%
  \else\ifx\ithesis@fn\ithesis@fn@Roman
    \pagenumbering{Roman}%
  \else
    \renewcommand{\thepage}{\thaialph{page}}\setcounter{page}{1}%
  \fi\fi}

\def\ithesis@mn@continue{continue}
\newcommand{\mainmatterstart}{%
  \clearpage
  \edef\ithesis@mn{\ithesis@p@mainnumbering}%
  \ifx\ithesis@mn\ithesis@mn@continue
    \renewcommand{\thepage}{\arabic{page}}%
  \else
    \renewcommand{\thepage}{\arabic{page}}%
    \pagenumbering{arabic}\setcounter{page}{1}%
  \fi}

\newcommand{\itlabel@chapterword}{\itlabel{chapter}}
\newcommand{\itappendixhook}{}
\newcommand{\appendixstart}{%
  \clearpage\appendix
  \def\ithesis@plainkind{appendixfirst}%
  \renewcommand{\itlabel@chapterword}{\itlabel{appendix}}%
  \immediate\write\@auxout{\string\@writefile{toc}{\string\itsettocappendix}}%
  \itappendixhook}
\titleformat{\chapter}[display]
  {\centering\bfseries\fontsize{18pt}{24pt}\selectfont}
  {\itlabel@chapterword\ \thechapter}{0.6em}
  {\fontsize{18pt}{24pt}\selectfont}

\AtBeginDocument{%
  \renewcommand{\contentsname}{\itlabel{contents}}%
  \renewcommand{\listfigurename}{\itlabel{listoffig}}%
  \renewcommand{\listtablename}{\itlabel{listoftab}}%
  \renewcommand{\bibname}{\itlabel{references}}%
  \renewcommand{\appendixname}{\itlabel{appendix}}}

\def\ithesis@bib@biblatex{biblatex}
\def\ithesis@bib@static{static}
\edef\ithesis@bibmode{\itcls@bib}
\ifx\ithesis@bibmode\ithesis@bib@biblatex
  \RequirePackage[backend=biber, style=\ithesis@p@bibstyle,
                  sorting=nyt, maxbibnames=99]{biblatex}
  \let\citep\parencite
  \newcommand{\makereferences}{%
    \clearpage
    \ithesis@seen{references}%
    \chapter*{\itlabel{references}}%
    \ithesis@firstpagestyle{references}%
    \phantomsection
    \addcontentsline{toc}{chapter}{\itlabel{references}}%
    \printbibliography[heading=none]}
\else
  \ifx\ithesis@bibmode\ithesis@bib@static
    \AtBeginDocument{\urlstyle{same}}
    % Ignore BibLaTeX bookkeeping left in auxiliary files when switching to static mode.
    \providecommand{\abx@aux@refcontext}[1]{}
    \providecommand{\abx@aux@cite}[2]{}
    \providecommand{\abx@aux@segm}[3]{}
    \providecommand{\abx@aux@page}[2]{}
    \newcommand{\ithesisstaticciteentry}[2]{%
      \expandafter\gdef\csname ithesis@staticcite@#1\endcsname{#2}}
    \newcommand{\ithesis@staticcite}[1]{%
      \begingroup
      \def\ithesis@citefirst{1}%
      \edef\ithesis@citelist{\zap@space#1 \@empty}%
      \@for\ithesis@citekey:=\ithesis@citelist\do{%
        \ifnum\ithesis@citefirst=1
          \def\ithesis@citefirst{0}%
        \else
          ;\space
        \fi
        \@ifundefined{ithesis@staticcite@\ithesis@citekey}{%
          \ClassError{ithesis-thesis}{Unknown static citation key '\ithesis@citekey'}%
            {Add this key to ithesis/static-citations.tex.}%
        }{%
          \csname ithesis@staticcite@\ithesis@citekey\endcsname
        }%
      }%
      \endgroup}
    \DeclareRobustCommand{\citep}[1]{(\ithesis@staticcite{#1})}
    \let\cite\citep
    \newenvironment{ithesisstaticbibliography}{%
      \begin{list}{}{%
        \setlength{\leftmargin}{1.5em}%
        \setlength{\itemindent}{-1.5em}%
        \setlength{\itemsep}{0.4em}%
        \setlength{\parsep}{0pt}%
        \setlength{\topsep}{0pt}}%
    }{\end{list}}
    \InputIfFileExists{ithesis/static-citations.tex}{}{%
      \ClassError{ithesis-thesis}{Static citation data is missing}%
        {Generate or restore ithesis/static-citations.tex.}}
    \newcommand{\makereferences}{%
      \clearpage
      \ithesis@seen{references}%
      \chapter*{\itlabel{references}}%
      \ithesis@firstpagestyle{references}%
      \phantomsection
      \addcontentsline{toc}{chapter}{\itlabel{references}}%
      \input{ithesis/static-references.tex}}
  \else
  \newenvironment{ithesisreferences}{%
    \ithesis@seen{references}%
    \chapter*{\itlabel{references}}%
    \ithesis@firstpagestyle{references}%
    \phantomsection
    \addcontentsline{toc}{chapter}{\itlabel{references}}%
    \begin{list}{}{%
      \setlength{\leftmargin}{1.5em}\setlength{\itemindent}{-1.5em}%
      \setlength{\itemsep}{0.4em}\setlength{\parsep}{0pt}}}{\end{list}}
  \newcommand{\refentry}[1]{\item #1}
  \newcommand{\makereferences}{}
  \fi
\fi

\IfFileExists{ithesis-profile.sty}{%
  \RequirePackage{ithesis-profile}%
}{%
  \ClassWarning{ithesis-thesis}{ithesis-profile.sty not found in the project (profile '\itcls@profile'), using defaults}%
}

\ithesis@setuppage

\RequirePackage[
  unicode,
  hidelinks,
  pdflang=\ifithesis@en en\else th\fi,
  bookmarks=true,
  bookmarksnumbered=true,
  bookmarksopen=true,
  bookmarksopenlevel=0,
  bookmarksdepth=2,
]{hyperref}
\RequirePackage{bookmark}

\newcommand{\ithesis@setpdfmeta}{%
  \begingroup
  \ifithesis@en
    \edef\ithesis@pdftitle{\itm@titleen}%
    \edef\ithesis@pdfalt{\itm@titleth}%
    \edef\ithesis@pdfauthor{\itfallback{\itm@authoren}{\itm@author}}%
    \edef\ithesis@pdfkeywords{\itm@keywordsen}%
  \else
    \edef\ithesis@pdftitle{\itm@titleth}%
    \edef\ithesis@pdfalt{\itm@titleen}%
    \edef\ithesis@pdfauthor{\itfallback{\itm@authorth}{\itm@author}}%
    \edef\ithesis@pdfkeywords{\itm@keywordsth}%
  \fi
  \hypersetup{
    pdftitle={\ithesis@pdftitle},
    pdfauthor={\ithesis@pdfauthor},
    pdfsubject={\ithesis@pdfalt},
    pdfkeywords={\ithesis@pdfkeywords},
    pdfcreator={iThesis LaTeX Service},
  }%
  \endgroup}

\newcommand{\ithesis@report}[2]{\typeout{!ithesis-compliance! #1=#2}}

\AtEndDocument{%
  \ithesis@report{profile}{\itcls@profile}%
  \ithesis@report{locale}{\itcls@locale}%
  \ithesis@report{frontnumbering}{\ithesis@p@frontnumbering}%
  \ithesis@report{mainnumbering}{\ithesis@p@mainnumbering}%
  \ithesis@report{pagenumberpos}{\ithesis@p@pagenumberpos}%
  \ithesis@report{linespacing}{\ithesis@p@linespacing}%
  \ithesis@report{numberwithinchapter}{\ithesis@p@numberwithinchapter}%
  \ithesis@report{paperwidth}{\the\paperwidth}%
  \ithesis@report{paperheight}{\the\paperheight}%
  \ithesis@report{textwidth}{\the\textwidth}%
  \ithesis@report{textheight}{\the\textheight}%
  \ithesis@report{marginleft}{\the\dimexpr 1in+\hoffset+\oddsidemargin\relax}%
  \ithesis@report{marginright}%
    {\the\dimexpr \paperwidth-1in-\hoffset-\oddsidemargin-\textwidth\relax}%
  \ithesis@report{margintop}%
    {\the\dimexpr 1in+\voffset+\topmargin+\headheight+\headsep\relax}%
  \ithesis@report{marginbottom}%
    {\the\dimexpr \paperheight-1in-\voffset-\topmargin-\headheight-\headsep-\textheight\relax}%
  \ithesis@report{expect.marginleft}{\the\dimexpr\ithesis@p@left\relax}%
  \ithesis@report{expect.marginright}{\the\dimexpr\ithesis@p@right\relax}%
  \ithesis@report{expect.margintop}{\the\dimexpr\ithesis@p@top\relax}%
  \ithesis@report{expect.marginbottom}{\the\dimexpr\ithesis@p@bottom\relax}%
  \ithesis@report{font.main}{\ithesis@font@main}%
  \ithesis@report{font.latin}{\ithesis@font@latin}%
  \ithesis@report{font.cjk}{\ithesis@font@cjk}%
  \ithesis@report{font.mono}{\ithesis@font@mono}%
  \ithesis@report{section.cover}{\ithesis@seenval{cover}}%
  \ithesis@report{section.approval}{\ithesis@seenval{approval}}%
  \ithesis@report{approval.height}{\the\ithesisapvheight}%
  \ithesis@report{section.frontlists}{\ithesis@seenval{frontlists}}%
  \ithesis@report{section.references}{\ithesis@seenval{references}}%
  \ithesis@report{section.vita}{\ithesis@seenval{vita}}%
  \ithesis@report{section.abstractcount}{\the\value{ithesis@abscount}}%
  \ithesis@report{expect.abstractcount}{\ithesis@p@abstractcount}%
  \ithesis@report{section.acknowledgecount}{\the\value{ithesis@ackcount}}%
}

\endinput
