%% The RPG-book class is used for writing long-form documents
%%It activates the rpg geometry, and overloads title pages and part pages to the theme-determined options

\RequirePackage {expl3}
\input{core/rpgversion.def} %% sets \RpgVersion and \RpgDate
\ProvidesExplClass{rpgbook}{\RpgDate} {\RpgVersion} { Book Template for RPG material }
% \begin{noindent}

\ExplSyntaxOn
\bool_new:N \__rpg_IsClass
\bool_set_true:N \__rpg_IsClass
\tl_new:N \__rpg_BaseClass
\tl_set:Nn \__rpg_BaseClass { extbook }

\tl_set:Nn \__rpg_ClassDefaults {font,background,sections,title}

\input {core/rpgoptions.clo}
\ExplSyntaxOn %% rpgoptions.clo turns expl3 syntax off at its end, which also turns it off here
\LoadClass{ \__rpg_BaseClass }



\RequirePackage{rpgtex}
\RpgThemeTitleMode{cover}
%
% % Set page geometry.
\RequirePackage {geometry}
%% from here on, lengths are applied whenever a theme is set (see \RpgThemeLengths)
\bool_gset_true:N \__rpg_LengthsActive
\__rpg_applyLengths:
% \end{noindent}
\ExplSyntaxOff
