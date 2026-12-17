%% The RPG-deck class collects many cards onto A4 pages, ready for printing

\RequirePackage {expl3}
\input{core/rpgversion.def} %% sets \RpgVersion and \RpgDate
\ProvidesExplClass{rpgdeck}{\RpgDate} {\RpgVersion} { Deck Template for RPG material }
% \begin{noindent}

\bool_new:N \__rpg_IsClass
\bool_set_true:N \__rpg_IsClass
\tl_new:N \__rpg_BaseClass
\tl_set:Nn \__rpg_BaseClass { article }

%% Decks are always laid out in a single column (the cards themselves are placed side by side)
\tl_new:N \__rpg_ClassDefaults
\tl_set:Nn \__rpg_ClassDefaults {title,font,background,sections,columns=1}

\input {core/rpgoptions.clo}
\ExplSyntaxOn %% rpgoptions.clo turns expl3 syntax off at its end, which also turns it off here
\LoadClass[a4paper] { \__rpg_BaseClass }

\RequirePackage[left=5pt,right=5pt,top=5pt,bottom=5pt]{geometry}

\RequirePackage{rpgtex}

%% Allows separate card files (with their own preambles) to be \input into the deck
\RequirePackage[subpreambles=true]{standalone}

%% Display every cardable rule environment as a card (by convention, their switches are named Use[X]Card)
\seq_map_inline:Nn \__rpg_CardSwitches
{
	\RpgSwitch{#1}{on}
}

\RpgThemeTitleMode{header}
\pagestyle{empty}

% \end{noindent}
\ExplSyntaxOff
