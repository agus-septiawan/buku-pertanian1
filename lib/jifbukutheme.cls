%
% Template Buku Akademis
%
% @author Adaptasi dari Template TA Informatika
% Template ini disesuaikan untuk penulisan buku akademis
%

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{jifbukutheme}

\RequirePackage[english,bahasa]{babel}
\RequirePackage{indentfirst}
\RequirePackage{setspace}
\RequirePackage[T1]{fontenc}
\RequirePackage{times}
\RequirePackage{graphicx,latexsym}

\setlength{\paperwidth}{210mm}
\setlength{\paperheight}{297mm}
\usepackage[a4paper,left=3.5cm,right=3cm,top=3cm,bottom=3cm]{geometry}
\usepackage{verbatim,enumerate}
%tabularx untuk membuat tabel yang ukurannya bisa disesuaikan dengan lebar halaman
\usepackage{tabularx}

% Membantu penulisan notasi matematika terutama untuk dokumen dengan banyak rumus
\usepackage{amsmath}

\usepackage{booktabs}
\usepackage[table]{xcolor}
\usepackage{multirow}
\usepackage{float}
\usepackage{indentfirst}

% Agar bisa menggunakan compactitem
\usepackage{paralist}

\newif\if@singlesp
\newif\if@doublesp
\DeclareOption{satuspasi}{\@singlesptrue\@doublespfalse}
\DeclareOption{duaspasi}{\@singlespfalse\@doublesptrue}
\newif\if@onehalfsp
\@onehalfspfalse
\DeclareOption{satusetengahspasi}{\@onehalfsptrue}

\newif\if@langindo
\newif\if@langeng
\DeclareOption{indonesia}{\@langindotrue\@langengfalse}
\DeclareOption{inggris}{\@langindofalse\@langengtrue}

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{report}}
\ExecuteOptions{buku,satusetengahspasi,indonesia}
\ProcessOptions
\LoadClass[a4paper,12pt]{report}
\RequirePackage{natbib}
\bibliographystyle{style/jifbibstyle}

%------------------------------------------------------------
%Layout
%------------------------------------------------------------
\setlength{\topmargin}{-0.9cm}
\setlength{\headheight}{12pt}
\setlength{\headsep}{2.3cm}
\setlength{\topskip}{1ex}
\setlength{\oddsidemargin}{1.46cm}
\setlength{\evensidemargin}{1.46cm}
\setlength{\textwidth}{14.3cm}
\setlength{\textheight}{22cm}
\setlength{\footskip}{1.5cm}
\setlength{\marginparsep}{0pt}
\setlength{\marginparwidth}{0pt}

\setlength{\parindent}{3em} %Indent approx 6 character

%------------------------------------------------------------
%Define page numbering in the first chapter
%------------------------------------------------------------
\def\ps@chapterheading{%
  }

\usepackage{fancyhdr}

\setlength{\footskip}{20pt}
\setlength{\headsep}{20pt}
\renewcommand{\headrulewidth}{0.0pt}
	\fancyhf{}
	\fancyhead[L]{}
	\fancyhead[C]{}
	\fancyhead[R]{\thepage}
	\renewcommand{\headrulewidth}{0.0pt}
	\renewcommand{\footrulewidth}{0.0pt}
\pagestyle{fancy}

%------------------------------------------------------------
%Redefine chapter and sections
%------------------------------------------------------------
\setcounter{secnumdepth}{2}
\renewcommand \thepart {\@Roman\c@part}
\renewcommand \thechapter {\@arabic\c@chapter}
\renewcommand \thesection {\@arabic\c@chapter.\@arabic\c@section}
\renewcommand\thesubsection {\@arabic\c@chapter.\@arabic\c@section.\@arabic\c@subsection}

\renewcommand{\chapter}{\clearpage\thispagestyle{chapterheading}%
  \global\@topnum\z@ %Prevents figures from going at top of page
  \@afterindenttrue %Indent the 1st paragraph
  \secdef\@chapter\@schapter}
\renewcommand{\@makechapterhead}[1]{%
  {\parindent \z@ \centering \normalfont
    \ifnum \c@secnumdepth >\m@ne
        \large\bfseries \@chapapp\space \thechapter
        \par\nobreak
        \vskip -0.2cm
    \fi
    \interlinepenalty\@M
    \large \bfseries #1\par\nobreak
    \vskip 20\p@
    }}
