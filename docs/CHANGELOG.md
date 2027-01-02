# Changelog

<!-- All notable changes to this project will be documented in this file. -->

The format is based on [Keep a Changelog](http://keepachangelog.com/en/1.0.0/)
and this project adheres to [Semantic Versioning](http://semver.org/spec/v2.0.0.html).

## [unreleased]

### Translations & Strings
* Languages written in other scripts are supported, and Russian, Ukrainian and Greek are restored, with core and dnd translations (**made by an LLM, and not yet checked by a speaker**). The bundled themes' font families only cover the Latin alphabet: in these languages, each one is replaced by Libertinus Serif or Libertinus Sans, which follow the language even within a paragraph ([#22](https://github.com/rpgtex/rpgtex/issues/22))
* `\RpgStringDeclareLanguage` and `\RpgStringDeclareDialect` take an optional script (`\RpgStringDeclareLanguage[cyrillic]{russian}`), which is `latin` by default; a dialect uses its parent's unless it gives its own
* The number of digits a number needs before `\RpgNumber` groups it now follows the language: 4 in English (1,500), but 5 in Polish, Spanish and Hungarian, which leave four-digit numbers ungrouped (1500, but 15 000). A count set with `\RpgNumberSetDigits` still overrides it
* `\RpgDice` accepts the current language's dice letter as well as `d`, in either case: in German, `\RpgDice{1W6}` and `\RpgDice{1w6}` work, as well as `\RpgDice{1d6}`. The accepted letter is the language's `dice-letter` string, so no further setting is needed
* Added `\RpgStringNumberGrouping{language}{digits}` (and `\grouping{digits}` within `\RpgStringBlock`), which sets a language's number grouping. Like the plural rule, it is not a string, so a language which does not set one quietly uses English's
* Added the `list-separator` string, which separates items that may themselves contain commas (`;` in English, `·` in Greek, where `;` is the question mark). The dnd statblocks use it between the senses and the passive Perception, and between the damage and condition immunities
* Spanish separates groups of digits with a thin space (33 000), as the RAE recommends, rather than a full stop (33.000)
* The dnd theme's `portuguese` strings are spelt as European Portuguese (`bónus`, `livra-se`, `num`), to match the core strings, and the Brazilian spellings (`bônus`, `se livra`, `em um`) are set for `brazilian`. Previously a `portuguese` document mixed Brazilian text with European ordinals
* Corrections to the dnd translations from a review of each language: 'passive Perception' has a lower-case adjective again outside English, German, Greek, Turkish and Hungarian; the lair experience points have no comma before 'or' where the language uses none; the Italian labels follow the official Italian SRD 5.2.1 (`Lingue`, `nessuna`, `Attrezzatura`, `SALV`, `Attivazione`); German prints '–' for no languages, as the official German SRD 5.2.1 does; and the challenge line is corrected in Latin, shortened in Dutch, and uses `ND` in Portuguese (which also used `Desafio` for legendary defiance)
* The Polish and Czech dnd strings keep one-letter words (such as `w`, `z` and `v`) with the word after them, as those languages' typesetting requires, rather than leaving them at the end of a line

* Every string has a card form, used in place of its text within an `RpgCard`, so that cards can use shorter wording than the page. It is given as an optional last argument: `\RpgStringDeclare{spell/higher-levels}{Using a Higher-Level Spell Slot}[Upcasting]`, and likewise for `\RpgStringSet` and `\set` in `\RpgStringBlock`. Without it, the card form is a copy of the text, so existing translations need no change; an empty card form (`[]`) prints nothing on a card. The new starred forms `\RpgStringSet*` and `\set*` set the text alone, keeping the card form the string already has (for dialects, and for documents rewording a theme's text). `\RpgStringUseCardMode` gives the card forms for the rest of the current group, as every `RpgCard` does
* dnd spell cards head their upcasting paragraph `Upcasting`, rather than `Using a Higher-Level Spell Slot`, and leave out the list of classes

### Breaking Changes
* rpgtex needs LaTeX 2023-11-01 or later (TeX Live 2023 with its final updates, or newer), which brought the `e`-type expl3 functions it uses; older releases fail with hundreds of errors. This was always the case, but rpgtex now says so, with `\NeedsTeXFormat`, and the compile tests check TeX Live 2023 as well as the latest
* rpgtex no longer locates its own folder: everything it reads (its code, themes, strings, images and fonts) is found by TeX's search. `\RpgPackagePath`, `core/rpg-config.cfg` and `scripts/configure-rpgtex` are removed, `rpglatex` no longer passes the path in, and the `themepath` option is empty by default
* The themes' fonts are in a folder of their own at the top of rpgtex, `fonts/`, and are loaded by file name, with no `Path`, as other packages' fonts are: XeTeX and LuaTeX look for fonts only in the TeX trees' `fonts/` folders. The `.tds.zip` installs them there. A clone of the repository needs two links: the repository to `TEXMFHOME/tex/latex/rpgtex`, and its `fonts/` to `TEXMFHOME/fonts/opentype/rpgtex`. The Overleaf bundle adds its `fonts/` to the font search in its `latexmkrc`
* The scifi theme's Fira Sans (Light and Medium, the small capitals of `\jura`) is no longer bundled: the files were the same as those in TeX Live's `fira` package, which is now needed
* A theme's entry file is now `<name>.rpg.tex` rather than `<name>.cfg` (`themes/dnd/dnd.rpg.tex`), so that editors treat it as TeX and it is found by name wherever it is installed (see below). A theme of your own must rename its `.cfg`
* The `Royal` package (`cfr-initials`) is no longer loaded: it was only there for the `dnd` theme's drop caps, which now use Kp Roman. A document which uses `\Royal` itself should load it with `\usepackage{Royal}`
* The `hang`, `relsize` and `adjustbox` packages are no longer loaded by the core, but by the themes which use them: `dnd` loads all three, and `scifi` loads `adjustbox`. A document which uses them itself (such as `\larger`, or the `hangingpar` environment) should load them with `\usepackage`
* The dnd theme's colour cycle is removed, with `\RpgSetPHBColors`, `\RpgSetDMGColors`, `\RpgThemeSetColorCycle` and `\RpgAdvanceColors`: the 2024 books no longer change the colour of sidebars and tables from part to part (the cycle belongs to the 2014 look, and moves to a 2014 variant theme). The 2014 colours it used are removed too: `BrGreen`, `PhbLightGreen`, `PhbLightCyan`, `PhbMauve`, `PhbTan`, `DmgLavender`, `DmgCoral`, `DmgSlateGray` (and `DmgSlateGrey`), `DmgPatina`, and the 2014 page colour `Papyrus`. `BrTan` is renamed `DndTan`, and `FooterGold` is now just the theme's `FiligreeColor`
* `\RpgSetDndPaper` is removed, since the dnd theme's paper texture is now on by default. To leave it out, use `bg=print`, or `\RpgThemePaperImage{}` to keep the flat colour
* `\RpgSetThemeColor` now changes only the colours which the theme links to `ThemeColor` (see `\RpgThemeSetLinkedColors`). The default and scifi themes link `TipColor`, `SidebarColor` and `TableColor`, as before; the dnd theme links none, so there it warns and changes nothing else: set `SidebarColor` and the others directly with `\colorlet`
* The `dnd` theme's body font is now Libertinus Serif (`\libertinus`), in place of TeX Gyre Bonum (`\gyreBonum`, removed): it is the closest font in TeX distributions to the 2024 books' body font. It is scaled to set as many words to a line as before, so documents reflow only slightly. Run-in headings (`\paragraph`, `\subparagraph`) use its semibold, as the books' are lighter than bold. It covers Cyrillic and Greek, so the body text no longer falls back to another font in Russian, Ukrainian or Greek, and its small capitals are its own (EB Garamond is no longer used)
* In a two-column document, `RpgStat*` and `RpgTactics*` now float (`tb`) unless given a `float` placement (a new property of `RpgTactics`); `float=h` places them in the text, in a `cuted` strip, as it was before. The strip fails when the columns above it hold statblocks or other unbreakable boxes
* The deprecated options of `\RpgStatSaveEffect` (`\save`) are removed: `text` (use `before-text`), and `custom-origin` and `custom-shape` (use `custom-target`). Documents which use them now fail with an unknown-key error
* Text inside boxes now follows the `justified` option, as the text on the page always has: it is ragged right by default, as in the published fifth-edition books, and justified only with `justified`. LaTeX sets the inside of every box justified unless told otherwise, so statblocks, the abstract and the public text of a visible secret were justified in every document, and cards were ragged even in a justified one. The page and every `tcolorbox` now use `ragged2e`'s `\RaggedRight`, which keeps the right-hand edge more even than `\raggedright`
* The classes set `\raggedbottom`: columns and pages end where their text does, rather than being stretched to the bottom of the page, as in the published books. A column holding little more than a statblock or other box no longer has a large gap above it. Set `\flushbottom` after `\documentclass` to stretch them again
* A float on a page of its own (one too tall for the top or bottom of a page of text, such as a full-page statblock) is placed at the top of that page, as in the published books, rather than in the middle
* The classes put an ordinary space between sentences (`\frenchspacing`), as the published books do, rather than TeX's wider one, which also widened the space after abbreviations (`5 ft. or range`). `\nonfrenchspacing` after `\documentclass` restores it. `polyglossia` sets the spacing again at every change of language, using the wider space for most languages, so with it, set the spacing per language: `\PolyglossiaSetup{english}{frenchspacing=true}`
* Words are now hyphenated occasionally (`\hyphenpenalty` is 300), at about the rate of the 2024 books, rather than never. Set `\hyphenpenalty=10000` after `\documentclass` to forbid it again. The settings which stretch a line's spaces rather than let it run into the margin (`\tolerance` and `\emergencystretch`) now apply only to justified documents, where they belong: in ragged text, they made some lines needlessly short. A document in a language other than English should load `babel` or `polyglossia`, so that its words are hyphenated by their own rules (`\RpgSetLanguage` sets only the strings)
* dnd spells follow the 2024 layout. The header gives the level before the school (`Level 3 Evocation`, rather than `3rd level Evocation`), followed by the classes from the new `class` (or `classes`) property, in brackets: `Level 3 Evocation (Sorcerer, Wizard)`. The defaults are the 2024 forms: `Action` (rather than `1 action`), `Self` (rather than `self`) and `V, S, M` (rather than `VSM`). The upcasting paragraph is headed `Using a Higher-Level Spell Slot` (rather than `At higher levels`), and reads `The damage increases by 1d6 for each spell slot level above 3.`, or `for every 2 spell slot levels` with `\RpgSpellUpcast`'s optional levels (rather than `for every spell level above 3rd used to cast this spell`). The `area` property is kept, but the 2024 books give the area in the spell's text instead. The strings `spell/level-header`, `spell/upcast` and `spell/higher-levels` take new text, and `spell/classes` is new
* dnd magic items follow the 2024 layout: the line beneath the name gives the type, then the rarity, then the attunement in brackets, with no full stop: `Weapon (Any Sword), Rare (Requires Attunement by a Paladin)`, rather than `Rare weapon (any sword). Requires attunement by a paladin.` Cards keep their layout, with the type and rarity in the new order. The `item/rarity-type` and `item/attunement` strings take new text (and `item/attunement` has a card form without the brackets)
* dnd chapter headings follow the 2024 Player's Handbook: centred, with the label (`CHAPTER 5`) in small capitals on a line of its own above the name, both in Kp Roman bold and `TitleRed`, without the contour; a gold hook either side of the label, and a gold rule with a central cup beneath the name, drawn in TikZ in the footer's colour (`FooterLine`). The label has its own font, `chapter-label`
* dnd unnumbered chapters (`\chapter*`, the contents) follow the 2024 Player's Handbook's index: the name and rule without the label or its hooks, with the name where a numbered chapter's sits
* dnd sidebars and tips are peach (`NotePeach`, #E8D7C4), as in the 2024 books, and tables are coloured by purpose: `TableColor` is `ClassTable` (pale blue, #DAE8ED), and `color=ItemTable` (peach) or `color=EquipmentTable` (warm grey) colours a single table. These replace the 2014 colours that changed from part to part
* The dnd theme's page is the 2024 books' paler parchment (`Parchment`, #F1EEE8) rather than the 2014 books' tan, #F1E6D2.
* dnd pages have the paper texture by default (left out in print mode), at 150 dpi, which makes it about a fifth of the size
* The dnd theme's paper texture is new: rpgtex's own, generated from seeded noise by `scripts/make-paper` and tinted to the theme's page colour, in place of the texture inherited from the original template, whose terms did not allow it to be redistributed as it was
* dnd statblocks take the 2024 Player's Handbook's colours: a background only a shade off the page (`StatblockBackground`, #F4F0EB, in place of tan #FDF1DC) and greyer ability cells, with mauve modifiers and saves
* dnd sidebar text is as large as the body text and on its line pitch, with a larger title, as in the 2024 books (it was set about 10% smaller, on lines closer together)
* dnd tips take the sidebar's text sizes, and tips and narration boxes are on the body's line pitch (they set their own, tighter and looser respectively)
* dnd narration boxes are the 2024 read-aloud blue (`NarrationBlue`, #DAE8ED, with `NarrationRule` side rules and corner dots, #A3C3CD), after Homebrewery's 2024 style, in place of the 2018 Basic Rules' cream and red
* A dnd class's art page has a gold frame inset from the page's edges, with its subtitle on a translucent gold band that fades at its ends, and its name and subtitle outlined in black, as in the 2024 books
* The dnd running footer is lowercased, so that its small capitals set the whole chapter mark at one height (CHAPTER 3 | CHARACTER CLASSES), as in the 2024 books
* dnd tables are spaced as in the 2024 books: lines within a cell are closer (11.5pt apart, from 14pt), and rows further apart (15pt, from 14pt), with `table-row-stretch = 1.3`
* dnd numbered lists are labelled `1:` in the run-ins' weight, with no space between items, as in the 2024 books; the subsection rule is heavier (1.5pt)
* The dnd contents follow the 2024 books (new file themes/dnd/toc.rpg-theme.tex): a plain title, three columns, and small entries in TitleRed, each with a dotted leader up to its page number; chapter entries in bold (`Chapter 1: Name`, `Appendix A: Name`), sections flush left, and subsections listed and indented (`tocdepth` 2)
* dnd drop caps follow the 2024 Player's Handbook: three lines deep, in Kp Roman bold (the headings' family) rather than the decorative Royal initials, filled with a gold gradient (`DropCapTop` to `DropCapBottom`) within a thin darker outline (`DropCapOutline`), drawn in TikZ; the rest of the first line is in small capitals, and the letter sits 6pt from its text
* The dnd theme's paragraph indent is lighter, 9.5bp rather than 1em of its body font (12pt), as in the 2024 books (set with `\RpgThemeLengths{par-indent = 9.5bp}`)
* The dnd theme's lines are 13pt apart rather than set solid at 12pt, closer to the 2024 books' more open page (set with `\RpgThemeLengths{line-spread = 1.0833}`). Everything set in the normal line spacing follows, statblocks included, which brings them closer to the 2024 Monster Manual's. Documents grow by about 8%
* dnd spells space their labelled lines (Casting Time, Range…) as the body's, and leave about half a line more before the spell's text, as the 2024 books do
* The dnd theme's section headings are smaller, and closer to their text, as in the 2024 books: sections, subsections and subsubsections are set at 21pt, 16pt and 13pt (rather than `\Huge`, `\huge` and `\Large`), and sections and subsections have less space above and below them. Documents reflow
* The dnd theme sets the body text of tables, tips, sidebars and narration, and a spell's casting time, range, components and duration, at the same size (10.5pt, rather than `\small` and the body size), matching the 2024 books, where they are as large as the body text. Statblocks are unchanged. These take more room, so documents reflow
* The dnd theme's `\paragraph` headings are upright, rather than italic, so that they differ from `\subparagraph` headings
* The dnd theme sets description lists as the 2024 books' lists of what players do: each name in semibold, with a full stop added (so `\item[Make a Character]`, not `\item[Make a Character.]`), run into its text, with the rest of the item hanging beneath it; no space between the items, and a little around the list. The theme's own lists (statblock details, a spell's casting time and range) are unchanged
* The dnd theme's footer follows the 2024 books, in place of the 2014 scroll: two thin gold rules along the foot of the page, fading out towards the middle, which curl and sweep off the page at the spine, and rise into a ring around the page number at the outer edge. The running head (`Chapter 1 | Name`) is set beside the page number in small capitals rather than capitals, and both are in dark red (the new `FooterColor`) at 10.5pt, rather than in gold at `\scriptsize`. The lines are in the new `FooterLine`; `FooterGold` now only colors the filigree. The footer is drawn for the page, so it fits A4 and US Letter alike
* In text mode, the names of dnd spells, feats and magic items have a faint rule above them, as in the 2024 books, drawn by the new `\RpgRuledHeading` (see below). The rule and the name are never split by a page or column break, nor the line beneath the name (a spell's level, a feat's category, a magic item's type) from the text after it. Cards are unchanged
* `\RpgCantripScaling` follows the 2024 wording, a sentence rather than a table: `*Cantrip Upgrade.* The damage increases by 1d10 when you reach levels 5 (2d10), 11 (3d10), and 17 (4d10).` It now takes the number of dice, their sides and the dice added at each tier, and computes the rest: `\RpgCantripScaling{1}{10}{1}`, where it was `\RpgCantripScaling{1d10}{2d10}{3d10}{4d10}`. **Old calls do not give an error, but print nonsense**, so must be changed. The optional argument now replaces the start of the sentence (`The damage increases by 1d10`), rather than naming the table's row. Upgrades of other kinds (such as more beams) are written by hand, after `\subparagraph{Cantrip Upgrade}`. The strings `spell/scaling-level`, `spell/scaling-column` and `default/scaling-header` are removed, and `spell/cantrip-scaling` takes new arguments
* Outside statblocks, the dnd theme's `\RpgDice` prints the roll alone (`2d6 + 3`), as the 2024 books do in spells, magic items and other rules for players, rather than its average followed by the roll (`10 (2d6 + 3)`). Statblocks still print the average. Use `\RpgDice[mean]{2d6+3}` for an average elsewhere, such as the damage of a trap, or `\RpgDiceDefault{mean}` to restore it for a whole group or document
* The `innate` option of the dnd theme's `RpgStatSpells` is removed. It printed `without requiring components`, but the 2024 statblocks use three phrasings, of which `requiring no Material components` is by far the most common: use `no-components=material`, `somatic-material` or `all` instead
* The homebrew Legendary Defiance is removed from the dnd theme: the `defiance` option of `\RpgStatLegendarySection`, `\RpgStatLegendaryDefiance`, and the `legendary/defiance` and `legendary/defiance-name` strings. It is not part of the 2024 rules
* `\RpgSetTheme` finds a theme by name anywhere TeX searches: `\RpgSetTheme{mytheme}` looks for `mytheme/mytheme.rpg.tex` in the theme path (if one is set), then for rpgtex's own `themes/mytheme/mytheme.rpg.tex`, then for `mytheme/mytheme.rpg.tex` beside the document and in the TeX trees (such as a theme installed in `TEXMFHOME`), and finally takes the argument as the path of the file. The error for a missing theme lists the places looked in
* rpgtex is released as `rpgtex.tds.zip` (built by the new `scripts/make-tds-zip`), laid out in the TeX Directory Structure: unzip it into a TeX tree, such as `TEXMFHOME`, to install rpgtex. It is also the form CTAN takes
* `\RpgSetTheme` can only switch, in the document body, to a theme named in the preamble: one set there, or declared with the new `\RpgDeclareTheme{theme, …}`, which loads what the themes need (packages, TikZ libraries) without setting them. Switching to any other theme is an error. A theme set in the preamble only brings in the themes it builds on, not the right to switch to them: `\RpgSetTheme{dnd}` does not allow switching to `default` unless `default` is declared too. A theme cannot undo everything the theme before it did, so switching part-way through a document is only intended for showing themes side by side (as the documentation does): switch after a `\clearpage`, and use each theme's environments only while it is active
* Loading a theme removes the properties of every rule environment, returns their formats to the plain fallback, and removes the environments the previous theme created (such as `RpgTactics`), rather than leaving them behind. A document which adds its own properties must do so after setting the theme
* `\RpgStatLegacyMode`, which gave dnd statblocks the 2014 appearance, is removed, with the `StatblockRibbon` color it used. The dnd theme follows the 2024 books; the 2014 look is to return as a theme of its own, derived from dnd
* The `opacity` option of cards is removed: cards are opaque, as they are meant for print. For a see-through card, tcolorbox's own keys still work as card options: `enhanced jigsaw, opacityback=0.5`
* The dnd theme's sans-serif (`\gillius`, used in statblocks, subtitles, tables, tips, sidebars and narration) is now GilliusRpg, distributed with the theme in `themes/dnd/fonts`. It is Gillius ADF No2 with the letters it lacked added (it had none beyond Latin-1, so Czech, Polish, Turkish and Hungarian text lost letters such as č, ą, ğ and ő), Lato Heavy as its bold (Gillius's own was too light to stand out), and EB Garamond's small caps. Gillius also joined every ae and oe into æ and œ (so 'Faerie' printed as 'Færie'), which it no longer does. Its minus sign, a copy of its hyphen, is redrawn at the width and height of its plus, so that −1 lines up with +0. It is built by `scripts/make-gilliusrpg`; the `gillius` and `lato` packages are no longer needed
* The `dnd` statblocks follow the 2024 appearance (#21). Documents still compile unchanged, but look different:
  * The name is followed by a plain rule across the text, then the size, type and alignment, and the tapered rules between the parts of the header are gone. `\RpgStatLine` now draws this plain rule, rather than the tapered one. In a `twocolumn` statblock, these sit above the columns, across the whole box
  * Statblocks are set in a sans-serif (Gillius), as the 2024 books' statblocks are; and trait and action names have a font element of their own, `action` (`\RpgFontAction`)
  * The ability table is the printed 2024 one: three blocks side by side, each of a physical ability above a mental one (Strength and Intelligence, Dexterity and Wisdom, Constitution and Charisma), each row giving the ability (in small capitals, `Str`) with its score centred at the right of the same cell (so that the scores of a block line up), then its modifier and its save (the modifier, if the creature is not proficient), in tinted cells of new colors (`StatblockAbilityPhysical`, `StatblockAbilityPhysicalMod`, `StatblockAbilityMental`, `StatblockAbilityMentalMod`, and `StatblockAbilityLabel`). Its rows, and the space above and below it, are spaced as in the 2024 Monster Manual
  * The frame is a double line in grey (`StatblockFrame` is now `7F7778`), as in the 2024 books, rather than a single thick line in a pale shade of `StatblockRule`. The `color` property still tints the frame, and `frame-color` still sets it. The MOD and SAVE labels (`StatblockAbilityLabel`) are the same grey
  * Negative modifiers, saves and bonuses are printed with a true minus sign (−1), rather than a hyphen (-1)
  * The header shows AC and initiative on one line, then HP, then speed, and the initiative score is shown after the bonus (`+7 (17)`)
  * `initiative` takes a list of `proficient` or `expert` (or `proficiency`, `expertise`; adding the proficiency bonus, or twice it), `advantage` or `disadvantage` (+/- 5 to the score), and a whole-number bonus, such as `initiative={expert, advantage}` or `initiative=+7`. Anything else is printed as written, with no score
  * Attacks follow the 2024 wording: `*Melee Attack Roll:* +5, reach 5 ft. *Hit:* 6 (1d6 + 3) Slashing damage.` The bonus comes before the reach or range, without `to hit`; `On Hit:` is now `Hit:`; and weapon and spell attacks look the same, so `type=spell` has no visible effect (`\spellattack` still marks a spell with its symbol). The strings `attack/melee`, `attack/ranged`, `attack/both` and `attack/to-hit` are replaced by `attack/label-melee`, `attack/label-ranged`, `attack/label-both` (the italic label), and `attack/reach`, `attack/range` and `attack/reach-or-range` (the bonus and distance); `attack/damage-plus` takes a third argument, its condition
  * Saving throws follow the 2024 wording: `*Dexterity Saving Throw:* DC 15, each creature in a 60-foot Cone. *Failure:* 10 (3d6) Poison damage. *Success:* Half damage.` The areas are the 2024 ones (`cone`, `cube`, `cylinder`, `emanation`, `line` and `sphere`), with a sphere and cylinder sized by their radius, and a line by its length and its new `width` (`a 60-foot-long, 5-foot-wide Line`). `self` is now another name for `emanation` (`a 10-foot Emanation originating from the basilisk`). An `origin` is now part of the same sentence (`centered on a point within 120 feet`), rather than a sentence of its own before it (`Choose a point within 120 feet.`). The strings `save/must-make`, `save/must-make-plural`, `save/choose`, `save/all-creatures`, `save/all-enemies` and `save/self` are replaced by `save/label`, `save/dc-target`, `save/each-creature`, `save/each-enemy`, `save/emanation`, `save/cylinder`, `save/centered-on` and `save/originating-from`; the area strings take a plain number, and add the unit themselves
  * Legendary actions follow the 2024 wording: the heading is plain `Legendary Actions`, and the uses begin the explanation (`*Legendary Action Uses:* 3 (4 in Lair). Immediately after another creature's turn, the lich can expend a use …`). The uses in the lair (one more) are shown when the statblock has `lair` set. The label and the number of uses are in bold italics, where the books use plain italics, so that the number stands out in the theme's lighter note font. Legendary Resistance is `(3/Day)`, or `(3/Day, or 4/Day in Lair)` with `lair`, and begins `If`. The `legendary/title` string no longer takes the uses, `legendary/intro` takes them as its first argument, and `legendary/uses-label`, `legendary/uses-lair` and `legendary/resistance-name-lair` are new
  * An action's legendary cost is only shown when it is given: `\action{Move}` and `\save{…}` no longer show `(1 action)` in a legendary section, since the 2024 rules give no costs. `\action[2]{…}` still shows `(2 actions)`
  * The mythic section's explanation is reworded (`While its mythic trait is active, the wyrm has the following traits, and can use the following actions as Legendary Actions.`), as is the default mythic trait
  * Reactions follow the 2024 wording: `Parry. *Trigger:* The bandit is hit by a melee attack roll. *Response:* The bandit adds 2 to its AC.` The trigger is no longer in brackets, and should be written as a sentence (a full stop is added if it is missing). The `reaction-trigger` string is replaced by `reaction/trigger` and `reaction/response`. A save can be a reaction, with the new `trigger` option of `\save`, which gives the 2024 form: `Unnerving Mask. *Trigger:* A creature the devil can see starts its turn within 30 feet of it. *Response—*Wisdom Saving Throw: DC 15, the triggering creature. *Failure:* …`. Its lead-in is the new `reaction/response-save` string
  * Spellcasting follows the 2024 wording: `The lich casts one of the following spells, using Intelligence as the spellcasting ability (spell save DC 20):`, with the lists labelled `At Will:` and `2/Day Each:`, set flush with the text after a small gap, with any further lines indented. The save DC and the attack bonus are in brackets, and either can be left out with the new `no-save` and `no-attack` flags (the 2024 statblocks always give the DC, but only give the attack bonus when a spell makes an attack roll). The slot lists (`\level`) are kept, as a variant, and labelled `Level 3 (2 Slots):` rather than `3rd level (2 slots):`. The default `recharge-time` is `Day`. The strings `spell/intro` (which takes new arguments), `spell/no-material`, `spell/no-somatic-material`, `spell/no-all`, `spell/details`, `spell/save-dc` and `spell/attack` replace `spell/intro`, `spell/innate` and `spell/bonus`
  * Distances use the 2024 unit: `5 ft.`, rather than `5ft` (the English `distance-unit` string is `~ft.`, and the default speed `30 ft.`). A distance which already ends with its unit is left as it is, with or without a full stop, so `reach=10ft` still works
  * Dice expressions space their modifier and use a true minus sign: `6 (1d6 + 3)` and `1 (1d4 − 1)`, rather than `(1d6+3)` and `(1d4-1)`. This applies to both of the dnd theme's dice formats (see below)
  * The default damage types are capitalised, as in the 2024 books: `Bludgeoning` and `Slashing`
  * The details follow the 2024 wording: skills without brackets (`Stealth +6`), in alphabetical order of their printed names (ignoring accents), with expertise among the rest, rather than expertise first and the others in the order given; `Vulnerabilities`, `Resistances` and `Immunities` (without `Damage`), with the damage and condition immunities on one line, separated by a semicolon; senses joined to the passive Perception with a semicolon (`Darkvision 60 ft.; Passive Perception 13`); a `Languages` line which is always shown (`None`, if there are none); and the challenge line as `CR 5 (XP 1,800; PB +3)`. The labels and wording are updated in every language

### New Features
* When a theme's font file can't be found (most often because rpgtex's fonts weren't installed with it), there is one error naming the font and saying how to install them, in place of dozens from fontspec
* `font=false` turns rpgtex's fonts off: themes keep their font styles (sizes, weights, colours) but in LaTeX's standard fonts, and a document builds with pdfLaTeX (`\documentclass[font=false]{rpgbook}`). So a theme's font `-family` keys choose the typeface (and may use fontspec-only commands, skipped without fonts), and its `-style` keys everything else. Every flag option or key (`font`, `background`, `noemph`, a statblock's `no-save` and so on) now also takes `true` or `false` (or `on`/`off`, `1`/`0`), which is how a class's default can be turned off; anything else is an error naming the key
* dnd has `RpgClass` and `RpgSubclass` environments (new folder themes/dnd/class), for a class as the 2024 Player's Handbook sets it. `RpgClass` prints the opening (given an `image`, a full page of art with the name and `subtitle`, entered in the contents; otherwise a section), the framed Core Traits table (keys `primary-ability`, `hit-die`, `saves`, `skills`, `weapons`, `tools`, `armor` and `equipment`), and the features table, floated to the top of the next page. In its body, `\classfeatures[keys]` prints the Becoming a … and Class Features boilerplate (keys `multiclass`, or `multiclass-line` for a class which words it otherwise), and `\feature{level}{name}` opens each feature; `\feature*` gives a feature with no heading, for the table only. The table's Class Features column is filled from the `\feature`s written in the body, in one run (one given by an author's own command is missed, and warns); the class's own columns are given by `columns = {Rages = {2,2,3,...}, ...}`, and `spell-slots = full` or `half` adds a full or half caster's slots. `RpgSubclass` (key `subtitle`) may stand alone or sit within a class, whose table passes over it; its `\feature`s print their headings only. Only the classes and their subclasses are entered in the contents
* dnd has an `RpgSpecies` environment (new file themes/dnd/species.rpg-theme.tex), for a species as the 2024 Player's Handbook sets it: the name as a subsection, the description, then `\speciestraits[keys]`, which prints the traits' header (the ruled `Dwarf Traits` heading, the `Creature Type`, `Size` and `Speed` lines, and `As a Dwarf, you have these special traits.`), with the traits following as `\subparagraph` run-ins. Its keys are `type`, `size` and `speed` (Humanoid, Medium and 30 feet by default), `article` (`an` for an Elf) and `intro`, which replaces the line introducing the traits; a species without `\speciestraits` gives a warning
* A dnd spell without a `school` gives a warning, as every spell in the books has one; `school={}` leaves it out deliberately, with no warning. Any school can be given, including an author's own (Chronomancy)
* The classes take a `papersize` option, `a4` (the default) or `letter`, in place of the fixed A4 page: `\documentclass[papersize=letter]{rpgbook}`. It replaces setting `\geometry{letterpaper}` after the class
* `\RpgStringRegisterFile` registers a file of translations, to be read only when its language is first used. The core strings and the dnd theme now register their translations, so a document reads only the languages it uses: an empty dnd document compiles about 0.2 seconds (16%) faster
* Statblocks typeset about 20% faster: the ability table no longer uses `tabularx`, which typeset every cell several times
* Cards are drawn about 20% faster
* A card may have any number of footnotes, rather than only one: they are marked with the card's `footnote` symbol, repeated once for each (`*`, `**`, `***`). Footnotes inside a table on a card (such as an `RpgTable`) are no longer repeated by the table's trial runs
* dnd feats show the 2024 category line beneath their name, such as `General Feat (Prerequisite: Level 4+, Dexterity 13+)`, on the page and on cards. On the page, the line beneath the name of a spell, magic item or feat is set alike, in the new `entry-subtitle` font element (small italic, which looks like the 2024 books' lighter italic), with the same space above the body, whose first paragraph is not indented. The flags `origin`, `general`, `fighting-style` and `epic` give the four categories of the 2024 rules, with their standard prerequisites; `category` gives one of the author's own; a feat with neither is a General feat. Giving more than one flag is an error
* In a two-column document, an abstract (`RpgAbstract`, `abstract`, `summary`) which is not at the top of a page now gives a warning: it is placed in a `cuted` strip, which is only safe there
* `\RpgDice` takes an optional format, from those the theme provides (`\RpgDice[mean]{2d6}`), and `\RpgDiceDefault{format}` sets the format used when none is given, until the end of the current group. Every theme has `plain`; the dnd theme adds `mean`, which its statblocks use by default
* dnd statblocks can use a narrow ability table, of two blocks of three rows (Strength, Dexterity and Constitution beside Intelligence, Wisdom and Charisma), with the new `UseNarrowStats` switch. Statblock cards always use it, as the printed table does not fit on a card
* Added `\RpgProvideSwitch{name}[value]`, which creates a switch only if it does not already exist, leaving an existing one (and its value) as it is
* Added `\RpgRule`, which draws the theme's decorative rule across the line (a plain line, by default). The dnd theme draws the faint rule of the 2024 books, in the new color `RulerColor`, and adds `\RpgRuledHeading[skip]{name}`, which places it above a `\subsubsection`, as for the traits of a species
* dnd statblocks have ability styles, which set the colors of the ability table, chosen with `\RpgStatAbilityStyle{name}` until the end of the current group. `default` is the table of the 2024 books; `scale`, which the official books do not use, colors each row by its modifier (brown below +0, through beige, to green and blue above), so that a creature's strengths and weaknesses stand out, and fades the saves in which the creature is not proficient
* dnd spellcasting has a `no-components` key, for the three 2024 phrasings (`material`: `requiring no Material components`; `somatic-material`; and `all`), and `no-save` and `no-attack` flags
* dnd saving throws have a `failure-or-success` key, for an effect whatever the result (`*Failure or Success:* …`), and `width` and `height` keys, for lines and cylinders
* dnd attacks have a `plus-when` key, for additional damage that only applies sometimes. It follows a comma, as the 2024 books write it: `Piercing damage, plus 2 (1d4) Slashing damage if the attack roll had Advantage`
* dnd statblocks have a `gear` line (shown after the immunities), and a `lair` flag, which adds the experience points in the creature's lair to the challenge line (`XP 33,000, or 41,000 in lair`), computed as those of a challenge rating one higher or given with `lair-xp`. `vulnerabilities`, `resistances` and `immunities` (or `immunity`) are aliases of the damage keys, to match their labels
* Added `\RpgThemeFamilyFallback{command}{scripts}{font}[options]`, which chooses the font that replaces one of a theme's font families in languages written in other scripts (such as `\RpgThemeFamilyFallback{\gillius}{cyrillic}{PT Sans}`). A theme or a document may use it, and the font is only loaded the first time it is needed
* `RpgTable` accepts any column specification that `tabularx` does, and still styles the header row: columns with arguments (`p{3cm}`, `m{...}`, `w{c}{2cm}`), `@{...}`, `!{...}`, `<{...}`, repeats (`*{3}{c}`), any number of `>{...}`, and column types made with `\newcolumntype` (including ones with arguments). Previously only plain letters, rules and a single `>{...}` worked: anything else with braces gave a stream of errors, and a second `>{...}` column was left out of the header style. The specification is now read by a parser rather than a regular expression, which is also about 17 times faster

### Theme Design
* rpgtex's own theme and translation files are renamed `*.rpg-theme.tex` and `*.rpg-strings.tex` (from `*.theme.tex` and `*.strings.tex`), matching the core's `*.rpg-code.tex`, so that their names are rpgtex's own, as CTAN asks. Each theme names its own files, so a theme's files can still be called anything
* Added `\RpgThemeSetLinkedColors{colour, …}`, which sets the colours that follow `ThemeColor` when `\RpgSetThemeColor` is called, so that each theme decides which of its colours change together. Loading a theme clears the list
* A theme's `.cfg` marks the end of its preamble part with `\RpgThemeBody`: what comes before it (the theme it builds on, and the packages and TikZ libraries it needs, inside `\RpgIfPreamble`) is read when the theme is declared with `\RpgDeclareTheme` as well as when it is set, so must be harmless to read twice; the rest is read only when the theme is set. Declaring a theme without the marker gives a warning, as it is then read in full
* Added `\RpgThemeSetDropCap{code}`, which sets how the letter of `\RpgDropCap` is drawn (`#1` is the letter, in the drop-cap font at its size), so that a theme can do more than choose its font. The default theme restores the plain letter, its four lines and its spacing, so a theme switch undoes another theme's
* Added `\RpgThemeLengths{key = value, …}`, which sets the lengths the classes give a document: `par-indent`, `par-skip` (the space between paragraphs), `ragged-right`, `line-spread` (as `\linespread` takes it), `table-row-stretch` (the height of `RpgTable`'s rows, as `\arraystretch` takes it: 1 by default), the page's `hmargin`, `top`, `bottom`, `footskip` and `column-sep`, and `geometry = {…}`, which passes its contents to `\geometry` as they are. The page keys build one list in the order written, so the last setting of a length wins. They are applied whenever a theme is set, and each theme starts from the defaults, so that a theme set part-way through a document lays its pages out as it would in a document of its own. The author may call it too: the author's lengths are applied over every theme's, so they outlast a change of theme, until the author gives the `clear` key, which drops the author's lengths given before it (`\RpgThemeLengths{clear}` before `\RpgSetTheme`, so that the new theme uses its own). A document's own `\setlength`, `\linespread` or `\geometry` in the preamble still wins in a document with one theme, but is replaced when the theme changes. In the document body, a change to the page's geometry starts a new page
* Added `\RpgThemeSetChapterMark`, which sets the wording of a numbered chapter's mark (`\leftmark`) from its number and name (`Chapter 1: Name` by default), so that a theme can reword it without changing its headers and footers. It is a theme's choice, not a string: the chapter label and separator in it are strings, and follow the language. The dnd theme sets it to `Chapter 1 | Name`, as in the 2024 books. A change of theme returns it to the default first
* A change of theme also clears the previous theme's settings for numbered and description lists, so that dnd's list style no longer carries over to a later theme
* A change of theme also restores the class's `\tableofcontents` and multitoc's two columns, which a theme may change (dnd does)
* The default theme sets a numberless chapter format of its own, so that unnumbered chapters after a change from dnd no longer keep dnd's heading
* **Breaking:** the chapter's mark (`\leftmark`) keeps the case of its text (`Chapter 1: Name`), rather than being put into capitals, so that a theme can choose its own case: small capitals, which capitals would defeat, or capitals with `\MakeUppercase{\leftmark}`, as the default and scifi themes now do in their footers (so they look as before). A theme which prints `\leftmark` as it is now gets mixed case
* **Breaking:** `\RpgThemeFooterDecoration{height}{image}{overlay}` is replaced by decorations drawn with TikZ. `\RpgThemeSetPageFooter{code}` and `\RpgThemeSetPageHeader{code}` set the code, in the coordinates of the page; `\RpgThemePageDecoration{overlay}` places both on the current page (mirrored, in its starred form), followed by the overlay, such as `\RpgThemePageNumberAt`. Each is drawn only once, and reused on every page, so a decoration costs no more than an image did, and it can use the theme's colors and follow the page's size. `\RpgRedrawDecorations` draws them (and the rule of `\RpgRule`) again, after a color they use is changed. A theme which used an image can draw it with `\includegraphics` inside a `node`
* `\RpgThemeDiceFormat` takes an optional name (`\RpgThemeDiceFormat[mean]{…}`), so that a theme may give several dice formats; without one, it sets `plain`, the default, as before
* dnd ability styles are defined with `\RpgThemeStatAbilityStyle[name]{code}`, which is run for each row of the ability table with the ability, its modifier and its save, and sets the row's colors with `\RpgThemeAbilityRowColors{name}{modifier}` and the style of its save with `\RpgThemeAbilitySaveStyle{code}`. `\RpgThemeStatAbilityScale[name]{below}{zero}{above}[options]` defines a style which colors each row by its modifier along any lists of colors, with `half-bad`, `half-good` and `save-fade` options. The colors are worked out once for each value, and then reused
* Added `\RpgThemeRule{code}`, which sets the TikZ code `\RpgRule` draws. The rule is drawn once, and only drawn again when `\linewidth` changes, so a document with hundreds of rules does not draw hundreds of pictures
* Added `\RpgConditionalRagged`, which sets the text after it ragged right unless the document is `justified`, for the inside of a `minipage` or `\parbox` (which LaTeX always sets justified). It replaces the default theme's undocumented `\ConditionalRagged`; the callouts no longer need it, since every `tcolorbox` now follows the option
* Added `\RpgThemeReset`, which clears away as much of the previous themes as can be undone: it resets the strings (with `\RpgStringReset`), the properties and formats of the rule environments, and removes the environments a theme created. The default theme calls it in place of `\RpgStringReset`, so every theme starts from a blank canvas
* Themes create their font families with `\RpgThemeCreateFamily{command}{font}[options]`, which takes the same arguments as `\newfontfamily`, in place of `\providefontfamily` within `\RpgIfFont`. Without the `font` option, the command does nothing, so a theme's styles may use it unguarded
* The default theme's sans-serif text (the titles and headers of tables, the titles of tips and sidebars, and statblock sections) uses its own family, `\lrsans` (Latin Modern Sans, as before), rather than `\sffamily`, so that it follows the script

### Bugfixes
* scifi's paragraph and subparagraph headings are in the heading font's bold (Orbitron ExtraBold), as their style intended: an `\it` after the `\bfseries` cancelled it, leaving its regular face
* rpgtex works with LuaLaTeX on TeX Live 2026 again: strings (and so part labels, running heads and headings) failed with `\IMPOSSIBLE.` errors wherever they were case-changed, as by `\MakeUppercase`, because of a bug in expl3's `\cs_if_exist_use:cF` under LuaTeX, which rpgtex no longer uses. The compile tests now build with LuaLaTeX as well as XeLaTeX
* `RpgTable`'s row styles (the header row, and `\RpgRowStyle`) work with TeX Live 2026 again: its `array` (v2.7) sets `\everycr` as each table begins, which removed the hook that ends each row's style, so headers were left plain and styles ran on into the next rows and tables. With `array` 2.7 or later, rpgtex uses `array`'s own row hook (`tbl/row/init`), as `colortbl` now does
* In a one-column document, and on the contents page (which is always set in one column), chapter headings sat about 15pt lower than in a two-column document: they now sit at the same height
* The dnd theme loads under pdfLaTeX: it asked for space characters an 8-bit engine cannot make
* A save whose `custom-target` ended with a full stop (`within 30 ft.`) printed two (`30 ft.. Failure:`)
* Setting or removing a theme's paper (`\RpgThemePaperImage`, as `\RpgSetDndPaper` and loading a theme do) no longer removes everything else in eso-pic's background layer, such as a watermark added with `\AddToShipoutPictureBG`. The paper has a slot of its own, beneath everything else in the layer
* The scifi theme's footer fits the page: it was drawn for US Letter and stretched to fit, which narrowed it and changed the angles of its slanted ends on A4
* A statblock's filigree replaces its frame, rather than being drawn around it, and the box's corners are sharp within the filigree's notched corners
* `\perDay`, `\atWill` and `\level` in a dnd `RpgStatSpells` warn when the name is already taken, as the other statblock short names do, rather than silently keeping the other meaning
* The text of a dnd `multiattack` (or `subactions`) ends with a full stop, unless it already ends with punctuation (such as the colon of `one of the following options:`)
* The space between a dnd statblock's header and its first section heading is the same as above the other headings, rather than about half a line more (the header's space was not merged with the heading's)
* A dnd statblock's passive Perception is never split from its number at the end of a line, and nor is a skill from its bonus
* A dnd statblock card's header (the size, type and alignment, and the lines from AC to the challenge rating) is set in the statblock font, rather than the document's serif font
* A dnd reaction's response follows `Response:` after a single space, rather than two (and after one, if the author leaves none after the trigger)
* In the dnd theme, `\subparagraph` (the run-in heading of a spell's `Using a Higher-Level Spell Slot.` and `Cantrip Upgrade.`) starts an ordinary paragraph, with no extra space above it, as in the published books
* The dnd theme's sidebar has its small triangles at each corner again, as in the published books (they were lost when the default sidebar was made plain)
* `\RpgRule` (and the dnd theme's ruled headings) no longer give an overfull line: the rule's picture was wider than the line by the width of its pen
* In a dnd attack, an `extra` text which begins with punctuation (`, and the target has the Paralyzed condition`) no longer has a space before it
* A dnd statblock's passive Perception is computed with its other values, before anything is printed. Proficiency in Perception was previously added while the skills were being printed, so the passive Perception was only right where it followed the skills line, and wrong anywhere else (such as in the body of the statblock)
* A dnd statblock short name (such as `\name`, `\spell` or `choices`) which the document or a package has already defined keeps that meaning, as before, but now gives a warning, once for each name, naming the long form to use instead (such as `\RpgStatName`). Previously the statblock silently used the document's command
* Switching from the dnd theme to another no longer leaves statblocks and spells running the dnd theme's code without its strings (dozens of errors on each `RpgStat` or `RpgSpell`, even after a switch in the preamble): no theme but dnd set their formats, so nothing replaced them
* The dnd theme's narration box no longer logs 'Missing character: There is no ; in font nullfont' (a stray semicolon after the loop which draws its corner dots)
* dnd statblocks take their experience points from the published table (the SRD's Experience Points by Challenge Rating), rather than an approximate formula which was off for many challenge ratings (CR 1/2 gave 50 XP rather than 100, CR 5 gave 1,500 rather than 1,800, and CR 30 gave 52,000 rather than 155,000). CR 0 is worth 10 XP; above CR 30, the table's trend continues (+20,000 XP per challenge rating); and any other challenge rating (such as 2.5) is rounded to the nearest whole number, halves rounding up
* An `RpgTable` whose header row begins with `\multicolumn` no longer fails ('Misplaced \omit'), and a `\multicolumn` in the header row is styled as the header. The header style is now set at the row boundaries, rather than placed in the first cell, which a `\multicolumn` must begin
* `\RpgRowStyle` styles the whole of its row in a `noheader` table too, rather than only the cell it is placed in; and a `\multicolumn` later in a styled row is styled with the rest of it
* A dnd statblock with sub-actions, and `RpgTactics`, no longer fail when the `font` option is not active (such as when loading the package directly): they used the theme's family commands, which were then undefined
* `\RpgDice` no longer fails on an expression with a trailing space and no modifier (`\RpgDice{ 3d8 }` gave '0 (3d8+())' and an error). A space may now also separate the count from the dice letter (`2 d6`), but a space inside a number makes the expression invalid, so that it is printed as given (`2d1 0` was read as `2d1` with a modifier of 0)
* `\RpgDice` is about two and a half times faster: it reads the expression in order, rather than with a regular expression

## [2.0.0-alpha.1] 2026-12-23

A pre-release of 2.0.0. The final 2.0.0 will also restyle the dnd statblocks to match the 2024 layout, which is a further breaking change ([#21](https://github.com/rpgtex/rpgtex/issues/21)).

### Breaking Changes
* The dnd theme's `\rpgstringlegendarySpiel`, `\rpgstringlegendaryDefiance`, `\rpgstringlegendaryResistance`, `\rpgstringmythicDefaultBody`, `\rpgstringmythicNarrationLeadIn` and `\rpgstringmythicGains` have been removed. The legendary and mythic text is now made of strings (such as `legendary/intro`), which follow the document's language: change them with `\RpgStringSet` rather than `\renewcommand`

### Translations & Strings
* Added a strings & translation framework ([#16](https://github.com/rpgtex/rpgtex/issues/16)), so that the text rpgtex generates follows the document's language. The language is picked up from babel or polyglossia, or set directly with `\RpgSetLanguage`, and `\RpgStringReport` lists the strings of a language. See the new 'Strings & Translation' chapter of the docs
* The following text is now generated in the current language: page references from `\RpgPage`; chapter, appendix and part labels (in headings, running headers and the contents); `\RpgOrdinal` suffixes; the decimal marker and group separator of `\RpgNumber`; the dice letter of `\RpgDice`; the labels of `RpgSecret`; and the area labels of `RpgMap`
* The core strings are available in 16 languages written in the Latin alphabet, as well as English (and their dialects and aliases): see the Supported Languages table in the docs. **All translations other than English were made by an LLM, and have not yet been checked by a speaker of the language**: corrections are very welcome
* Languages written in other alphabets (such as Cyrillic or Greek) are not yet supported, as the fonts of the bundled themes are Latin-only: [#22](https://github.com/rpgtex/rpgtex/issues/22)
* The ordinals of `\RpgPriority` are no longer superscripted by default (1st, not 1<sup>st</sup>), as a superscript looks wrong in languages whose ordinal suffix is a full stop (German 1.). A second optional argument formats the suffixes, so `\RpgPriority[][\textsuperscript]{a,b,c}` gives the old appearance
* `\RpgPlural` follows the plural rule of the current language. Its optional argument takes a list of plural forms, for languages with more than one (in Polish, `\RpgPlural[lata, lat]{5}{rok}` gives '5 lat'); a single irregular plural still works as before. Without the list, the plural adds the language's plural suffix ('s' in English). Languages' rules are set with the new designer command `\RpgStringPluralRules` (or `\plural`, within an `\RpgStringBlock`), using the rules of `\RpgByNumber`, and the suffix with the `plural-suffix` string
* Added `\RpgChapterLabel{number}`, which gives the label of a chapter heading ('Chapter 3', or 'Appendix A' after `\appendix`) in the current language
* Added the designer commands for strings: `\RpgStringDeclare`, `\RpgString`, `\RpgStringSet`, `\RpgStringBlock`, `\RpgStringReset`, and `\RpgStringDeclareLanguage`, `\RpgStringDeclareDialect` and `\RpgStringDeclareAlias`. See the new 'Defining Strings, Languages, & Translations' chapter of the docs
* The default theme calls `\RpgStringReset`, so each theme starts from the core strings alone, without the strings of the theme before it
* `\RpgTocChapterName` has been replaced by `\RpgTocChapterLabel{number}`, which gives the whole label of a chapter's contents entry (the number alone, then 'Appendix A' after `\appendix`), so that languages which put the number first can be translated. A theme which used `\RpgTocChapterName\ \thecontentslabel` should use `\RpgTocChapterLabel{\thecontentslabel}`
* `\RpgSetTheme` gives an error if it is used inside a group or environment: some of a theme (such as its strings) is global, so the end of the group would only partly undo it
* The `prefix` and `empty-prefix` keys of `RpgMap` are now unset by default, so that the `area-label` string is used. Setting either one replaces the label for that map, and an empty one gives the number alone, as before
* The text the dnd theme generates is now made of strings, and follows the document's language: the labels and stock sentences of statblocks (attacks, saving throws, spellcasting, legendary and mythic sections), spell pages and cards, items, feats and `RpgTactics`, along with the defaults of their properties. The strings are listed by category in the 'Wording & Translation' section of the dnd chapter, which also has notes for translators. Author text (names, descriptions, damage types and other property values) is never translated
* The scifi theme's part pages and contents entries now use the `part-label` string ('Teil 1' in German), so the scifi theme has no hard-coded text left
* The dnd strings are available in all 16 languages of the core. **As with the core strings, these translations were made by an LLM, and have not yet been checked by a speaker of the language**
* The skills of a dnd statblock may be typed in the document's language (`skills={Athlétisme}` in French), as well as in English, and are shown in the document's language
* Added the `article` property to dnd statblocks: the word placed before the creature's name in the generated text ('the goblin'), which defaults to the language's article and may be set to suit the name (`la` for a feminine French name, or empty for a proper name). The `singular` flag is now a shorthand for `article=`. The `article` of `RpgTactics` now defaults to the language's article too
* In languages which join the damage type and the word for 'damage' into one word (German, Dutch, Swedish, Danish, Norwegian and Finnish), the author writes the whole phrase as the damage type (`dmg-type=Hiebschaden`), and the theme adds no word for 'damage'
* Added the core strings `prerequisite` ('Prerequisite: #1'), used by the feats of the default and dnd themes, and `label-separator` (':', or '~:' in French), placed between a label and what it introduces

### New Features
* Added the `miss` and `hit-or-miss` options to `\RpgStatAttack` (`\attack`), for the effect of an attack on a miss ('*Miss:* Half damage.') and whether it hits or misses ('*Hit or Miss:* …'), as in the 2024 statblocks
* Added the `custom-target` option to `\RpgStatSaveEffect` (`\save`), which gives who must make the save as it is written, in place of the text made from the target, shape and size
* The default theme's `RpgFeat` accepts `prerequisite` as well as `requires`, as the dnd theme does
* Added `\RpgByNumber{number}{rules}{default}`, which chooses a result depending on a number, from a list of `{modulus}{values}{result}` rules (the first which matches wins). It gives compact lookup tables (such as experience points by challenge rating), and the number-dependent text of translations (such as ordinal suffixes, which now use it). A rule with the modulus `=` compares the number as written, so that values which are not integers (such as the challenge rating `1/2`) can be matched
* Added `\RpgJoin{separator}{first}{second}`, which joins two pieces of text, leaving out the separator when either is blank. It is expandable and can be nested, so a string can drop its empty arguments, and each language can choose the order of the parts and the words between them

### Bugfixes
* Text inside `multicols` (full-width `RpgStat*` statblocks, two-column `RpgTactics`, and a document's own `multicols`) now breaks lines in the same way as the rest of the document. Previously multicol's own settings applied there, so a long word which could not be hyphenated (common in German or Hungarian) ran into the margin, rather than the line being stretched
* The hit points of the legacy (2014) dnd statblock are now shown as dice (average and roll), as in the modern statblock, rather than as they were typed
* A statblock skill given more than once (in both `skills` and `skills-expertise`, or twice in one list) is now listed only once, with expertise taking priority. Previously it was listed twice, and a doubled Perception also inflated the passive Perception
* Spaces around the items of `skills` and `skills-expertise` (such as `skills={stealth , perception}`) no longer stop a skill from being recognised, and a trailing comma no longer adds an empty skill
* The docs gave the default of `\RpgNumberSetDigits` as 3: it is 4, so that 1234 is typeset as 1,234. Its example now uses 5, so that the setting has a visible effect
* Content added to a single page's background with eso-pic's `\AddToShipoutPictureBG*` is now visible above a paper image (`\RpgThemePaperImage`, such as the dnd theme's paper). Previously the paper image pushed it a page-width to the right, off the page

### Deprecated
* The `custom-origin` and `custom-shape` options of `\RpgStatSaveEffect` (`\save`) are deprecated in favour of `custom-target`. They still work, but give a warning, and will be removed at the next major release

### Style Changes
* Chapter headings (in the default and dnd themes) and the running header put a colon between the label and the name ('Chapter 3: Name', and 'CHAPTER 3: NAME' rather than 'CHAPTER 3. NAME'), using the new `label-separator` string
* The feats of the default theme are labelled 'Prerequisite:' rather than 'Requires:', using the core `prerequisite` string
* The `extra` text of a dnd attack now continues the damage sentence, and is followed by its full stop ('… slashing damage and the target is grappled.')
* The line of a dnd item giving its rarity, type and attunement now ends with a full stop
* The D&D skills of a statblock are shown in the same case however they are typed (`skills={PERCEPTION}` gives `Perception`)
* `RpgTactics` leaves out the rule beneath its header when the body is empty (or holds only spaces and blank lines)
* `RpgTactics` boxes are now at least as tall as the 'Monster Tactics' label on their spine, so that the label no longer overhangs short boxes
* The chapter name in the dnd theme's right-hand footer is now flush with the margin (a stray space after it has been removed)

### Theme Design
* The built-in themes now find their own files with `\CurrentFilePath`, rather than `\RpgPackagePath/themes/<name>`, so a theme works wherever it is stored. The designer docs describe the pattern, including how to keep the theme's folder for fonts and images, which are used after the theme has been read

### Compiler & configuration
* Added a `.latexindent.yaml`, which formats LaTeX in the project style (tabs, one level per brace, and everything after a heading indented by its level). latexindent does not find it by itself: run `latexindent -l=.latexindent.yaml`, as described in `STYLE.md`. Every file has been formatted with it, and all expl3 code is wrapped in `noindent` markers, so that latexindent leaves it alone
* The smoke test (`tests/smoke.tex`) now checks numbers, ordinals and plurals in several languages, as well as `\RpgByNumber`: each check gives an error if its result is wrong, so a clean compile means that they all passed

## [1.2.0] 2026-12-10

### New Features
* Added the `\RpgNumber` formatter and associated setters, allows auto-formatting of numbers: `1000` -> `1,000`
* Added `\RpgPriority`, which typesets a comma-separated list as a ranked list (1st a; 2nd b; 3rd c), and `\RpgPrioritySetSeparator`
* Added the `RpgTactics` and `RpgTactics*` environments to the dnd theme, which describe how a monster fights: when it engages, whom it targets, when it retreats, and its individual tactics (`\tactic`)

### Bugfixes
* Fixed `\normalfont` redefinition to reset the font shape as well as its family
* Map area names and the visible text of `RpgSecret` may now contain fragile commands (such as `\textit`), `\footnote` and `\label`

### Deprecated
* The `text` option of `\RpgStatSaveEffect` (`\save`) is deprecated in favour of `before-text`. It still works, but gives a warning, and will be removed at the next major release

### Rpgstat Tweaks 
A large number of changes and improvements to the dnd-theme implementation of `RpgStat`:

* Improved the spacing on the saves and spell blocks
* added the `singular` flag for the spellcasting, legendary and mythic sections
* Added the `RpgStatSubActions` environment (aliased as `subactions`), for actions made up of other actions, and the `multiattack` alias for it. The starred `RpgStatSubActions*` (aliased as `subactions*` and `choices`) is the same block without the action line
* Added the `\RpgStatName*` and `\RpgStatName**` variants. Updated the legendary actions to use this 
* Updated to use `\RpgNumber` for xp fields
* Added the `self` option for `\RpgStatSaveEffect`
* Added the `custom-origin` option for `\RpgStatSaveEffect`
* Added the proper handling of indents and skips 
* Added the `\RpgStatSpellAction` (`\spell`) command for compact syntax of modern spellcasting
* Added an optional legendary-action cost to `\RpgStatSaveEffect` (`\save`), as with `\action`
* Added the `before-text` and `after-text` options for saves (`text` is now deprecated: see above)
* The `failure`, `success`, `before-text` and `after-text` of a save now gain a full stop only if they don't already end with one (failure was previously always given one, and success never)
* Fragile commands (such as `\textit`) no longer cause errors in statblock titles, attack damage types or the text of an attack's `extra` field
* `\footnote`, `\label` and similar commands may now be used inside `RpgStatSpells`, and an empty `RpgStatSpells` no longer causes an error
* Text ending inside a command, such as `\textit{scorched.}`, no longer gains a second full stop
* `RpgStatSubActions` can now split across columns and pages
* Removed a spurious space from saves in `self`-shape mode
* Statblocks no longer extend beyond the column width (they overlapped in two-column layouts)

## [1.1.0] 2026-11-10

* Added a `source` field to the D&D statblocks
* Added `\RpgStatLine`, a variant of `\titleline` which respects the current line width

## [1.0.6] 2026-11-7

Minor bugfixes and improvements to the appearance

* Added a guard against `cuted` environments (known to be fragile) being swallowed when they're the last object in the document. 
* Improved the spacing rules for the stat-table in D&D statblocks. 
    * The table is now always full-width, and shrinks the internal text if the environment is too narrow. 
    * We opted for a simpler algorithm which shrinks the column headers independently. At narrow rendering widths, this may cause the font sizes to differ between columns. 

## [1.0.5] 2026-10-19

* Minor bugfixes to the legendary action blocks in D&D theme

## [1.0.4] 2026-10-15

* Added a new contouring option: `\RpgContourIfDifferent`, which only applies the contouring if the inner and outer colours are different, to prevent blocky-looking text.
* Applied this to the dnd & scifi cover pages
* Added hooks for the D&D cover contouring colours which were previously hardcoded; TitleInner/Outer and SubtitleInner/Outer now let these be customised

## [1.0.3] 2026-10-11

* Code cleanup to remove compiler warnings:
    * Removed an unused package
    * Added a RpgIfTwoSide function to only apply alternating footers in a document which uses them 
    * Corrected a reference to 'luatex' in an error message (we meant 'lualatex')
* Updated the docs for the new functions introduced by these fixes
* Tweaked the MidGray /NarrationColor on the scifi theme for better visual contrast
* Added a centralised version & date register so all classes & packages have the same version info

## [1.0.2] 2026-10-11

These  changes (along with the draft 1.0.1) are designed to provide an auto-bundler to generate an Overleaf-specific zip file at release time. The documents have been updated as well.

## [1.0.0] 2026-10-10

A ground-up revamp of the package and its documentation. Almost every file has been rewritten or reorganised, so rather than list every change, this is a summary of what is different. Existing documents will need updating: many commands have been renamed or have new signatures.

### Non-FOSS Issue Rectified

* We discovered that we had accidentally included some non-FOSS resources (namely the Eurostile and Bookman fonts). These have been replaced with available open source equivalents, and we apologise for this lapse in rigour.

### Restructured core

* The core has been reorganised into self-contained modules and environments, and the remaining commands renamed to follow the consistent `Rpg...` naming scheme.
* Theme files are now `.theme.tex` files rather than packages. Every theme builds on the `default` theme, and themes can now be switched (and reloaded) part-way through a document.
* Designers have a new set of tools: key-value helpers for theme options, `\RpgIf...` conditionals (including guards for the font, paper and section modules), and fewer places where `\ExplSyntaxOn` is needed.
* Most of the environments have been rewritten: the callouts and filigree frames, tables, maps, secrets, switches, the title and part pages (part pages can now carry a faded image, and be labelled and referenced), the paper and background engine (no longer built on TikZ), sectioning and dice.

### Rule environments

* The FeatureForge has been rewritten as a smoother system (`\RpgThemeNewRuleEnv`), from which `RpgItem`, `RpgFeat`, `RpgSpell` and `RpgStat` are still built. Designers can create their own rule environments in the same way.
* The `default` theme gives each of them a simple format; the `dnd` theme gives each a full D&D treatment.

### Classes

* All four classes have been rewritten. `rpgcard` and `rpgdeck` are now fully working: a deck gathers individual card documents together, and both classes display every rule environment as a card. `rpgbook` and `rpghandout` now default to A4 paper.

### Themes

* **dnd**: the statblock has been overhauled to be more modular, whilst retaining the computational powers it had before. Items, feats and spells have also been updated, and a section on customising the theme has been added to the documentation.
* **scifi**: modernised, with new colors and fonts, a footer to match the `dnd` theme, and a filigree frame of its own.


### Compiler & configuration

* `rpgtex` now finds its own installation (using `kpsewhich`) when a document is compiled, so in most cases no configuration is needed.
* A number of bugs in the `rpglatex` compiler have been fixed. It is supported on Linux and macOS; Windows users should compile with `xelatex` directly.
* A GitHub Actions workflow (run by hand, for now) compiles a short test document with each theme, on TeX Live and MiKTeX.

### Documentation

* The documentation has been rewritten almost entirely from scratch, in four parts: for users, for each theme, for designers, and appendices covering the compiler, the dependencies and the image credits. Every command has a description and, where useful, a live example; each theme chapter shows its fonts, colors, page designs and rule environments as they actually appear. The index groups related commands, and the README has been rewritten.

## 0.5.0 (2025-11-16)

### Major Renaming Effort

A major renaming effort has been undertaking to give the objects a more consistent interface: RpgSetItem has been renamed to RpgItemSet, and so on. This makes looking things up in the index simpler, and gives a 'branching' structure to the names, which is necessary given how many things with 'similar' names we have provided.

### Feature Forge

The full power of the SwitchEnv has been leveraged to create the `FeatureForge` system which allows a designed to rapidly create an environment with key/value hooks, a text mode and a card mode and a number of other properties, all with a single function call (`RpgMakeFeature`).

This is some neat tex metaprogramming that makes use of expl3's ability to programmatcially create macro names. 

### Other Features

* RpgMap interface changed; replaced RpgArea and RpgNestedArea with a simple `area` command which can be used either as a command or an environment, with different behaviours in each. The interface has been simplified to be more similar to a standard latex list

* RpgTable has a `simple` command [undocumented!] which uses `tabular` rather than `tabularx` or `lxtabular`; enables variable-width tables which can be useful in some cases. 

## 0.4.0 (2025-11-08)

### Core Functionality

* Automatic configuration added, removing the need for `configure`

    * rpglatex now auto-injects the RpgPackagePath definition directly

    * As a fallback, rpglatex can use `write18` to dispatch a system call (if `--shell-escape` enabled), writing its own `rpg-config.cfg` file. The documentation now explains this and there's a very verbose error message walking users through how to enable automatic configuration.


### New Environments


* **RpgSwitchEnv**: Formalised the RpgCardSwitch into a robust switch-based interface

* **RpgSecret**: A method for toggle text in and out of being visible, and giving the GM both the real text and the 'lie'

* **RpgItem**: A robust interface for items, both as plain text and as RpgCard elements

    * Implemented the dnd implementation of the RpgItem

### Documentation

* Spun documentation off into its own branch, to formalise that its a separate task than development

* Moved CHANGELOG into the docs folder where it belongs

* Created the ROADMAP document as a formalised 'to do list'

* Rejigged the ordering of things to better enforce a 'user' vs 'designer' paradigm split

## 0.3.1 (2025-11-06)

* Restructured the README to provide some nice backgrounds (released so that links would work as expected)

## 0.3.0 (2025-11-06)

### Added

* A more robust command line interface beyond simple background setting

* Added the rpglatex compiler as a shipped element, and documented it

* RpgMap and RpgArea interface and labelling system completely overhauled and switched to an environment based system

* Added a programmatic interface for RpgSetFooterDecoration

* RpgCard and RpgSwitchCard objects and extensive backend

* RpgSpell in the dnd theme 

* A more robust interface for 'function redefinitions' instead of relying on Renewing commands

* Generalised section name-getters (RpgChapterName etc) to replace the hacky scifi-theme's redefinition of \chapter.

* RpgFakeChapter to spoof chapters in for (i.e.) whole page images that want to show up on the table of contents

* An emphasis font/hook

* Added the abstract/summary environment to the rpghandout & associated fonts

* Added a oneside interface (inspired by the fact that the documentation needs it)

### Changed

* Cleaned up the command line interface into a consistent terminology: `RpgCMD`, and set it to override document-provided commands

* Overhauled the documentation internal structuring and formatting. 

### Bugfix

* Fixed bug in dnd/diceformat which double-rendered the dice count

* Fixed bug where dnd/font did not load bookman properly

## 0.2.0 (2025-10-27)

### Added

* RpgPage macro for automatic page \pageref formatting

* RpgSetTheme for theme management

* RpgUseCoverPage for cover page management

* `clear` pagestyle, allowing for differentiation between 'clear' and 'empty'/

* RpgSetPaper for easy paper-texture management

### Changed

* Minor stylistic changes to make the linter happy

* Migrated most of the ugly expl3 internal implementations into the /core/lowlevel directory to improve readability of the main modules.

* Changed (and renamed) RpgDrawPart page, abstracting the background image handling to the engine wrapper.

* Defined a global default colour value for the contour inner and outer colours

* Changed the argument signature of RpgSetFont to take a {} rather than []

* Changed the 'main font' syntax, and set RpgSetFont to override the main body font

* Overhauled RpgContour to accept key/value arguments and properly allow contouring of formatted text.

* Added breakable option to the RpgTable

* Overhauled and unified the internal mechanics of RpgTip, RpgSidebar and RpgNarration

#### RpgDice

* Altered the regular expression capture/evaluate to allow arbitrary numerical evaluation of modifiers, and non-counted dice (i.e. d8 -> 1d8)

* Changed the behaviour of RpgDiceFormat to take only three arguments (and shifted the mean-calculation into the dnd-specific implementation)

* Wrote documentation for functions

### Bugfix

* The newline handling in RpgContour has been overhauled to fix a bug where style-altering code would cause a compilation error

## Version 0.1.0 (2025-10-22)

### Added

* More robust (and human-friendly) layout-modifying isolation

#### Documentation

* Created main documentation structure
* Wrote download/installation instructions (cribbing from initial DnD-5e template instructions)
* Wrote package/class usage instructions

### Bugfixes

* Removed trailing semicolon from pagenumber in default theme

* Set initial theme to 'default' not 'dnd'

* Switched rpgbook base-class back to book (from extbook) due to blank pages being inserted after part pages

## Version 0.0.0 (2025-10-22)

This initial version is a complete refactoring of the base [rpglatex's D&D 5e template](https://github.com/rpgtex/DND-5e-LaTeX-Template) library, including a wholesale overhaul of the API.

### Added

* Theme-engine split, abstracting specific implementation details from the core engine

    * Current supported themes are ```default```, ```dnd``` and ```scifi```.

* Switched to a xelatex-only system with fonts saved locally, rather than relying on system fonts or latex-defaults.

* Added a ```rpghandout``` and (currently unsupported) ```rpgcard``` class to supplement ```rpgbook```.

* Generated example code and documentation

* Implemented ```\RpgPackagePath``` and a ```configure``` script that allows the package to use relative paths within the package, without needing the main tex document needing to know where the package is installed.

### Changed

#### Core engine
* Rewrote supporting documentation (README, CHANGELOG) etc. to reflect the new fork & its priorities

* Removed explicit references to D&D from filenames and commands; changed to 'Rpg' in most instances.

#### dndmonster
* Shifted to the dnd theme, rather than part of the core engine.

* attack and spellcasting commands now automatically computes modifiers using a stat-lookup system.

* combined the 'details' and 'basics' settings into a single command (so that initiative could be computed from dexterity)

* Changed the styling to reflect D&D24 changes, and added some different information

### Removed

* Removed localisation strings - localisation is now considered a part of a theme, and it simplifies the code considerably.
