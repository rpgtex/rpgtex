# The `dnd4e` theme (work in progress)

A theme giving the look of the 4th edition D&D books, ported from the
[DnD-4e-template](https://github.com/vdbma/DnD-4e-template). Load it with `\documentclass[theme=dnd4e]{rpgbook}`, or
`\RpgSetTheme{dnd4e}`.

Like the other themes, it first loads the `default` theme and then overrides parts of it, so anything not set here
falls back to the default look. The designer part of the rpgtex manual describes the theme hooks used below.

## Files

| File                 | Contents                                                                                     |
| -------------------- | -------------------------------------------------------------------------------------------- |
| `dnd4e.cfg`          | Loads the default theme, then the files below                                                |
| `colors.theme.tex`   | The 4e palette, `BookColor`, and `\RpgThemeSetPHBColors`, `\RpgThemeSetDMGColors`, `\RpgThemeSetMMColors` |
| `font.theme.tex`     | Font settings (the default theme's fonts for now: see below)                                 |
| `sections.theme.tex` | Section headings, as a banner of `BookColor`                                                 |
| `callouts.theme.tex` | Sidebars, tips and narration, shaded from `PowerBeige` to white                              |
| `utility.theme.tex`  | The diamond, and diamond bullets for lists                                                   |
| `power.theme.tex`    | The `RpgPower` environment (block and card), the worked example for the other blocks        |

## Licensing

Everything in this folder must be redistributable under the rpgtex licence (MIT, with third-party fonts and images
under their own open licences, listed in the main LICENSE). The original template's fonts and images are therefore
**not** included:

- **Fonts**: Mentor Std and Mentor Sans Std are commercial; Vecna's licence forbids redistribution; Lolth's licence is
  unknown. Open-licensed (e.g. OFL) replacements are needed. Put them in `themes/dnd4e/fonts/`, with their licence
  files, and load them as described at the top of `font.theme.tex`.
- **Icons**: the power icons came from a font of unknown licence. The plan is to draw them in TikZ (see
  `utility.theme.tex`).
- **Images**: the chapter frames, section frames and footers need to be the author's own work, or redrawn.

Colour values (hex codes) are fine to keep, and have been.

## Mapping from the original template

| Original                          | rpgtex                                             | Status |
| --------------------------------- | -------------------------------------------------- | ------ |
| `d-power`, `a-power`, `e-power`   | `RpgPower`, with `usage=daily/at-will/encounter`   | Done (block); card layout is basic |
| `magic-item`                      | `RpgPower` with `usage=item`, or an `RpgItem` format | To do |
| `\PowerKeywords`, `\PowerLine`    | the `keywords` property, and `\powerline` inside `RpgPower` | Done |
| `monster`, `monstersection`, `\monsterheader`, `monsterskill` | an `RpgStat` format (`\RpgThemeStatFormat`), with 4e properties | To do |
| `hazard`, `hazardsection`, `\HazardLine` | a new rules environment (`\RpgThemeNewRuleEnv{Hazard}`), as `RpgPower` does | To do |
| `poison`, `disease`, `diseasetable` | new rules environments, as above                  | To do |
| `overview`, `wide-overview`       | `RpgSidebar` (styled in `callouts.theme.tex`)      | Done (approximate) |
| `titlebox`, `textbox`, `traitsbox` | `RpgTip` (styled in `callouts.theme.tex`)         | Done (approximate) |
| `dndreadaloud`                    | `RpgNarration`                                     | Done   |
| `dndtable`, `wide-dndtable`       | `RpgTable` styling (header row in `TableBlue`, rows alternating white and `PowerBeige`) | To do |
| lists (`lists.sty`)               | `utility.theme.tex`                                | Done   |
| `\melee`, `\ranged`, `\area`, ... | one command, such as `\RpgPowerIcon{melee}`        | To do (and the names must not clash: `\area` is taken by `RpgMap`, `\melee` and `\ranged` by the dnd statblock) |
| chapter and section frames        | `sections.theme.tex`                               | Placeholder |
| footer (`footer.sty`)             | the default footer, in `BookColor`                 | Placeholder |
| `dmgred`, `mmgreen` options       | `\RpgThemeSetDMGColors`, `\RpgThemeSetMMColors`    | Done   |
| fonts                             | `font.theme.tex`                                   | Needs open-licensed fonts |

A computed 4e statblock (deriving defences, attack bonuses and so on from level and ability scores, as the `dnd`
theme does for 5e) would be a later addition; a first version of the monster block can lay out what is typed.

## Conventions

- Internal names begin `\__dndfour_` (expl3 names cannot contain digits).
- User text in properties is stored and tested as typed (`\tl_if_blank:VF`, not `:e`), so that `\textit`,
  `\footnote` and so on work inside it.
- Themes may be loaded more than once, and part-way through a document, so definitions use `\DeclareDocumentCommand`,
  `\cs_set...` and `\msg_set:nnn`, and variables are created only if they do not exist.
- Known limitation: the diamond bullets (`\setlist`) remain if the document later switches to another theme.

## Example

```latex
\documentclass[theme=dnd4e]{rpgbook}
\begin{document}
\section{Wizard Powers}
\begin{RpgPower}{Burning Hands}[usage=encounter, class={Wizard Attack 1},
	keywords={Arcane, Fire, Implement}, range={Close blast 5}, target={Each creature in the blast},
	attack={Intelligence vs.\ Reflex}, hit={2d6 + Intelligence modifier fire damage.}, miss={Half damage.}]
\end{RpgPower}

\begin{RpgPower}{Sleep}[usage=daily, class={Wizard Attack 1}, keywords={Arcane, Implement, Sleep},
	range={Area burst 2 within 20 squares}, effect={The target is slowed.}]
	\powerline{Aftereffect}{The target is unconscious (save ends).}
\end{RpgPower}
\end{document}
```
