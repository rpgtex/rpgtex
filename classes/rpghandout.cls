%% The RPG-handout class is used for short-form documents
%% It activates the rpg geometry, but unlike rpgbook, does not activate elaborate title or part pages

\RequirePackage {expl3}
\input{core/rpgversion.def} %% sets \RpgVersion and \RpgDate
\ProvidesExplClass{rpghandout}{\RpgDate} {\RpgVersion} { Handout Template for RPG material }
% \begin{noindent}

\bool_new:N \__rpg_IsClass
\bool_set_true:N \__rpg_IsClass
\tl_new:N \__rpg_BaseClass
\tl_set:Nn \__rpg_BaseClass { extarticle }

\tl_new:N \__rpg_ClassDefaults
\tl_set:Nn \__rpg_ClassDefaults {font,background,sections,title}

\input {core/rpgoptions.clo}
\ExplSyntaxOn %% rpgoptions.clo turns expl3 syntax off at its end, which also turns it off here
\LoadClass { \__rpg_BaseClass }

\RequirePackage{rpgtex}

%% Handouts use the simple title, rather than a cover page
\RpgThemeTitleMode{header}

% Set page geometry
\RequirePackage {geometry}
%% from here on, lengths are applied whenever a theme is set (see \RpgThemeLengths)
\bool_gset_true:N \__rpg_LengthsActive
\__rpg_applyLengths:

% \end{noindent}
\ExplSyntaxOff
