% MATLAB command window: input above the rule, output below.
\newcommand{\eigcheck}[2]{%
  \par\smallskip\noindent
  \begingroup
  \setlength{\fboxsep}{7pt}%
  \fbox{\begin{minipage}{\dimexpr\linewidth-2\fboxsep-2\fboxrule\relax}
    \small\ttfamily
    >> A = [#1];\\
    >> eig(A)\par
    \smallskip\hrule\smallskip
    ans =\par
    \hspace*{2em}\begin{tabular}{@{}r@{}}#2\end{tabular}
  \end{minipage}}%
  \endgroup\par
}

\newcommand{\checkEigA}{\eigcheck{1 1j 0; -1j 2 1; 0 1 4}{0.3004\\2.2391\\4.4605}}
\newcommand{\checkEigB}{\eigcheck{1 1j; -1j 1}{0\\2}}
\newcommand{\checkEigC}{\eigcheck{0 2; 2 0}{-2\\2}}
\newcommand{\checkEigD}{\eigcheck{-1 1; 1 -2}{-2.6180\\-0.3820}}
