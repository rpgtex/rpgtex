# Style Guide

It is helpful to enforce some consistent styling rules to be used throughout this project


## Naming Conventions
### User Facing Code

* All global-scope user-facing code begins with the prefix `\Rpg`
* Exceptions are allowed for locally redefined functions (the `\area` function/environment for RpgMaps, for example)
* All functions used to modify the theme's settings begin with the prefix `RpgTheme`, whether they are called by a designer or by a document (such as `\RpgThemeFont`, which a document may use to change a theme's fonts)
* All functions used to declare, set or translate strings (i.e. those called by designers and translators to manage the generated text) begin with the prefix `RpgString`
	* String keys use lowercase letters, digits and hyphens (`hit-points`), with slashes to separate similar names in different categories (`stat/hit-points`, `character-sheet/hit-points`). A category is only used when several keys share it: a lone key is just hyphenated (`dice-letter`, not `dice/letter`). Keys have no per-theme prefix: only one theme is loaded at a time, and loading a theme resets the strings

### Internal Code

* LaTeX3 variables and functions are named according to the following rules:
    * If not intended for public access, the name begins `\__rpg_`, if a user may modify it, `\rpg_`
    * An optional sub-namespace may be provided in the form `module_`: but if one variable gets a sub-namespace, then all variables in that submodule must use one.
    * The name itself uses CamelCase if it is global, camelCase if local. A function is global if other modules use it (`\__rpg_InputModule:n`), and local if only its own module does (`\__rpg_languageSet:n`)
    * Variable type may be appended for disambiguation purposes (`__bool`), but is not required

## Code Formatting 

* Braces use Allman-style formatting, with each nested level indented
* When defining large blocks of variables, use whitespace/tabs to align them visually

## Structure

* User-facing commands read as a summary of what they do, with only the baseline logic: the mechanics belong in named internal functions, after the user-facing commands
* Code comes in cascade order, both within a file and across a module's files: the order in which things are declared, set, used and reported (in `strings/`, for example, languages come before the strings set in them)
* A module which outgrows one file becomes a folder, with a header file of the same name (such as `fonts/fonts.rpg-code.tex`). The header holds the module's overview and the state its parts share, and inputs the parts; each part declares the variables and messages only it uses

## Comments

* Comments use `%%`, including inside code (indented with the code) and after a declaration on the same line. A single `%` is reserved for the `noindent` markers (see below) and for code which has been commented out.
* Each file starts with a banner naming what it contains, and a second banner separates the internal functions, which come after the user-facing commands:
	```latex
	%%%%%%%%%%%%%%%%%%%%%%%%%%%
	%% Strings & Translations
	%%%%%%%%%%%%%%%%%%%%%%%%%%%
	```
* Every command and internal function has a `%%` description above it, saying what it does (without a full stop at the end of the line), followed by its arguments, one per line and aligned with tabs. Optional arguments are given in square brackets, with their default:
	```latex
	%% Declares a string, with its number of arguments and its English text
	%% Arguments:	#1 The key of the string
	%%				[#2] The number of arguments the string takes (default: 0)
	%%				#3 The English text, using #1, #2... for its arguments
	```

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
