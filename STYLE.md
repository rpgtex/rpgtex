# Style Guide

It is helpful to enforce some consistent styling rules to be used throughout this project


## Naming Conventions
### User Facing Code

* All global-scope user-facing code begins with the prefix `\Rpg`
* Exceptions are allowed for locally redefined functions (the `\area` function/environment for RpgMaps, for example)
* All functions used to modify the theme (i.e. those called by designers, not by users) begin with the prefix `RpgTheme`

### Internal Code

* LaTeX3 variables are named according to the following rules:
    * If not intended for public access, the name begins `\__rpg_`, if a user may modify it, `\rpg_`
    * An optional sub-namespace may be provided in the form `module_`: but if one variable gets a sub-namespace, then all variables in that submodule must use one.
    * The variable name itself uses CamelCase if it is a global variable, camelCase if local
    * Variable type may be appended for disambiguation purposes (`__bool`), but is not required

## Code Formatting 

* Braces use Allman-style formatting, with each nested level indented
* When defining large blocks of variables, use whitespace/tabs to align them visually

## expl3 Syntax in Files

* Every file containing expl3 code turns expl3 syntax on itself (`\ExplSyntaxOn`) and off at its end (`\ExplSyntaxOff`). Never rely on the file that loaded it, or a file loaded before it, to have left the syntax on.
* expl3 syntax does not nest: the `\ExplSyntaxOff` at the end of an input file also turns it off in the file that loaded it. So after an `\input`, turn expl3 syntax back on before any expl3 code that follows (in `rpgcore.def`, `\__rpg_InputModule:n` does this for each module).
* Theme `.cfg` files are always read in normal syntax by `\RpgSetTheme`, wherever it is called from.

## Automatic Formatting (latexindent)

The repository's `.latexindent.yaml` formats LaTeX in the project style: tabs, one level of indentation per brace (also for `key = {...}`), and everything after a heading indented by the heading's level. Every file in the repository is already formatted with it, so running it should only change what you have written.

* latexindent does not find `.latexindent.yaml` by itself: run it as `latexindent -l=.latexindent.yaml -s -w <file>`. If your editor runs latexindent on save, set it to pass `-l=.latexindent.yaml` here, or turn format-on-save off for this project; otherwise your own settings are used, and the file will be reformatted in their style.
* latexindent cannot read expl3 (it mangles indentation, especially around `_`, `:` and `=`), so it must never touch it. Wrap every expl3 region in `noindent` markers, just inside the `\ExplSyntaxOn` and `\ExplSyntaxOff` (or straight after `\ProvidesExplPackage`/`\ProvidesExplClass`):
	```latex
	\ExplSyntaxOn
	% \begin{noindent}
	...
	% \end{noindent}
	\ExplSyntaxOff
	```
	Markers do not nest, so each file has one pair per expl3 region, and no others. expl3 code is formatted by hand, following the rules above.