\renewcommand{\@makeschapterhead}[1]{%
  {\parindent \z@ \centering \normalfont
    \interlinepenalty\@M \large \bfseries #1\par\nobreak \vskip 20\p@ }}

\renewcommand{\section}{\@startsection {section}{1}{\z@}%
                                   {-3.5ex \@plus -1ex \@minus -.2ex}%
                                   {0.5ex \@plus.2ex}%
                                   {\normalfont\normalsize\bfseries}}
\renewcommand{\subsection}{\@startsection{subsection}{2}{\z@}%
                                     {-3.25ex\@plus -1ex \@minus -.2ex}%
                                     {0.5ex \@plus .2ex}%
                                     {\normalfont\normalsize\bfseries}}
\renewcommand{\subsubsection}{\@startsection{subsubsection}{3}{\z@}%
                                    {3.25ex \@plus1ex \@minus.2ex}%
                                    {-1em}%
                                    {\normalfont\normalsize\bfseries}}
\renewcommand{\paragraph}{\subparagraph}

\@addtoreset {equation}{chapter}
\renewcommand\theequation
  {\ifnum \c@chapter>\z@ \@arabic\c@chapter.\fi \@arabic\c@equation}
\renewcommand \thefigure
     {\ifnum \c@chapter>\z@ \@arabic\c@chapter.\fi \@arabic\c@figure}
\renewcommand \thetable
     {\ifnum \c@chapter>\z@ \@arabic\c@chapter.\fi \@arabic\c@table}

%------------------------------------------------------------
% Redefine caption names
%------------------------------------------------------------
\def\captionsbahasa{%
\def\prefacename{KATA PENGANTAR}%
\def\contentsname{DAFTAR ISI}%
\def\listfigurename{DAFTAR GAMBAR}%
\def\listtablename{DAFTAR TABEL}%
\def\nomenclaturename{DAFTAR SINGKATAN}%
\def\acknowledgmentname{UCAPAN TERIMA KASIH}%
\def\partname{BAGIAN}%
\def\chaptername{BAB}%
\def\refname{DAFTAR PUSTAKA}%
\def\bibname{DAFTAR PUSTAKA}%
\def\indexname{INDEKS}%
\def\figurename{Gambar}%
\def\tablename{Tabel}%
\def\pagename{Halaman}%
\def\glosariumname{GLOSARIUM}%
}

%------------------------------------------------------------]
% Define book's inputs
%------------------------------------------------------------
\gdef\@university{Universitas Syiah Kuala}
\gdef\@faculty{Fakultas Pertanian}
\gdef\@city{Darussalam-Banda Aceh}
\newcommand{\judulbuku}[1]{\gdef\@judulbuku{#1}}
\newcommand{\@judulbuku}{}
\newcommand{\subjudul}[1]{\gdef\@subjudul{#1}}
\newcommand{\@subjudul}{}
\newcommand{\penulissatu}[1]{\gdef\@penulissatu{#1}}
\newcommand{\@penulissatu}{}
\newcommand{\penulisdua}[1]{\gdef\@penulisdua{#1}}
\newcommand{\@penulisdua}{}
\newcommand{\penulistische}[1]{\gdef\@penulistische{#1}}
\newcommand{\@penulistische}{}
\newcommand{\penulisempat}[1]{\gdef\@penulisempat{#1}}
\newcommand{\@penulisempat}{}
\newcommand{\tahunterbit}[1]{\gdef\@tahunterbit{#1}}
\newcommand{\@tahunterbit}{}

%------------------------------------------------------------
% Define cover
%------------------------------------------------------------
\def\cover{%
	\newgeometry{a4paper,left=3.5cm,right=3cm,top=3cm,bottom=3cm}
	\thispagestyle{empty}%
	\pagenumbering{roman}
	\setcounter{page}{1}
	\begin{center}
		\begin{singlespace}
			\fontsize{18pt}{20pt}\selectfont\MakeUppercase{\Large{\bfseries\@judulbuku}}\par\nobreak
			\vspace{1cm}
			\fontsize{14pt}{16pt}\selectfont\@subjudul\par\nobreak
			\vspace{3cm}
			
			{\normalfont
				\textbf{Penulis}\\
				\vspace{0.5cm}
				\@penulissatu\\
				\@penulisdua\\
				\@penulistische\\
				\@penulisempat\\
			}
			\vspace{3cm}
			\vfill
			\includegraphics[width=0.25\textwidth]{image/logo_unsyiah.png}
			\vfill
			\vspace{2cm}
			{\normalfont
				\MakeUppercase{\normalfont\bfseries\@faculty}\\
				\MakeUppercase{\normalfont\bfseries\@university}\\
				\MakeUppercase{\normalfont\bfseries\@city}\\
				\MakeUppercase{\normalfont\bfseries\@tahunterbit}\\
			}
		\end{singlespace}
	\end{center}
}

%------------------------------------------------------------
% Preface
%------------------------------------------------------------
\def\preface{%
  \chapter*{\prefacename}%
  \vspace{0.2cm}
\addcontentsline{toc}{chapter}{Kata Pengantar}
}

%------------------------------------------------------------
% Acknowledgment
%------------------------------------------------------------
\def\acknowledgment{%
  \chapter*{\acknowledgmentname}%
  \vspace{0.2cm}
\addcontentsline{toc}{chapter}{Ucapan Terima Kasih}
}

%------------------------------------------------------------
% Nomenclature
%------------------------------------------------------------
\def\singkatan{%
  \chapter*{\nomenclaturename}%
  \thispagestyle{plain}
\addcontentsline{toc}{chapter}{\nomenclaturename}
}

%------------------------------------------------------------
% Glosarium
%------------------------------------------------------------
\def\glosarium{%
  \chapter*{\glosariumname}%
  \thispagestyle{plain}
\addcontentsline{toc}{chapter}{\glosariumname}
}

% Tabularization
\newcommand{\itab}[1]{\hspace{0em}\rlap{#1}}
\newcommand{\tab}[1]{\hspace{.2\textwidth}\rlap{#1}}

\AtBeginDocument{%
\if@doublesp%
\doublespacing%
\else\if@singlesp%
\singlespacing%
\else
\onehalfspacing%
\fi%
\fi
}

\AtBeginDocument{%
\if@langindo%
\selectlanguage{bahasa}%
\else
\selectlanguage{english}%
\fi
}

\endinput