% How the resume looks. What it says is in resume.tex.

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{resume}
\LoadClass{article}
\RequirePackage[a4paper, margin=14mm]{geometry}
\RequirePackage{fontspec, xcolor, enumitem}
\input{tags}


% Fonts. No ligatures and real spaces, so that machines read every word.

\defaultfontfeatures{Path=fonts/, Extension=.ttf, Ligatures=TeX, RawFeature={-liga;-clig;-calt}}
\setmainfont{Inter}[UprightFont=*-Regular, BoldFont=*-SemiBold]
\setmonofont{JetBrainsMono-Regular}[Scale=0.9]
\newfontfamily\serif{SourceSerif4-Semibold}
\newfontfamily\display{SourceSerif4Display-Semibold}
\renewcommand\normalsize{\fontsize{9.4}{12.8}\selectfont}
\XeTeXinterwordspaceshaping=2
\frenchspacing


% Colours, all from github.com/morhetz/gruvbox. ./update writes them to gruvbox.tex.
% A profile is mode-contrast-colour, like dark-hard-blue, or just "printable".

\input{gruvbox}
\colorlet{dark0_medium}{dark0}
\colorlet{light0_medium}{light0}
\definecolor{light0_paper}{gray}{1} % and white, for paper

%                                  page        text    muted   lines   accent
\newcommand\printable[2]{\colours {white}     {black} {black} {black} {black}}
\newcommand\light    [2]{\colours {light0_#1} {dark1} {dark3} {light3}{faded_#2}}
\newcommand\dark     [2]{\colours {dark0_#1}  {light1}{light3}{dark3} {bright_#2}}

\newcommand\colours[5]{\colorlet{page}{#1}\colorlet{text}{#2}\colorlet{muted}{#3}\colorlet{line}{#4}\colorlet{accent}{#5}}
\def\useprofile#1-#2-#3-#4.{\csname#1\endcsname{#2}{#3}}
\providecommand\profile{printable}
\expandafter\useprofile\profile---.


% The page: one, without number, never a hyphenated word. Its colour goes past the edges, or a white line may show.

\pagestyle{empty}
\setlength\parindent{0pt}
\hyphenpenalty=10000
\exhyphenpenalty=10000
\AtBeginDocument{\raggedright\color{text}}
\AddToHook{shipout/background}{\stream{/Artifact BMC}\put(-9pt,-\paperheight-9pt){\color{page}\rule{\dimexpr\paperwidth+18pt}{\dimexpr\paperheight+18pt}}\stream{EMC}}
\AddToHook{shipout/before}{\ifnum\value{page}>1 \ClassError{resume}{The text needs more than one page}{Shorten resume.tex}\fi}


% The commands of resume.tex, where & # $ _ ^ are plain signs

\AtBeginDocument{\catcode`\&=12 \catcode`\#=12 \catcode`\$=12 \catcode`\_=12 \catcode`\^=12}

\newcommand\name[1]{\pdftitle{#1, Resume}{#1}{\def\kind{H1}\fontsize{26}{28}\selectfont\words\display{#1}}\par}
\newcommand\role[1]{\vspace{5pt}{\large\color{accent}#1}\par}
\newcommand\contact[1]{\vspace{4pt}{\color{muted}\words\normalfont{#1}}\par}
\newcommand\phone[1]{{\edef\digits{\zap@space#1 \@empty}\ttfamily\XeTeXinterwordspaceshaping=0 \spaceskip=0.28em
  \weblink[\digits]{tel:\digits}{#1}}} % only the eye sees the spaces: a wider gap would be copied as one
\newcommand\mail[1]{\weblink{mailto:#1}{#1}}
\newcommand\link[1]{\weblink{https://#1}{#1}}

% "fill" shares the free space of the page out between sections and entries
\renewcommand\section[1]{\par\vspace{8pt plus 2fill}
  {\def\kind{H2}\color{accent}\fontsize{14}{7}\selectfont\words\serif{#1}\break\color{line}\rule{\linewidth}{0.5pt}\par}
  \addvspace{4pt}}

% \entry{what}{when}{who}{where}
\newcommand\entry[4]{\par\addvspace{4pt plus 1fill}
  {\def\kind{H3}\sides{\textbf{#1}}{\texttt{#2}}}
  {\color{muted}\sides{#3}{#4}}}

\newcommand\skill[2]{\textbf{#1:\char32}#2\par}

\setlist[itemize]{label=\textbullet\char32, leftmargin=1.1em, labelsep=0.22em, topsep=1pt, itemsep=0.5pt, parsep=0pt, partopsep=0pt}


% Helpers

% One text on the left and one on the right. The space between them keeps them apart for machines.
\newcommand\sides[2]{#1\char32\hfill\mbox{#2}\par}

% \words{font}{text} stores every space as a character. The one of Source Serif reads as a no-break space, so Inter lends its own.
\ExplSyntaxOn
\newcommand\words[2]{\tl_set:Nn \l_tmpa_tl {#2} \tl_replace_all:Nnn \l_tmpa_tl {~} {{\normalfont\char32}} {#1 \l_tmpa_tl}}
\int_step_inline:nnn {`A} {`Z} {\char_set_sfcode:nn {#1} {1000}} % or the spaces after capitals are not stored
\ExplSyntaxOff
